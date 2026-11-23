//SRBC-455 - AM - 12012026 - Created this codeunit to Refund and Apply multiple entries
//SRBC-455 - LB&NT -16012026 - Modified the procedure InsertInEditDelete to stop inserting, unapplication if there is mistake in any of the entry passed in json payload
//SRBC-455 - LB&NT -15012026 - Created CreateAndApplyRefund procedure for refund journal creation and posting.
//SRBC-455 - LB&NT -16012026 - Did changes in InsertInEditDelete procedure for unapplication and journal creation.
//SRBC-455 - LB&NT -19012026 - Created ReapplyUnappliedEntries procedure for reapplying the open entries.
//SRBC-455 - LB&NT -20012026 - Did changes in CreateAndApplyRefund procedure and used GenJnlPostProcess from CU50014 for posting process.
//SRBC-455 - LB&NT -20012026 - Created FindApplnEntriesDtldtLedgEntry to find the applied entries before unapplication and store it in buffer table.
//SRBC-455 - LB&NT -20012026 - Created InsertUnappliedCLEBuffer to insert data in Unapply Log Table.
//SRBC-455 - AM - 26032026 - Did changes in the procedure InsertEditDeleteTransactions to update charge payment type of Edit delet table and CreateAndApplyRefund to update No. of attempts
//SRBC-488 - SY - 13042026 - Did changes on procedure-InsertEditDeleteTransactions added CopyStr function for field Sr_Description
//SRBC-412 - SY - 03062026 - Did changes on procedure-InsertEditDeleteTransactions for update Json Payload details in API log
//SRBC-412 - AM - 04062026 - Did changes on procedure-InsertEditDeleteTransactions for update Json Payload details in API log
//SRBC-535 - SY - 29092026 - Did changes on procedure-InsertEditDeleteTransactions for update API log Table
codeunit 50124 "Refund Edit Delete Transaction"
{
    procedure InsertEditDeleteTransactions(JsonPayload: Text) ReturnValue: text
    var
        CleEntryNo: Integer;
        EditDeleteTransQue_lRec: Record "Edit Delete Transactions Queue";
        CustLedEntry_lRec: Record "Cust. Ledger Entry";
        PostingDate: Date;
        RefundAmount: Decimal;
        License: Guid;
        ChargePaymentType: Text;
        SrDescription: Text;//SRBC-488
        JsonObject: JsonObject;
        JsonToken: JsonToken;
        ExtenalDocNo: Text;
        JsonArray: JsonArray;
        JsonObject2: JsonObject;
        JsonToken2: JsonToken;
        RefundTransactions: Boolean;
        License_lText: Text;
        PostingDate_lText: Text;
        UnApplyEntriesCU: Codeunit "UnApply Entries";
        EditDeleteCU: Codeunit EditDeleteTransaction;
        RefundCLE: Record "Cust. Ledger Entry";
        ReapplyEntriesCU: Codeunit "ReApply Entries";
        CustLedEntry: Record "Cust. Ledger Entry";
        EditDeleteQueue: Record "Edit Delete Transactions Queue";
        ExternalDocNo: Text;
        UnApplyPaymentBuffer: Record "UnApply Payment Buffer";
        GenEventSubsCU: Codeunit "General EventSub. Mgt.";
        ApplyToCLEEntryNo: Integer;
        TempEditDeleteTransQue: Record "Edit Delete Transactions Queue" temporary; // Temporary table to hold parsed data
        EntryNo: Integer; // For temp record key
        ValidationPassed: boolean;
        Agreement_lRec: Record Agreements;
        CLEAmount: Decimal;
        GuidVar: Guid;
        APILogDetails: Record "API Log Details";
        EnvironmentInformation: Codeunit "Environment Information";
        ProcedureName: Text;
        Amt: Decimal;
        APILogmanagement: codeunit "API Log Management";
        LogEntryNo: Integer; //SRBC-535 04092026
    begin
        // APILogmanagement.InsertLogs(JsonPayload, 'InsertEditDeleteTransactions', '', 0); //SRBC-412 AM 04062026
        APILogmanagement.InsertLogs(JsonPayload, 'InsertEditDeleteTransactions', '', 0, LogEntryNo); //SRBC-535 04092026
        Clear(CleEntryNo);
        Clear(RefundAmount);
        Clear(License);
        Clear(ChargePaymentType);
        Clear(SrDescription);
        Clear(JsonObject);
        Clear(JsonToken);
        ExtenalDocNo := '';
        PostingDate := 0D;
        ValidationPassed := true;
        EntryNo := 0;
        if not JsonObject.ReadFrom(JsonPayload) then
            exit('Invalid JSON format.');
        if JsonObject.Get('sr_description', JsonToken) then
            if not JsonToken.AsValue().IsNull then
                SrDescription := JsonToken.AsValue().AsText();
        if JsonObject.Get('externalDocumentNo', JsonToken) then
            if not JsonToken.AsValue().IsNull then
                ExtenalDocNo := JsonToken.AsValue().AsText();
        //04022026
        if JsonObject.Get('postingdate', JsonToken) then begin
            if not JsonToken.AsValue().IsNull then begin
                PostingDate_lText := JsonToken.AsValue().AsText();
                PostingDate_lText := DelChr(PostingDate_lText, '=', '"');
                if PostingDate_lText <> '' then
                    PostingDate := JsonToken.AsValue().AsDate();
            end else
                PostingDate := Today;
        end;
        // if JsonObject.Get('refundTransaction', JsonToken) then begin
        //     if not JsonToken.AsValue().IsNull then
        //         RefundTransactions := JsonToken.AsValue().AsBoolean();
        //     if not RefundTransactions then
        //         Error('Refund transaction must be True.');
        // end;
        //04022026
        if JsonObject.Get('refundEntries', JsonToken) then begin
            JsonArray := JsonToken.AsArray();
            foreach JsonToken2 in jsonArray do begin
                Clear(CleEntryNo);
                Clear(RefundAmount);
                Clear(License);
                Clear(ChargePaymentType);
                // Clear(PostingDate_lText); //04022026
                // Clear(PostingDate);  //04022026
                Clear(License_lText);
                JsonObject2 := JsonToken2.AsObject();
                //04022026
                // if JsonObject2.Get('refundTransaction', JsonToken) then begin
                //     if not JsonToken.AsValue().IsNull then
                //         RefundTransactions := JsonToken.AsValue().AsBoolean();
                //     if not RefundTransactions then
                //         Error('Refund transaction must be True.');
                // end;
                if JsonObject2.Get('refundAmount', JsonToken) then begin
                    if not JsonToken.AsValue().IsNull then
                        RefundAmount := JsonToken.AsValue().AsDecimal();
                    if RefundAmount <= 0 then
                        Error('Refund Amount must be greater than 0.');
                end;
                if JsonObject2.Get('cleEntryNo', JsonToken) then begin
                    if not JsonToken.AsValue().IsNull then begin
                        CleEntryNo := JsonToken.AsValue().AsInteger();

                        if not CustLedEntry_lRec.Get(CleEntryNo) then
                            Error('There is no customer ledger entry for this entry no. %1', CleEntryNo)
                        else begin
                            if CustLedEntry_lRec.Reversed then
                                Error('Customer Ledger Entry %1 is already part of reversal', CleEntryNo);
                            if not (
                                (CustLedEntry_lRec."Document Type" = CustLedEntry_lRec."Document Type"::Payment) or
                                (CustLedEntry_lRec."Document Type" = CustLedEntry_lRec."Document Type"::"Credit Memo")
                            ) then
                                Error(
                                    'Entry No. %1 must be Payment or Credit Memo.', CustLedEntry_lRec."Entry No.");
                            Agreement_lRec.Reset();
                            // if CustLedEntry_lRec."Agreement ID" <> '{00000000-0000-0000-0000-000000000000}' then
                            //     Agreement_lRec.SetRange("Agreement ID", CustLedEntry_lRec."Agreement ID");
                            Agreement_lRec.SetRange("Customer Code", CustLedEntry_lRec."Customer No.");
                            if Agreement_lRec.FindFirst() then begin
                                CustLedEntry_lRec.CalcFields(Amount);
                                CLEAmount := Abs(CustLedEntry_lRec.Amount);
                                if not Agreement_lRec.MoveoutTerminate then
                                    if RefundAmount > CLEAmount then
                                        Error('Refund Amount %1 cannot be greater than CLE-%2, Amount %3 for non Move-Out/Terminate agreements.', RefundAmount, CleEntryNo, CLEAmount);
                            end else
                                Error('Agreement not found for Customer %1', CustLedEntry_lRec."Customer No.");
                            // Error('Agreement not found for Agreement ID %1 and Customer Code %2', CustLedEntry_lRec."Agreement ID", CustLedEntry_lRec."Customer No.");
                        end;
                    end;
                end;
                if JsonObject2.Get('license', JsonToken) then begin
                    if not JsonToken.AsValue().IsNull() then begin
                        License_lText := JsonToken.AsValue().AsText();
                        License := License_lText;
                    end;
                end;
                //04022026
                // if JsonObject2.Get('postingdate', JsonToken) then begin
                //     if not JsonToken.AsValue().IsNull then begin
                //         PostingDate_lText := JsonToken.AsValue().AsText();
                //         PostingDate_lText := DelChr(PostingDate_lText, '=', '"');
                //         if PostingDate_lText <> '' then
                //             PostingDate := JsonToken.AsValue().AsDate();
                //     end else
                //         PostingDate := Today;
                // end;
                if JsonObject2.Get('chargePaymentType', JsonToken) then
                    if not JsonToken.AsValue().IsNull then begin
                        ChargePaymentType := JsonToken.AsValue().AsText();
                        if not (ChargePaymentType in ['DOCUSIGN', 'CHECK', 'E-PAYMENT']) then
                            Error(
                                'Invalid Charge Payment Type: %1. It must be among DOCUSIGN, CHECK, E-PAYMENT.', ChargePaymentType);
                    end;
                if CustLedEntry_lRec."Document Type" = CustLedEntry_lRec."Document Type"::Payment then begin
                    if chargePaymentType in ['E-PAYMENT', 'CHECK', 'DOCUSIGN'] then begin
                        if not (CustLedEntry_lRec."Charge/Payment Type" in ['DOCUSIGN CREDIT/DEBIT', 'MONEY ORDE', 'CASHIERS C', 'CHECK', 'E-PAYMENT']) then
                            Error('Original Payment Charge/Payment type is ' + CustLedEntry_lRec."Charge/Payment Type" + ' which is not equal to Refund Charge/Payment Type ' + chargePaymentType + '.');
                        //Case-1 
                        if (chargePaymentType = 'E-PAYMENT') then
                            if not (CustLedEntry_lRec."Charge/Payment Type" = 'E-PAYMENT') then
                                Error('Original Payment Charge/Payment type is ' + CustLedEntry_lRec."Charge/Payment Type" + ' which is not equal to Refund Charge/Payment Type ' + chargePaymentType + '.');
                        //Case-2
                        if (chargePaymentType = 'CHECK') then
                            if not (CustLedEntry_lRec."Charge/Payment Type" in ['DOCUSIGN CREDIT/DEBIT', 'MONEY ORDE', 'CASHIERS C', 'CHECK', 'E-PAYMENT']) then
                                Error('Original Payment Charge/Payment type is ' + CustLedEntry_lRec."Charge/Payment Type" + ' which is not equal to Refund Charge/Payment Type ' + chargePaymentType + '.');
                        if (chargePaymentType = 'DOCUSIGN') then
                            if not (CustLedEntry_lRec."Charge/Payment Type" = 'DOCUSIGN CREDIT/DEBIT') then
                                Error('Original Payment Charge/Payment type is ' + CustLedEntry_lRec."Charge/Payment Type" + ' which is not equal to Refund Charge/Payment Type ' + chargePaymentType + '.');
                    end else
                        Error('Original Payment Charge/Payment type is ' + CustLedEntry_lRec."Charge/Payment Type" + ' which is not equal to Refund Charge/Payment Type ' + chargePaymentType + '.');
                end else
                    if not (CustLedEntry_lRec."Document Type" = CustLedEntry_lRec."Document Type"::"Credit Memo") and (ChargePaymentType = 'CHECK') then
                        Error('Charge/Payment Type for refund must be Check');
                EntryNo += 1;
                TempEditDeleteTransQue.Init();
                TempEditDeleteTransQue."Entry No." := EntryNo;
                TempEditDeleteTransQue."CLE Entry No." := CleEntryNo;
                TempEditDeleteTransQue.Amount := RefundAmount;
                //SRBC-455 Start-AM 26032026
                if ChargePaymentType = 'DOCUSIGN' then
                    TempEditDeleteTransQue."Charge Payment Type" := 'DOCUSIGN CREDIT/DEBIT'
                else
                    TempEditDeleteTransQue."Charge Payment Type" := ChargePaymentType;
                //SRBC-455 End-AM 26032026 
                TempEditDeleteTransQue.License := License;
                TempEditDeleteTransQue."Refund Transactions" := true;
                if PostingDate <> 0D then
                    TempEditDeleteTransQue."Posting Date" := PostingDate
                else
                    TempEditDeleteTransQue."Posting Date" := Today;
                TempEditDeleteTransQue."External Document No." := ExtenalDocNo;
                // TempEditDeleteTransQue.Sr_Description := SrDescription;//SRBC-488
                TempEditDeleteTransQue.Validate(Sr_Description, CopyStr(SrDescription, 1, 2048));//SRBC-488
                // TempEditDeleteTransQue."Entry Type" := TempEditDeleteTransQue."Entry Type"::Refund; //AM Not required
                TempEditDeleteTransQue.Insert();
            end;

            // TempEditDeleteTransQue.Reset();
            if TempEditDeleteTransQue.FindSet() then begin
                repeat
                    CustLedEntry_lRec.Get(TempEditDeleteTransQue."CLE Entry No.");
                    Clear(EditDeleteTransQue_lRec);
                    EditDeleteTransQue_lRec.Init();
                    EditDeleteTransQue_lRec.TransferFields(TempEditDeleteTransQue, false); //Need to check once
                    EditDeleteTransQue_lRec.Insert();
                until TempEditDeleteTransQue.Next() = 0;
            end;
            // ReturnValue := 'SUCCESS: Data inserted in Edit Delete table successfully';
            ReturnValue := 'SUCCESS: Refund request initiated successfully.';
            Clear(APILogDetails);
            // ProcedureName := 'InsertInEditDelete';//SRBC-412
            ProcedureName := 'InsertEditDeleteTransactions';//SRBC-412 SY 17042026

            //SRBC-412 Start AM 04062026 
            // APILogManagement.InsertLogs(JsonPayload, ProcedureName, ReturnValue, CleEntryNo); //SRBC-412 NT 27052026
            // APILogmanagement.UpdateAPILog(ProcedureName, ReturnValue, custLedEntry_lRec."Entry No.");//SRBC-535 04092026
            APILogmanagement.UpdateAPILog(ProcedureName, ReturnValue, custLedEntry_lRec."Entry No.", LogEntryNo);//SRBC-535 04092026
            //SRBC-412 End AM 04062026
        end else
            Error('Json tag is missing.');
    end;

    [TryFunction]
    procedure CreateAndApplyRefund(CustLedgerEntry: Record "Cust. Ledger Entry"; var EditDeleteTrans: Record "Edit Delete Transactions Queue")
    var
        GenJnlLine: Record "Gen. Journal Line";
        GenJnlBatch: Record "Gen. Journal Batch";
        NoSeriesMgt: Codeunit "No. Series";
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        CustomBatchPost: Codeunit "Gen Batch Post Error Handling";
        SalonSetup: Record "Salon Republic Setup";
        LineNo: Integer;
        DocumentNo: Code[20];
        PostResult: Dictionary of [Integer, Text];
        PostFailed: Boolean;
        _SalesGenJnlPost_bool: Boolean;
        JournalBatchName: Code[20];
    begin
        SalonSetup.Get();
        SalonSetup.TestField("Refund Template");
        SalonSetup.TestField("Refund Batch");
        SalonSetup.TestField("Check Refund");
        if (EditDeleteTrans."Charge Payment Type" = 'CHECK') and (SalonSetup."Create Purch. Inv Refund" = true) then
            JournalBatchName := SalonSetup."Check Refund"
        else
            JournalBatchName := SalonSetup."Refund Batch";
        if not EditDeleteTrans."Gnl. Creation" then begin
            if not GenJnlBatch.Get(SalonSetup."Refund Template", JournalBatchName) then
                Error('Journal Batch %1 does not exist in Template %2.', JournalBatchName, SalonSetup."Refund Template");
            GenJnlLine.Reset();
            GenJnlLine.SetRange("Journal Template Name", SalonSetup."Refund Template");
            GenJnlLine.SetRange("Journal Batch Name", JournalBatchName);
            if GenJnlLine.FindLast() then
                LineNo := GenJnlLine."Line No." + 10000
            else
                LineNo := 10000;
            GenJnlBatch.TestField("No. Series");
            DocumentNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", EditDeleteTrans."Posting Date", false);
            GenJnlLine.Init();
            GenJnlLine.Validate("Journal Template Name", SalonSetup."Refund Template");
            GenJnlLine.Validate("Journal Batch Name", JournalBatchName);
            GenJnlLine.Validate("Bal. Account Type", GenJnlBatch."Bal. Account Type");
            GenJnlLine.Validate("Bal. Account No.", GenJnlBatch."Bal. Account No.");
            GenJnlLine.Validate("Line No.", LineNo);
            GenJnlLine.Validate("Document Type", GenJnlLine."Document Type"::Refund);
            GenJnlLine.Validate("Posting No. Series", GenJnlBatch."Posting No. Series");
            GenJnlLine.Validate("Document No.", DocumentNo);
            if EditDeleteTrans."Posting Date" <> 0D then
                GenJnlLine.Validate("Posting Date", EditDeleteTrans."Posting Date")
            else
                GenJnlLine.Validate("Posting Date", Today);
            GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::Customer);
            GenJnlLine.Validate("Account No.", CustLedgerEntry."Customer No.");
            GenJnlLine.Validate(License, EditDeleteTrans.License); //AM 12032026
            if CustLedgerEntry."Document Type" = CustLedgerEntry."Document Type"::Payment then
                GenJnlLine.Validate("Applies-to Doc. Type", GenJnlLine."Applies-to Doc. Type"::Payment);
            if CustLedgerEntry."Document Type" = CustLedgerEntry."Document Type"::"Credit Memo" then
                GenJnlLine.Validate("Applies-to Doc. Type", GenJnlLine."Applies-to Doc. Type"::"Credit Memo");
            GenJnlLine.Validate("Applies-to Doc. No.", CustLedgerEntry."Document No.");
            GenJnlLine.Validate(Amount, Abs(EditDeleteTrans.Amount));
            if EditDeleteTrans."Charge Payment Type" <> '' then begin
                //SRBC-455 Start AM 27032026
                // if EditDeleteTrans."Charge Payment Type" = 'DOCUSIGN' then
                //     GenJnlLine.Validate("Charge Payment Type", 'DOCUSIGN CREDIT/DEBIT')
                // else
                //     GenJnlLine.Validate("Charge Payment Type", EditDeleteTrans."Charge Payment Type");
                // GenJnlLine.Validate("Payment Method Code", EditDeleteTrans."Charge Payment Type");
                if EditDeleteTrans."Charge Payment Type" = 'DOCUSIGN CREDIT/DEBIT' then
                    GenJnlLine.Validate("Payment Method Code", 'DOCUSIGN')
                else
                    GenJnlLine.Validate("Payment Method Code", EditDeleteTrans."Charge Payment Type");
                GenJnlLine.Validate("Charge Payment Type", EditDeleteTrans."Charge Payment Type");
                //SRBC-455 End AM 27032026
            end;
            GenJnlLine.Validate(Sr_Description, EditDeleteTrans.Sr_Description);//AM 29012026
            GenJnlLine.Validate("Queue Table Entry No.", EditDeleteTrans."Entry No.");
            GenJnlLine."External Document No." := CustLedgerEntry."External Document No.";
            GenJnlLine.Validate("Recipient Bank Account", CustLedgerEntry."Recipient Bank Account");
            GenJnlLine.Validate("Banking Account Info", CustLedgerEntry."Banking Account Info");
            GenJnlLine.Validate("Payment Intent ID", CustLedgerEntry."Payment Intent ID");
            if EditDeleteTrans."Charge Payment Type" = 'E-PAYMENT' then
                GenJnlLine.Validate("Epayment Schedule", true);
            GenJnlLine.Validate("Refund Transactions", true);
            GenJnlLine.Insert();
            // Commit(); //This can break try function safety 
            EditDeleteTrans.Validate("Gnl. Creation", true);
        end;
        GenJnlLine.Reset();
        GenJnlLine.SetRange("Journal Template Name", SalonSetup."Refund Template");
        GenJnlLine.SetRange("Journal Batch Name", JournalBatchName);
        GenJnlLine.SetRange("Queue Table Entry No.", EditDeleteTrans."Entry No.");
        GenJnlLine.SetRange("Refund Transactions", true);
        if not GenJnlLine.FindFirst() then begin
            EditDeleteTrans.Validate("Error Message", StrSubstNo('There is no entry in Journal for this entry %1 in Edit delete Tansaction table', EditDeleteTrans."Entry No."));
        end;
        // if (SalonSetup."Post Refund Transaction" and EditDeleteTrans."Gnl. Creation") then begin  //040202026
        if (SalonSetup."Auto Post Refund" and EditDeleteTrans."Gnl. Creation") then begin
            if GenJnlBatch."Skip Error lines" then begin
                PostResult := CustomBatchPost.GenJnlPostProcess(GenJnlLine, false, GenJnlPostBatch);
                if Evaluate(_SalesGenJnlPost_bool, PostResult.Get(1)) then begin
                    if _SalesGenJnlPost_bool then begin
                        GenJnlLine.Reset();
                        GenJnlLine.SetRange("Journal Template Name", SalonSetup."Refund Template");
                        // GenJnlLine.SetRange("Journal Batch Name", SalonSetup."Refund Batch");
                        GenJnlLine.SetRange("Journal Batch Name", JournalBatchName);
                        GenJnlLine.SetRange("Queue Table Entry No.", EditDeleteTrans."Entry No.");
                        GenJnlLine.SetRange("Refund Transactions", true);
                        if GenJnlLine.FindFirst() then
                            EditDeleteTrans.Validate("Error Message", PostResult.Get(2))
                        else
                            EditDeleteTrans.Validate("Gnl. Posted", true);
                    end else
                        EditDeleteTrans.Validate("Gnl. Posted", true);
                end;
            end else begin
                if not GenJnlPostBatch.RUN(GenJnlLine) then begin
                    EditDeleteTrans.Validate("Error Message", GetLastErrorText());
                end else
                    EditDeleteTrans.Validate("Gnl. Posted", true);
            end;
            //SRBC-455 Start 26032026
            // if not EditDeleteTrans.Exclude then
            //     EditDeleteTrans."No. of attempts" += 1;
            // if EditDeleteTrans."No. of attempts" = SalonSetup."No. of attempts" then
            //     EditDeleteTrans.Exclude := true;

            //SRBC-455 End 26032026
        end else
            EditDeleteTrans.Validate("Error Message", 'Auto Post Refund on Salon Setup is false');
    end;

    [TryFunction]
    procedure ReapplyUnappliedEntries(ParentCLEEntryNo: Integer)
    var
        UnappliedCLEBuffer: Record "Unapplied CLE Buffer";
        UnappliedCLE: Record "Cust. Ledger Entry";
        ReapplyEntriesCU: Codeunit "ReApply Entries";
    begin
        UnappliedCLEBuffer.Reset();
        UnappliedCLEBuffer.SetRange("Source CLE Entry No.", ParentCLEEntryNo);

        if UnappliedCLEBuffer.FindSet() then
            repeat
                if UnappliedCLE.Get(UnappliedCLEBuffer."Unapplied CLE Entry No.") then begin
                    UnappliedCLE.CalcFields("Remaining Amount");
                    if UnappliedCLE.Open then begin
                        ReapplyEntriesCU.ReapplyOperation(UnappliedCLE."Entry No.", ParentCLEEntryNo);
                    end;
                end;
            until UnappliedCLEBuffer.Next() = 0;
    end;

    [TryFunction]
    procedure FindApplnEntriesDtldtLedgEntry(var CreateCustLedgEntry: Record "Cust. Ledger Entry")
    var
        DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
        CLE: Record "Cust. Ledger Entry";
        EditDeleteQueue: Record "Edit Delete Transactions Queue";
        UnappliedCLEBuffer: Record "Unapplied CLE Buffer";
    begin
        DtldCustLedgEntry1.SetCurrentKey("Cust. Ledger Entry No.");
        DtldCustLedgEntry1.SetRange("Cust. Ledger Entry No.", CreateCustLedgEntry."Entry No.");
        DtldCustLedgEntry1.SetRange(Unapplied, false);
        if DtldCustLedgEntry1.Find('-') then
            repeat
                if DtldCustLedgEntry1."Cust. Ledger Entry No." =
                   DtldCustLedgEntry1."Applied Cust. Ledger Entry No."
                then begin
                    DtldCustLedgEntry2.Init();
                    DtldCustLedgEntry2.SetCurrentKey("Applied Cust. Ledger Entry No.", "Entry Type");
                    DtldCustLedgEntry2.SetRange(
                      "Applied Cust. Ledger Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                    DtldCustLedgEntry2.SetRange("Entry Type", DtldCustLedgEntry2."Entry Type"::Application);
                    DtldCustLedgEntry2.SetRange(Unapplied, false);
                    if DtldCustLedgEntry2.Find('-') then
                        repeat
                            if DtldCustLedgEntry2."Cust. Ledger Entry No." <>
                               DtldCustLedgEntry2."Applied Cust. Ledger Entry No."
                            then begin
                                CLE.SetCurrentKey("Entry No.");
                                CLE.SetRange("Entry No.", DtldCustLedgEntry2."Cust. Ledger Entry No.");
                                if CLE.Find('-') then begin
                                    InsertUnappliedCLEBuffer(CreateCustLedgEntry, CLE."Entry No.", DtldCustLedgEntry2.Amount);
                                end
                            end;
                        until DtldCustLedgEntry2.Next() = 0;
                end else begin
                    CLE.SetCurrentKey("Entry No.");
                    CLE.SetRange("Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                    if CLE.Find('-') then begin
                        InsertUnappliedCLEBuffer(CreateCustLedgEntry, CLE."Entry No.", DtldCustLedgEntry1.Amount);
                    end
                end;
            until DtldCustLedgEntry1.Next() = 0;
    end;


    procedure InsertUnappliedCLEBuffer(SourceCLE: Record "Cust. Ledger Entry"; UnappliedCLEEntryNo: Integer; Amount: Decimal)
    var
        EditDeleteQueue: Record "Edit Delete Transactions Queue";
        UnappliedCLEBuffer: Record "Unapplied CLE Buffer";
    begin
        UnappliedCLEBuffer.Reset();
        UnappliedCLEBuffer.DeleteAll();
        EditDeleteQueue.Reset();
        EditDeleteQueue.SetRange("CLE Entry No.", SourceCLE."Entry No.");
        EditDeleteQueue.SetRange("Refund Transactions", true);
        if not EditDeleteQueue.FindFirst() then
            exit;
        UnappliedCLEBuffer.Init();
        UnappliedCLEBuffer."Entry No." := 0;
        UnappliedCLEBuffer."Source CLE Entry No." := SourceCLE."Entry No.";
        UnappliedCLEBuffer."Unapplied CLE Entry No." := UnappliedCLEEntryNo;
        UnappliedCLEBuffer."Customer No." := SourceCLE."Customer No.";
        UnappliedCLEBuffer."Document Type" := SourceCLE."Document Type";
        UnappliedCLEBuffer."Document No." := SourceCLE."Document No.";
        UnappliedCLEBuffer."Posting Date" := SourceCLE."Posting Date";
        UnappliedCLEBuffer.Amount := Amount;
        UnappliedCLEBuffer."Unapplied Date-Time" := CurrentDateTime();
        UnappliedCLEBuffer."Unapplied By User" := UserId();
        UnappliedCLEBuffer.Insert();
    end;
}
