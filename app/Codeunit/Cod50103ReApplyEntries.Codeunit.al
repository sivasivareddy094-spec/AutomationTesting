//SRBC-182 - 20241210 - SP - Refund Process change in BC - CRM
//                           - Created codeunit to auto apply process
//SRBC-364 - 05062025 - SY - Did changes in procedure - InitiateReApplyOperation
//SRBC-388 - SY - 31072025 - Did changes in procedure - InitiateReApplyOperation for posting custom Jnl functionality 
//SRBC-450 - SY - 18112025 - Did changes in procedure - InitiateReApplyOperation for ChargePaymentType of Payload & Original CLE
//SRBC-461 - AM - 12122025 - Did changes in procedure - InitiateReApplyOperation to check the charge payment type while creatin journal
//         - SY - 24122025 - Did changes in procedure - ReapplyOperation and created new procedure -
//SRBC-466 - SY - 30122025 - Did changes in procedure - ApplyCustEntryFormEntry, ReapplyOperation & deleted procedure - ApplyCustEntryFromEntryNew
//SRBC-467 - JSG - 08012026 - Did changes in procedure - InitiateReApplyOperation
codeunit 50103 "ReApply Entries"
{
    procedure InitiateReApplyOperation(inputJson: Text; CustLedEntryNo: Integer; isApplied_Bln: Boolean) ReturnValue: Text
    var
        CustomerLRec: Record Customer;
        SalonRepubliSetup: Record "Salon Republic Setup";
        SourceCodeSetup: Record "Source Code Setup";
        GenJournalLine: Record "Gen. Journal Line";
        GenJournalBatch: Record "Gen. Journal Batch";
        BankingAccountInfo: Record "Banking Account Info";
        TempGenJournalLine: Record "Gen. Journal Line" temporary;
        CustLedgerEntry: Record "Cust. Ledger Entry";
        AutoApplyEntries: Codeunit "Auto Apply Entries";
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        // NoSeriesMgt: Codeunit NoSeriesManagement; ////Am did changes to remove warnings
        NoSeriesMgt: Codeunit "No. Series";
        AccountTypeEnum: Enum "Gen. Journal Account Type";
        BalAccountEnum: Enum "Gen. Journal Account Type";
        JsonObject, JsonObject2 : JsonObject;
        JsonToken, JsontokenValu2, JsonTokenType2 : JsonToken;
        JsonArray: JsonArray;
        EvalutedValue, AccountType, DescriptionTxt : Text;
        AccountNo, BalAccountNo, ChargePaymentType, NextDocNo : Code[20];
        ExternalDocumentNo: Code[35];
        ParentEntryNo, LineNo : Integer;
        LineAmount: Decimal;
        PostingDte: Date;
        LicenseGUID, BankAccountInfoGUID : Guid;
        Error1Msg: Label 'Account Type cannot be blank.';
        Error2Msg: Label 'Customer does not exist.';
        Error3Msg: Label 'Bal. Account Type cannot be blank.';
        Error4Msg: Label 'Bal. Account No. cannot be blank.';
        Error5Msg: Label 'Account No Should not be blank.';
        GenJnlBatch: Record "Gen. Journal Batch";//SRBC-388
        GenJnlBatchPostErrorHandling: Codeunit "Gen Batch Post Error Handling";//SRBC-388
        IsHandled: Boolean;//SRBC-388
    begin
        Clear(ParentEntryNo);
        JsonObject.ReadFrom(inputJson);

        JsonObject.Get('accountType', JsonToken);
        AccountType := DelChr(Format(JsonToken), '<>', '"');
        Evaluate(AccountTypeEnum, AccountType);
        if AccountType = '' then
            exit(Error1Msg);

        JsonObject.Get('accountNo', JsonToken);
        AccountNo := CopyStr(DelChr(Format(JsonToken), '<>', '"'), 1, 20);
        Clear(CustomerLRec);
        if not CustomerLRec.Get(AccountNo) then
            exit(Error2Msg);

        // JsonObject.Get('amount', JsonToken);
        // EvalutedValue := DelChr(Format(JsonToken), '<>', '"');
        // Evaluate(AmountDec, EvalutedValue);

        // HeaderAmountDec := Abs(AmountDec);

        JsonObject.Get('postingDate', JsonToken);
        EvalutedValue := DelChr(Format(JsonToken), '<>', '"');
        Evaluate(PostingDte, EvalutedValue);

        JsonObject.Get('sr_description', JsonToken);
        EvalutedValue := DelChr(Format(JsonToken), '<>', '"');
        Evaluate(DescriptionTxt, CopyStr(EvalutedValue, 1, 100));

        //SRBC-461 Start 17122025
        // JsonObject.Get('balaccountType', JsonToken);
        // EvalutedValue := DelChr(Format(JsonToken), '<>', '"');

        // if EvalutedValue = ' ' then5
        //     exit(Error3Msg);
        // Evaluate(BalAccountEnum, EvalutedValue);
        // JsonObject.Get('balaccountNo', JsonToken);
        // BalAccountNo := CopyStr(DelChr(Format(JsonToken), '<>', '"'), 1, 20);
        // if BalAccountNo = '' then
        //     exit(Error4Msg);
        //SRBC-461 End

        JsonObject.Get('chargePaymentType', JsonToken);
        EvalutedValue := DelChr(Format(JsonToken), '<>', '"');
        Evaluate(ChargePaymentType, CopyStr(EvalutedValue, 1, 20));
        JsonObject.Get('externalDocumentNo', JsonToken);
        EvalutedValue := DelChr(Format(JsonToken), '<>', '"');
        Evaluate(ExternalDocumentNo, CopyStr(EvalutedValue, 1, 35));

        JsonObject.Get('license', JsonToken);
        EvalutedValue := DelChr(Format(JsonToken), '<>', '"');
        Evaluate(LicenseGUID, EvalutedValue);

        JsonObject.Get('bankingAccountInfo', JsonToken);
        EvalutedValue := DelChr(Format(JsonToken), '<>', '"');
        Evaluate(BankAccountInfoGUID, EvalutedValue);

        if AccountNo = '' then
            Error(Error5Msg);
        // if AmountDec = 0 then
        //     Error(Error6Msg);

        //To get Amount
        JsonObject.Get('refundEntries', JsonToken);
        EvalutedValue := DelChr(Format(JsonToken), '<>', '"');
        if JsonArray.ReadFrom(EvalutedValue) then
            foreach JsontokenValu2 in JsonArray do begin
                JsonObject2 := JsontokenValu2.AsObject();
                JsonObject2.Get('amount', JsonTokenType2);
                EvalutedValue := DelChr(Format(JsonTokenType2), '<>', '"');

                Evaluate(LineAmount, EvalutedValue);

                if LineAmount <> 0 then
                    break;
            end;

        SalonRepubliSetup.Get();
        SourceCodeSetup.Get();
        SourceCodeSetup.TestField("Cash Receipt Journal");
        SalonRepubliSetup.TestField("Refund Template");
        SalonRepubliSetup.TestField("Refund Batch");
        //SRBC-461 Start
        SalonRepubliSetup.TestField("Check Refund");
        //if ChargePaymentType = 'CHECK' then//SRBC-467 Old 08012026
        if (ChargePaymentType = 'CHECK') and (SalonRepubliSetup."Create Purch. Inv Refund" = true) then//SRBC-467 New 08012026
            GenJournalBatch.Get(SalonRepubliSetup."Refund Template", SalonRepubliSetup."Check Refund")
        else
            GenJournalBatch.Get(SalonRepubliSetup."Refund Template", SalonRepubliSetup."Refund Batch");
        //SRBC-461 End
        NextDocNo := NoSeriesMgt.GetNextNo(GenJournalBatch."No. Series", Today, false);

        LineNo := NextLineNo(SalonRepubliSetup);

        GenJournalLine.Init();
        GenJournalLine.Validate("Journal Template Name", SalonRepubliSetup."Refund Template");
        //SRBC-461 Start
        //if ChargePaymentType = 'CHECK' then//SRBC-467 Old 08012026
        if (ChargePaymentType = 'CHECK') and (SalonRepubliSetup."Create Purch. Inv Refund" = true) then//SRBC-467 New 08012026
            GenJournalLine.Validate("Journal Batch Name", SalonRepubliSetup."Check Refund")
        else
            GenJournalLine.Validate("Journal Batch Name", SalonRepubliSetup."Refund Batch");
        GenJournalLine.Validate("Bal. Account Type", GenJournalBatch."Bal. Account Type");//SRBC-461 JSG 18122025
        GenJournalLine.Validate("Bal. Account No.", GenJournalBatch."Bal. Account No.");  //17122025
        //SRBC-461 End
        GenJournalLine.Validate("Line No.", Lineno);
        GenJournalLine.Validate("Document Type", GenJournalLine."Document Type"::Refund);
        GenJournalLine.Validate("Posting No. Series", GenJournalBatch."Posting No. Series");
        GenJournalLine.Validate("Document No.", NextDocNo);
        if PostingDte <> 0D then
            GenJournalLine.Validate("Posting Date", PostingDte)
        else
            GenJournalLine.Validate("Posting Date", Today());

        GenJournalLine.Validate("Account Type", AccountTypeEnum);
        GenJournalLine.Validate("Account No.", AccountNo);
        GenJournalLine.Validate(Sr_Description, DescriptionTxt); //SRBC-255
        // GenJournalLine.Validate("Bal. Account Type", BalAccountEnum);//SRBC-461
        // GenJournalLine.Validate("Bal. Account No.", BalAccountNo); //SRBC-461

        if ChargePaymentType <> '' then begin
            //SRBC-461 Start
            if ChargePaymentType = 'DOCUSIGN' then
                GenJournalLine.Validate("Charge Payment Type", 'DOCUSIGN CREDIT/DEBIT')
            else
                GenJournalLine.Validate("Charge Payment Type", ChargePaymentType);
            // GenJournalLine.Validate("Charge Payment Type", ChargePaymentType);
            //SRBC-461 End
            GenJournalLine.Validate("Payment Method Code", ChargePaymentType);
        end;

        if Format(Licenseguid) <> '' then
            GenJournalLine.License := LicenseGUID;

        // if (GenJournalLine."Charge Payment Type" = 'E-PAYMENT') and (GenJournalLine."Payment Method Code" = 'E-PAYMENT') then
        // if Format(BankAccountInfoGUID) <> '' then begin

        //         Clear(BankingAccountInfo);
        // BankingAccountInfo.Get(BankAccountInfoGUID);
        // if BankingAccountInfo."BC Cust. Bank Account" <> '' then
        //     GenJournalLine.Validate("Recipient Bank Account", BankingAccountInfo."BC Cust. Bank Account");
        // GenJournalLine.Validate("Epayment Schedule", true);
        // end;

        // GenJournalLine."External Document No." := ExternalDocumentNo;//SRBC-450
        GenJournalLine.Validate(Amount, Abs(LineAmount));

        Clear(CustLedgerEntry);
        CustLedgerEntry.Get(CustLedEntryNo);
        CustLedgerEntry.CalcFields("Remaining Amount");
        if CustLedgerEntry."Document Type" = CustLedgerEntry."Document Type"::Payment then begin//SRBC-461 23122025
            //SRBC-450 Start
            // if ChargePaymentType in ['E-PAYMENT', 'CHECK', 'DOCUSIGN CREDIT/DEBIT'] then begin //SRBC-461 
            if ChargePaymentType in ['E-PAYMENT', 'CHECK', 'DOCUSIGN'] then begin //SRBC-461 Start
                if not (CustLedgerEntry."Charge/Payment Type" in ['DOCUSIGN CREDIT/DEBIT', 'MONEY ORDE', 'CASHIERS C', 'CHECK', 'E-PAYMENT']) then
                    exit('Original Payment Charge/Payment type is ' + CustLedgerEntry."Charge/Payment Type" + ' which is not equal to Refund Charge/Payment Type ' + ChargePaymentType + '.');
                //Case-1 
                if (ChargePaymentType = 'E-PAYMENT') then
                    if not (CustLedgerEntry."Charge/Payment Type" = 'E-PAYMENT') then
                        exit('Original Payment Charge/Payment type is ' + CustLedgerEntry."Charge/Payment Type" + ' which is not equal to Refund Charge/Payment Type ' + ChargePaymentType + '.');
                //Case-2
                if (ChargePaymentType = 'CHECK') then
                    if not (CustLedgerEntry."Charge/Payment Type" in ['DOCUSIGN CREDIT/DEBIT', 'MONEY ORDE', 'CASHIERS C', 'CHECK', 'E-PAYMENT']) then
                        exit('Original Payment Charge/Payment type is ' + CustLedgerEntry."Charge/Payment Type" + ' which is not equal to Refund Charge/Payment Type ' + ChargePaymentType + '.');
                //Case-3
                // if (ChargePaymentType = 'DOCUSIGN CREDIT/DEBIT') then //SRBC-461 Start
                if (ChargePaymentType = 'DOCUSIGN') then //SRBC-461 Start
                    if not (CustLedgerEntry."Charge/Payment Type" = 'DOCUSIGN CREDIT/DEBIT') then
                        exit('Original Payment Charge/Payment type is ' + CustLedgerEntry."Charge/Payment Type" + ' which is not equal to Refund Charge/Payment Type ' + ChargePaymentType + '.');
                GenJournalLine."External Document No." := CustLedgerEntry."External Document No.";
            end else
                exit('Original Payment Charge/Payment type is ' + CustLedgerEntry."Charge/Payment Type" + ' which is not equal to Refund Charge/Payment Type ' + ChargePaymentType + '.');
            //SRBC-450 End
        end else //SRBC-461 23122025
            if CustLedgerEntry."Document Type" = CustLedgerEntry."Document Type"::"Credit Memo" then//SRBC-461 23122025
                GenJournalLine."External Document No." := CustLedgerEntry."External Document No.";//SRBC-461 23122025
        //GenJournalLine.Validate(Amount, Abs(CustLedgerEntry."Remaining Amount"));

        //if not isApplied_Bln then begin
        if CustLedgerEntry."Document Type" = CustLedgerEntry."Document Type"::Payment then //SRBC-364
            GenJournalLine.Validate("Applies-to Doc. Type", GenJournalLine."Applies-to Doc. Type"::Payment);

        if CustLedgerEntry."Document Type" = CustLedgerEntry."Document Type"::"Credit Memo" then //SRBC-364
            GenJournalLine.Validate("Applies-to Doc. Type", GenJournalLine."Applies-to Doc. Type"::"Credit Memo");

        GenJournalLine.Validate("Applies-to Doc. No.", CustLedgerEntry."Document No.");
        //255
        GenJournalLine.Validate("Recipient Bank Account", CustLedgerEntry."Recipient Bank Account");
        GenJournalLine.Validate("Banking Account Info", CustLedgerEntry."Banking Account Info");
        GenJournalLine.Validate("Payment Intent ID", CustLedgerEntry."Payment Intent ID");

        if (ChargePaymentType = 'E-PAYMENT') then
            GenJournalLine.Validate("Epayment Schedule", true);

        //end;

        GenJournalLine.Insert(true);



        //GenJournalLine.Modify(true);

        TempGenJournalLine.Init();
        TempGenJournalLine.TransferFields(GenJournalLine);
        TempGenJournalLine.Insert();

        SLSingleInstanceCodeunit.ClearTmpCLE();
        UnApplyPaymentBuffer.Reset();
        if UnApplyPaymentBuffer.FindSet() then
            repeat
                if (ParentEntryNo = 0) then
                    if (UnApplyPaymentBuffer.Index = 1) then
                        ParentEntryNo := UnApplyPaymentBuffer."Cust. Ledger Entry No.";

                if (UnApplyPaymentBuffer.Index <> 1) then
                    ReapplyOperation(UnApplyPaymentBuffer."Cust. Ledger Entry No.", ParentEntryNo);
            until UnApplyPaymentBuffer.Next() = 0;
        ReturnValue := 'Refund Entries Created.';
        if SalonRepubliSetup."Auto Post Refund" then
            if TempGenJournalLine.FindSet() then begin
                Commit();
                //SRBC-388 Start
                Clear(GenJnlBatch);
                if GenJnlBatch.Get(GenJournalLine."Journal Template Name", GenJournalLine."Journal Batch Name") then begin
                    if GenJnlBatch."Skip Error lines" then
                        GenJnlBatchPostErrorHandling.PostGenJnlBatch(GenJournalLine, IsHandled, GenJnlPostBatch)
                    else
                        if not GenJnlPostBatch.Run(GenJournalLine) then begin
                            if GuiAllowed then
                                Message(GetLastErrorText());
                        end else
                            ReturnValue := 'Refund Entries Posted.';
                    //SRBC-388 End
                end;
            end;
    end;

    procedure NextLineNo(SalonRepublicSetup: Record "Salon Republic Setup"): Integer
    var
        GenJournalLine: Record "Gen. Journal Line";
    begin
        GenJournalLine.Reset();
        GenJournalLine.SetRange("Journal Template Name", SalonRepublicSetup."Refund Template");
        GenJournalLine.SetRange("Journal Batch Name", SalonRepublicSetup."Refund Batch");
        if GenJournalLine.FindLast() then
            exit(GenJournalLine."Line No." + 10000)
        else
            exit(10000);
    end;

    procedure ReapplyOperation(EntryNo: Integer; ParentEntryNo: Integer)
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
    begin
        if CustLedgerEntry.Get(EntryNo) then
            if CustLedgerEntry.Open then
                ApplyCustEntryFormEntry(CustLedgerEntry, ParentEntryNo);
    end;
    //SRBC-461 24122025 Start
    procedure ApplyCustEntryFormEntry(var ApplyingCustLedgEntry: Record "Cust. Ledger Entry"; ParentEntryNo: Integer)
    var
        CustLedgEntry: Record "Cust. Ledger Entry";
        CustomerLedgerEntry: Record "Cust. Ledger Entry";//SRBC-466
        ValidateCustLedgEntry: Record "Cust. Ledger Entry";
        GeneralLedgerSetup: Record "General Ledger Setup";
        ApplyUnapplyParameters: Record "Apply Unapply Parameters";
        ApplicationDate: Date;
    begin
        Clear(CustLedgEntry);//SRBC-466
        //CustLedgEntry.SetCurrentKey("Customer No.", Open, Positive);
        CustLedgEntry.SetCurrentKey("Customer No.", "Entry No.", "Posting Date");//SRBC-466
        CustLedgEntry.SetFilter("Entry No.", '<>%1', ParentEntryNo);
        CustLedgEntry.SetRange("Customer No.", ApplyingCustLedgEntry."Customer No.");
        CustLedgEntry.SetRange(Open, true);
        CustLedgEntry.Ascending(true);//SRBC-466
        //SRBC-466 Start
        // if (ApplyingCustLedgEntry."Document Type" = ApplyingCustLedgEntry."Document Type"::Invoice) then
        //     CustLedgEntry.SetRange("Document Type", CustLedgEntry."Document Type"::Payment)
        // else
        //     CustLedgEntry.SetRange("Document Type", CustLedgEntry."Document Type"::Invoice);
        if ApplyingCustLedgEntry.Positive then
            CustLedgEntry.SetRange(Positive, false)
        else
            CustLedgEntry.SetRange(Positive, true);
        //SRBC-466 End
        if CustLedgEntry.FindFirst() then begin
            CustEntryApplID := CopyStr(UserId, 1, 50);
            if CustEntryApplID = '' then
                CustEntryApplID := '***';
            if ApplyingCustLedgEntry."Remaining Amount" = 0 then
                ApplyingCustLedgEntry.CalcFields("Remaining Amount");
            ApplyingCustLedgEntry."Applying Entry" := true;
            if ApplyingCustLedgEntry."Applies-to ID" = '' then
                ApplyingCustLedgEntry."Applies-to ID" := CustEntryApplID;
            CustLedgEntry.CalcFields(Amount, "Remaining Amount");
            ApplyingCustLedgEntry.CalcFields(Amount, "Remaining Amount");
            if (Abs(ApplyingCustLedgEntry."Remaining Amount") >= Abs(CustLedgEntry."Remaining Amount")) then begin
                if (ApplyingCustLedgEntry."Remaining Amount" > 0) then
                    ApplyingCustLedgEntry."Amount to Apply" := Abs(CustLedgEntry."Remaining Amount")
                else
                    ApplyingCustLedgEntry."Amount to Apply" := Abs(CustLedgEntry."Remaining Amount") * -1;
            end else
                if (Abs(ApplyingCustLedgEntry."Remaining Amount") < Abs(CustLedgEntry."Remaining Amount")) then
                    if (ApplyingCustLedgEntry."Remaining Amount" > 0) then
                        ApplyingCustLedgEntry."Amount to Apply" := Abs(ApplyingCustLedgEntry."Remaining Amount")
                    else
                        ApplyingCustLedgEntry."Amount to Apply" := Abs(ApplyingCustLedgEntry."Remaining Amount") * -1;
            Codeunit.Run(Codeunit::"Cust. Entry-Edit", ApplyingCustLedgEntry);
            Commit();
            SetApplId(CustLedgEntry, ApplyingCustLedgEntry, CopyStr(UserId(), 1, 50));
            Commit();
            //ApplicationDate := CustEntryApplyPostedEntries.GetApplicationDate(CustLedgEntry);//SRBC-466
            ApplicationDate := CustEntryApplyPostedEntries.GetApplicationDate(ApplyingCustLedgEntry);//SRBC-466
            Clear(ApplyUnapplyParameters);
            //ApplyUnapplyParameters.CopyFromCustLedgEntry(CustLedgEntry);//SRBC-466
            ApplyUnapplyParameters.CopyFromCustLedgEntry(ApplyingCustLedgEntry);//SRBC-466
            GeneralLedgerSetup.GetRecordOnce();
            ApplyUnapplyParameters."Posting Date" := ApplicationDate;
            if GeneralLedgerSetup."Journal Templ. Name Mandatory" then begin
                GeneralLedgerSetup.TestField("Apply Jnl. Template Name");
                GeneralLedgerSetup.TestField("Apply Jnl. Batch Name");
                ApplyUnapplyParameters."Journal Template Name" := GeneralLedgerSetup."Apply Jnl. Template Name";
                ApplyUnapplyParameters."Journal Batch Name" := GeneralLedgerSetup."Apply Jnl. Batch Name";
            end;
            Clear(CustomerLedgerEntry);
            //CustEntryApplyPostedEntries.Apply(CustLedgEntry, ApplyUnapplyParameters);//SRBC-466
            CustEntryApplyPostedEntries.Apply(ApplyingCustLedgEntry, ApplyUnapplyParameters);//SRBC-466
            ApplyingCustLedgEntry."Applying Entry" := false;
            ApplyingCustLedgEntry."Applies-to ID" := '';
            ApplyingCustLedgEntry."Amount to Apply" := 0;
            Clear(ValidateCustLedgEntry);
            if ValidateCustLedgEntry.Get(ApplyingCustLedgEntry."Entry No.") then begin
                ValidateCustLedgEntry.CalcFields("Remaining Amount");
                if (ValidateCustLedgEntry."Remaining Amount" = 0) then
                    exit
                else
                    ApplyCustEntryFormEntry(ValidateCustLedgEntry, ParentEntryNo);
            end;
        end;
    end;
    //SRBC-461 24122025 End

    procedure SetApplId(var CustLedgEntry: Record "Cust. Ledger Entry"; ApplyingCustLedgEntry: Record "Cust. Ledger Entry"; AppliesToID: Code[50])
    var
        TempCustLedgEntry: Record "Cust. Ledger Entry" temporary;
    begin
        CustLedgEntry.LockTable();
        if CustLedgEntry.FindFirst() then begin
            // Make Applies-to ID
            if CustLedgEntry."Applies-to ID" <> '' then
                CustEntryApplID := ''
            else begin
                CustEntryApplID := AppliesToID;
                if CustEntryApplID = '' then begin
                    CustEntryApplID := CopyStr(UserId(), 1, 50);
                    if CustEntryApplID = '' then
                        CustEntryApplID := '***';
                end;
            end;

            TempCustLedgEntry := CustLedgEntry;
            TempCustLedgEntry.Insert();
        end;

        if TempCustLedgEntry.FindSet() then
            repeat
                UpdateCustLedgerEntry(TempCustLedgEntry, ApplyingCustLedgEntry, AppliesToID);
            until TempCustLedgEntry.Next() = 0;
    end;

    local procedure UpdateCustLedgerEntry(var TempCustLedgerEntry: Record "Cust. Ledger Entry" temporary; ApplyingCustLedgerEntry: Record "Cust. Ledger Entry"; AppliesToID: Code[50])
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
        IsHandled: Boolean;
    begin
        IsHandled := false;
        if IsHandled then
            exit;

        CustLedgerEntry.Copy(TempCustLedgerEntry);
        CustLedgerEntry.TestField(Open, true);
        CustLedgerEntry."Applies-to ID" := CustEntryApplID;
        if CustLedgerEntry."Applies-to ID" = '' then begin
            CustLedgerEntry."Accepted Pmt. Disc. Tolerance" := false;
            CustLedgerEntry."Accepted Payment Tolerance" := 0;
        end;
        if ((CustLedgerEntry."Amount to Apply" <> 0) and (CustEntryApplID = '')) or
           (CustEntryApplID = '')
        then
            CustLedgerEntry."Amount to Apply" := 0
        else
            if CustLedgerEntry."Amount to Apply" = 0 then begin
                CustLedgerEntry.CalcFields("Remaining Amount");
                CustLedgerEntry."Amount to Apply" := CustLedgerEntry."Remaining Amount"
            end;

        if CustLedgerEntry."Entry No." = ApplyingCustLedgerEntry."Entry No." then
            CustLedgerEntry."Applying Entry" := ApplyingCustLedgerEntry."Applying Entry";
        CustLedgerEntry.Modify();
    end;

    var
        UnApplyPaymentBuffer: Record "UnApply Payment Buffer";
        SLSingleInstanceCodeunit: Codeunit "SL Single Instance Codeunit";
        CustEntryApplyPostedEntries: Codeunit "CustEntry-Apply Posted Entries";
        CustEntryApplID: Code[50];
}