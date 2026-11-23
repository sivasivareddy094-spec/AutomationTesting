
//SRBC-368 - 03062025 - AM - Added a procedure UpdateCustIDNameEmail to update customer id ,customer name and customer email from contact based on License.
//SRBC-428 - 18092025 - AM - Added a procedure UpdateOldCleForDimLicTransType to update the previous fields
codeunit 50115 "TEST CU"
{
    Permissions = tabledata "G/L Entry" = rm;//SRBC-299


    [EventSubscriber(ObjectType::Table, Database::DemoVirtualTable, OnAfterInsertEvent, '', false, false)]
    local procedure DemoVirtualTable_OnAfterInsertEvent(var Rec: Record DemoVirtualTable)
    begin
        // Message('Row Inserted With Entry No. -- %1', Rec."Entry No.");
        rec.Amount := 99;
        Rec.Modify();
    end;


    [EventSubscriber(ObjectType::Table, Database::DemoVirtualTable, OnBeforeModifyEvent, '', false, false)]
    local procedure DemoVirtualTable_OnBeforeModifyEvent(var Rec: Record DemoVirtualTable)
    begin

        Rec."Weekly Fee" := 199;

    end;

    [EventSubscriber(ObjectType::Table, Database::DemoVirtualTable, OnAfterModifyEvent, '', false, false)]
    local procedure DemoVirtualTable_OnAfterModifyEvent(var Rec: Record DemoVirtualTable)
    begin
        //Message('Row modified With Entry No. -- %1', Rec."Entry No.");

    end;

    procedure AutoReverseCLETransactionsTEST(EntryNo: Integer; EditCharge_iBln: Boolean; DeleteCharge_iBln: Boolean) ReturnValue: Text
    //Edit Charge -- Delete Charge

    var
        CLE: Record "Cust. Ledger Entry";
        ModOriginalCLE: Record "Cust. Ledger Entry";
        ModReverseCLE: Record "Cust. Ledger Entry";
        ReversalEntry: Record "Reversal Entry";
        ReversePaymentRecJournal: Codeunit "Reverse Payment Rec. Journal";
        CalcRunningCustBalance: Codeunit "Calc. Running Cust. Balance";
        CustEntryApplyPostedEntries: Codeunit "CustEntry-Apply Posted Entries";
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        ApplyUnapplyParameters: Record "Apply Unapply Parameters";
        ApplicationEntryNo: Integer;
        IsApplied_gBln: Boolean;
        UnapplyEntries: Codeunit "UnApply Entries";
        SingleInstanceMgt: Codeunit "Single Instance Mgt.";
        CustomCustomerLedgerEntry: Record "Custom CustLed Entry";
        ReverseCustomCLE: Record "Custom CustLed Entry";
    begin
        if EntryNo = 0 then
            exit('Entry No Input Parameter is Blank');
        if EditCharge_iBln and DeleteCharge_iBln then
            exit('Both Edit and Delete Charge cannot be TRUE ');

        if NOT (EditCharge_iBln) and NOT (DeleteCharge_iBln) then
            exit('Both Edit and Delete Payment cannot be FALSE ');

        CLE.get(EntryNo);

        //SRBC-248
        ApplicationEntryNo := CustEntryApplyPostedEntries.FindLastApplEntry(CLE."Entry No."); //Nishant
        if ApplicationEntryNo <> 0 then
            IsApplied_gBln := true;
        if IsApplied_gBln then
            UnapplyEntries.OnBeforeUnApplyValidation(CLE."Entry No.", false);
        SingleInstanceMgt.MultipleUnApply(false);
        SingleInstanceMgt.ClearAppliedEntryNo();
        Commit();
        //SRBC-248


        ModOriginalCLE.Reset();
        ModOriginalCLE.GET(CLE."Entry No.");
        if EditCharge_iBln then
            ModOriginalCLE."Edit Charge" := true;
        if DeleteCharge_iBln then
            ModOriginalCLE."Delete Charge" := true;
        ModOriginalCLE."Transaction Type" := ModOriginalCLE."Transaction Type"::Adjustment;
        ModOriginalCLE."Payment Status" := ModOriginalCLE."Payment Status"::Adjustment;
        ModOriginalCLE.Modify();

        ReversePaymentRecJournal.ErrorIfEntryIsNotReversable(ModOriginalCLE);
        ReversalEntry.SetHideWarningDialogs;
        ReversalEntry.ReverseTransaction(ModOriginalCLE."Transaction No.");


        //NU-Start
        CustomCustomerLedgerEntry.Reset();
        if CustomCustomerLedgerEntry.Get(ModOriginalCLE."Entry No.") then begin
            CustomCustomerLedgerEntry."Running Balance" := 0;
            CustomCustomerLedgerEntry.Modify(true);
        end;

        Clear(ModOriginalCLE);
        ModOriginalCLE.Reset();
        if ModOriginalCLE.get(CLE."Entry No.") then begin
            ModOriginalCLE.Validate("Payment Status", ModOriginalCLE."Payment Status"::Adjustment);
            ModOriginalCLE.Modify;
        end;
        //NU-End


        ModReverseCLE.Reset();
        ModReverseCLE.SetRange("Reversed Entry No.", CLE."Entry No.");
        ModReverseCLE.FindFirst();
        if EditCharge_iBln then
            ModReverseCLE."Edit Charge" := true;
        if DeleteCharge_iBln then
            ModReverseCLE."Delete Charge" := true;
        ModReverseCLE."Transaction Type" := ModReverseCLE."Transaction Type"::Adjustment;
        ModReverseCLE."Payment Status" := ModReverseCLE."Payment Status"::Adjustment;
        ModReverseCLE.Modify();
        ReturnValue := 'Success';
        ReverseCustomCLE.Reset();
        //NU-Start
        if ReverseCustomCLE.Get(ModReverseCLE."Entry No.") then begin
            ReverseCustomCLE."Running Balance" := 0;
            ReverseCustomCLE.Modify(true);
        end;
        //NU-End
    end;

    procedure StudioTransferProcess(FromCustomeriCod: Code[20]; ToCustomeriCod: Code[20]) Returnvalue: Text
    //---API---
    //https://api.businesscentral.dynamics.com/v2.0/9e7d71bf-c626-4e27-b4ef-87e6fecd8b47/Development/ODataV4/StudioTransferCustProcess_StudioTransferProcess?Company=CRONUS%20USA%2C%20Inc.
    var
        myInt: Integer;
        CustomerFromRec: Record Customer;
        CustomerToRec: Record Customer;
        CLERec: Record "Cust. Ledger Entry";
        CLERec2: Record "Cust. Ledger Entry";
        TotalFromCustAmount: Decimal;
        //Start - AM - BC26 - 12092025 - Codeunit 'NoSeriesManagement' is marked for removal.
        // NoSeriesMgt: Codeunit NoSeriesManagement;
        NoSeries_lCdu: Codeunit "No. Series";
        //End - AM - BC26 - 12092025
        GenJnlBatch: Record "Gen. Journal Batch";
        NextDocNo: Code[20];
        GJLine: Record "Gen. Journal Line";
        TempGJLine: Record "Gen. Journal Line" temporary;
        MarkGenJnlLine: Record "Gen. Journal Line";
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        Lineno: Integer;
        SalonRepubliSetup: Record "Salon Republic Setup";
        GJLineRec: Record "Gen. Journal Line";
        FromCUstomer: Code[20];
        ToCustomer: Code[20];
    begin
        TempGJLine.Reset();
        SalonRepubliSetup.Get();
        SalonRepubliSetup.TestField("Studio Transfer Template");
        SalonRepubliSetup.TestField("Studio Transfer Batch");
        FromCustomeriCod := 'C24730';
        ToCustomeriCod := 'C24700';
        CustomerFromRec.get(FromCustomeriCod);
        CustomerToRec.get(ToCustomeriCod);
        CLERec.Reset();
        CLERec.SetRange("Customer No.", CustomerFromRec."No.");
        CLERec.SetRange(Open, true);
        if CLERec.FindSet() then begin
            if not SalonRepubliSetup."Consolidate Studio Transfer" then begin
                repeat
                    CLERec.CalcFields("Remaining Amount");

                    GJLineRec.RESET();
                    GJLineRec.SETRANGE("Journal Template Name", SalonRepubliSetup."Studio Transfer Template");
                    GJLineRec.SETRANGE("Journal Batch Name", SalonRepubliSetup."Studio Transfer Batch");
                    IF GJLineRec.FINDLAST THEN
                        Lineno := GJLineRec."Line No." + 10000
                    ELSE
                        Lineno := 10000;
                    GJLine.INIT();
                    GJLine.VALIDATE("Journal Template Name", SalonRepubliSetup."Studio Transfer Template");
                    GJLine.VALIDATE("Journal Batch Name", SalonRepubliSetup."Studio Transfer Batch");
                    GJLine.VALIDATE("Line No.", Lineno);
                    GJLine.VALIDATE("Document No.", ('ST' + CLERec."Document No."));
                    GJLine.VALIDATE("Account Type", GJLine."Account Type"::Customer);
                    GJLine.Validate("Account No.", CustomerFromRec."No.");
                    GJLine.Validate("Bal. Account Type", CLERec."Bal. Account Type");
                    GJLine.Validate("Bal. Account No.", CLERec."Bal. Account No.");
                    GJLine.Validate("Shortcut Dimension 1 Code", CLERec."Global Dimension 1 Code");
                    GJLine.Validate("Shortcut Dimension 2 Code", CLERec."Global Dimension 2 Code");
                    GJLine.Validate(Description, CLERec.Description);
                    GJLine.Validate("External Document No.", CLERec."External Document No.");
                    GJLine.Validate(License, CLERec.License);
                    GJLine.Validate(Amount, (CLERec."Remaining Amount" * -1));
                    GJLine.Validate("Posting Date", Today);
                    GJLine.Validate("Applies-to Doc. Type", CLERec."Document Type");
                    GJLine.Validate("Applies-to Doc. No.", CLERec."Document No.");
                    GJLine.Validate("Charge Payment Type", CLERec."Charge/Payment Type");
                    GJLine.Validate("Transaction Type CRM", CLERec."Transaction Type");
                    //GJLine.Validate("Account Ledger GUID CRM", fromAccLedgerGUID); //SRBC-290
                    GJLine.Validate("Studio Transfer", true);
                    GJLine.INSERT(true);
                    TempGJLine.Init();
                    TempGJLine.TransferFields(GJLine);
                    TempGJLine.Insert();
                    // to 
                    Lineno += 10000;
                    GJLine.INIT();
                    GJLine.VALIDATE("Journal Template Name", SalonRepubliSetup."Studio Transfer Template");
                    GJLine.VALIDATE("Journal Batch Name", SalonRepubliSetup."Studio Transfer Batch");
                    GJLine.VALIDATE("Line No.", Lineno);
                    GJLine.VALIDATE("Document Type", CLERec."Document Type");
                    GJLine.VALIDATE("Document No.", ('ST' + CLERec."Document No."));
                    GJLine.VALIDATE("Account Type", GJLine."Account Type"::Customer);
                    GJLine.Validate("Account No.", CustomerToRec."No.");
                    GJLine.Validate("Bal. Account Type", CLERec."Bal. Account Type");
                    GJLine.Validate("Bal. Account No.", CLERec."Bal. Account No.");
                    GJLine.Validate("Shortcut Dimension 1 Code", CLERec."Global Dimension 1 Code");
                    GJLine.Validate("Shortcut Dimension 2 Code", CLERec."Global Dimension 2 Code");
                    GJLine.Validate(Description, CLERec.Description);
                    GJLine.Validate(License, CLERec.License);
                    GJLine.Validate("External Document No.", CLERec."External Document No.");
                    GJLine.Validate(Amount, CLERec."Remaining Amount");
                    GJLine.Validate("Posting Date", Today);
                    GJLine.Validate("Charge Payment Type", CLERec."Charge/Payment Type");
                    GJLine.Validate("Transaction Type CRM", CLERec."Transaction Type");
                    //GJLine.Validate("Account Ledger GUID CRM", toAccLedgerGUID); //SRBC-290
                    //GJLine.Validate("Applies-to Doc. No.", CLERec."Document No.");
                    GJLine.Validate("Studio Transfer", true);
                    GJLine.INSERT(true);
                    TempGJLine.TransferFields(GJLine);
                    TempGJLine.Insert();
                until CLERec.next = 0;
                Returnvalue := 'success';
            end else begin
                CLERec2.Reset();
                CLERec2.SetRange("Customer No.", CustomerFromRec."No.");
                CLERec2.SetRange(Open, true);
                if CLERec2.FindSet() then begin
                    repeat
                        CLERec2.CalcFields("Remaining Amount");
                        TotalFromCustAmount += CLERec2."Remaining Amount";
                    until CLERec2.Next() = 0;
                    //SRBC-290
                    if TotalFromCustAmount = 0 then begin
                        Error('Total Remaining Amount is Zero');
                    end;
                    //SRBC-290
                    GenJnlBatch.Get(SalonRepubliSetup."Studio Transfer Template", SalonRepubliSetup."Studio Transfer Batch");
                    // NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);
                    NextDocNo := NoSeries_lCdu.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);

                    GJLineRec.RESET();
                    GJLineRec.SETRANGE("Journal Template Name", SalonRepubliSetup."Studio Transfer Template");
                    GJLineRec.SETRANGE("Journal Batch Name", SalonRepubliSetup."Studio Transfer Batch");
                    IF GJLineRec.FINDLAST THEN
                        Lineno := GJLineRec."Line No." + 10000
                    ELSE
                        Lineno := 10000;
                    //From
                    GJLine.INIT();
                    GJLine.VALIDATE("Journal Template Name", SalonRepubliSetup."Studio Transfer Template");
                    GJLine.VALIDATE("Journal Batch Name", SalonRepubliSetup."Studio Transfer Batch");
                    GJLine.VALIDATE("Line No.", Lineno);
                    //SRBC-290
                    if TotalFromCustAmount > 0 then begin
                        GJLine.Validate("Document Type", GJLine."Document Type"::"Credit Memo");
                        GJLine.Validate("Charge Payment Type", SalonRepubliSetup."Balance Transfer CR");
                    end else begin
                        GJLine.Validate("Document Type", GJLine."Document Type"::Invoice); //SRBC-365
                        GJLine.Validate("Charge Payment Type", SalonRepubliSetup."Balance Transfer DR");
                    end;

                    //SRBC-290
                    GJLine.VALIDATE("Document No.", (NextDocNo));
                    GJLine.VALIDATE("Account Type", GJLine."Account Type"::Customer);
                    GJLine.Validate("Account No.", CustomerFromRec."No.");
                    GJLine.Validate("Bal. Account Type", GJLine."Bal. Account Type"::"G/L Account");
                    GJLine.Validate("Bal. Account No.", SalonRepubliSetup."Studio Transfer Bal. Account");
                    GJLine.Validate("Shortcut Dimension 1 Code", CustomerFromRec."Global Dimension 1 Code");
                    GJLine.Validate("Shortcut Dimension 2 Code", CustomerFromRec."Global Dimension 2 Code");
                    // GJLine.Validate(Description, 'BALANCE TRANSFER' + '' + AmtLbl + ' ' + Format(Round(TotalFromCustAmount, 0.01, '=')));
                    //GJLine.Validate("External Document No.", CLERec."External Document No.");
                    //Evaluate(license, CustomerFromRec."CRM Contact ID");
                    // GJLine.Validate(License, license);
                    GJLine.Validate(Amount, (TotalFromCustAmount * -1));
                    GJLine.Validate("Posting Date", Today);
                    // GJLine.Validate("Applies-to Doc. Type", CLERec."Document Type");
                    // GJLine.Validate("Applies-to Doc. No.", CLERec."Document No.");
                    //GJLine.Validate("Charge Payment Type", SalonRepubliSetup."Balance Transfer CR");  //Credit //SRBC-290
                    //GJLine.Validate("Transaction Type CRM", CLERec."Transaction Type"); //SRBC-290
                    //GJLine.Validate("Account Ledger GUID CRM", fromAccLedgerGUID); //SRBC-290
                    GJLine.Validate("Studio Transfer", true);
                    GJLine.INSERT(true);
                    TempGJLine.Init();
                    TempGJLine.TransferFields(GJLine);
                    TempGJLine.Insert();

                    // to 
                    Lineno += 10000;
                    GJLine.INIT();
                    GJLine.VALIDATE("Journal Template Name", SalonRepubliSetup."Studio Transfer Template");
                    GJLine.VALIDATE("Journal Batch Name", SalonRepubliSetup."Studio Transfer Batch");
                    GJLine.VALIDATE("Line No.", Lineno);
                    //SRBC-290
                    if TotalFromCustAmount > 0 then begin
                        GJLine.Validate("Document Type", GJLine."Document Type"::Invoice); //SRBC-365
                        GJLine.Validate("Charge Payment Type", SalonRepubliSetup."Balance Transfer DR");
                    end else begin
                        GJLine.Validate("Document Type", GJLine."Document Type"::"Credit Memo");
                        GJLine.Validate("Charge Payment Type", SalonRepubliSetup."Balance Transfer CR");
                    end;
                    //SRBC-290
                    //GJLine.VALIDATE("Document Type", GJLine."Document Type"::Payment);
                    GJLine.VALIDATE("Document No.", (NextDocNo));
                    GJLine.VALIDATE("Account Type", GJLine."Account Type"::Customer);
                    GJLine.Validate("Account No.", CustomerToRec."No.");
                    GJLine.Validate("Bal. Account Type", GJLine."Bal. Account Type"::"G/L Account");
                    GJLine.Validate("Bal. Account No.", SalonRepubliSetup."Studio Transfer Bal. Account");
                    GJLine.Validate("Shortcut Dimension 1 Code", CLERec."Global Dimension 1 Code");
                    GJLine.Validate("Shortcut Dimension 2 Code", CLERec."Global Dimension 2 Code");
                    GJLine.Validate(Description, CLERec.Description);
                    GJLine.Validate(License, CLERec.License);
                    //GJLine.Validate("External Document No.", CLERec."External Document No.");
                    GJLine.Validate(Amount, (TotalFromCustAmount));
                    GJLine.Validate("Posting Date", Today);
                    //GJLine.Validate("Charge Payment Type", SalonRepubliSetup."Balance Transfer DR");  //Debit //SRBC-290
                    //GJLine.Validate("Transaction Type CRM", CLERec."Transaction Type"); //SRBC-290
                    //GJLine.Validate("Account Ledger GUID CRM", toAccLedgerGUID); //SRBC-290
                    //GJLine.Validate("Applies-to Doc. No.", CLERec."Document No.");
                    GJLine.Validate("Studio Transfer", true);
                    GJLine.INSERT(true);
                    TempGJLine.Init();
                    TempGJLine.TransferFields(GJLine);
                    TempGJLine.Insert();
                    Returnvalue := ' Consolidation Success';
                end;
            end;
        end;
    end;

    procedure ApplyEntryForNewPayment(jsonPayload: Text) ReturnValue: Text
    //Edit Payment - Delete Payment New Payment
    var
        APILogmanagement: Codeunit "API Log Management";
        JsonString: Text;
        JsonArray: JsonArray;
        JsonObject: JsonObject;
        ReturnJsonObject: JsonObject;
        JsonTokenType: JsonToken;
        JsonTokenValue: JsonToken;
        JsonText: Text[2000];
        JsonItem: JsonObject;
        i: Integer;
        Customer_Rec: Record Customer;
        Cust_lRec: Record Customer;
        CustBankAcc: Record "Customer Bank Account";
        GeneJournaLine_Rec: Record "Gen. Journal Line";
        Amt: Decimal;
        AppliedEntry: JsonObject;
        JsonResponse: JsonArray;
        JsonArra2: JsonArray;
        JsonTokeValue: JsonToken;
        JsonObject2: JsonObject;
        JsontokenValu2: JsonToken;
        Jsonstring2: Text;
        JsonTokenType2: JsonToken;
        J: Integer;
        AccountNo: Code[20];
        AccountType: Text;
        BalAccType: Text;
        BalAccEnum: Enum "Gen. Journal Account Type";
        BalAccNo: Code[20];
        AccountTypeEnum: Enum "Gen. Journal Account Type";
        Amtounttex: Text;
        EntryNoText: Text;
        EntryNo: Integer;
        GJLine_Rec: Record "Gen. Journal Line";
        CLERec: Record "Cust. Ledger Entry";
        GJLine: Record "Gen. Journal Line";
        FindLastGJLine: Record "Gen. Journal Line";
        InsertConvFeeGJLine: Record "Gen. Journal Line";
        TempGJConvFeeLine: Record "Gen. Journal Line" temporary;
        TempGJLine: Record "Gen. Journal Line" temporary;
        CustEntryEdit: CODEUNIT "Cust. Entry-Edit";
        Lineno: Integer;
        SalonRepubliSetup: Record "Salon Republic Setup";
        GJLineRec: Record "Gen. Journal Line";
        CLE: Record "Cust. Ledger Entry";
        ApplyCustEntries: Page "Apply Customer Entries";
        EntryAmt: Decimal;
        //Start - AM - BC26 - 12092025 - Codeunit 'NoSeriesManagement' is marked for removal.
        // NoSeriesMgt: Codeunit NoSeriesManagement;
        NoSeries_lCdu: Codeunit "No. Series";
        //End - AM - BC26 - 12092025
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        GenJnlBatch: Record "Gen. Journal Batch";
        NextDocNo: Code[20];
        Totaamout: Decimal;
        Headeramount: Decimal;
        //Start - AM - BC26 - 12092025 Method 'NoSeriesManagement' is marked for removal.
        // _NoSeries: Codeunit NoSeriesManagement;
        _NoSeries: Codeunit "No. Series";
        //End - AM - BC26 - 12092025 
        Postingndate: Date;
        PostingDatetext: Text;
        Charge_Payment_Type: Text;
        Charge_Payment_TypeCod: Code[20];
        External_Document_No: Code[50];
        External_DocumentCod: Code[35];
        descriptionJsonTxt: Text;
        description: Text[2048];
        License: Text;
        Licenseguid: Guid;
        bankingAccountInfo: Text;
        bankingAccountInfoGUID: Guid;
        //SRBC-290
        accountledgerID: Text;
        accountledgerGUID: Guid;
        ConFeeaccountledgerID: Text;
        ConFeeaccountledgerGUID: Guid;
        //SRBC-290
        ConvenienceFee: Text;
        ConvenienceFeeDec: Decimal;
        SourceCOdeSetup_rec: Record "Source Code Setup";
        BankAccInfo_lRec: Record "Banking Account Info";
        AutoApplyCLEEntries: Codeunit "Auto Apply Entries";
        SingleInstance: Codeunit "SL Single Instance Codeunit";
        ApplicationPostedMsg: Label 'The application was successfully posted.';

        //SRBC-297 Start
        _CustomGenJnlBatchPost: Codeunit "Gen Batch Post Error Handling";
        _SalesGenJnlPost: Dictionary of [Integer, Text];
        _CashRcptGenJnlPost: Dictionary of [Integer, Text];
        _SalesGenJnlPost_bool: Boolean;
        _CashRcptGenJnlPost_bool: Boolean;
        //SRBC-297 End
        //SRBC-362 Start
        SalesJournal_Dict: Dictionary of [Integer, Text];
        CashReceiptJournal_Dict: Dictionary of [Integer, Text];
        SalesJournalResponseTxt: Text;
        CashReceiptJournalTxt: Text;
        ReturnText: Text;
        JsonObj: JsonObject;
        CLE_lRec: Record "Cust. Ledger Entry";
        CLE_lRec1: Record "Cust. Ledger Entry";
        CLEEntryNo: Integer; //SRBC-412 - API logs in ledger functions
        ConvFeeEntryNo: Integer;//SRBC-412 - API logs in ledger functions
    //SRBC-362 End
    begin
        //SRBC-362 Start
        Clear(JsonObj);
        Clear(SalesJournal_Dict);
        Clear(CashReceiptJournal_Dict);
        ReturnText := '';
        CashReceiptJournalTxt := '';
        SalesJournalResponseTxt := '';
        //SRBC-362 End

        //SRBC-297 Start
        Clear(_CustomGenJnlBatchPost);
        Clear(_SalesGenJnlPost);
        Clear(_CashRcptGenJnlPost);
        Clear(_SalesGenJnlPost_bool);
        Clear(_CashRcptGenJnlPost_bool);
        //SRBC-297 End

        Headeramount := 0;
        JsonText := '{"accountType":"CUSTOMER","accountNo":"C28180","amount":"-11.0","convenienceFee":"1.0","postingDate":"2025-08-22","Sr_Description":" ","balaccountType":"G/L Account","balaccountNo":"10099","chargePaymentType":"CHECK","externalDocumentNo":"229","license":"fe36795d-d4de-ef11-a730-0022480c0766","bankingAccountInfo":"00000000-0000-0000-0000-000000000000","appliesEntries":[],"accountledgerID":"1c40d6db-7f77-f011-b4ab-6045bd0224a6","convFeeLedgerId":"1c50d6db-6f77-c011-b2ab-6145ba0224a7"}';
        if not JsonObject.ReadFrom(JsonText) then
            exit('Invalid JSON format.');

        JsonObject.Get('accountType', JsonTokenType);
        AccountType := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(AccountTypeEnum, AccountType);
        if AccountType = '' then
            //exit('Account Type cannot be blank');
             Error('Account Type cannot be blank');//SRBC-412 

        JsonObject.Get('accountNo', JsonTokenType);
        AccountNo := DelChr(Format(JsonTokenType), '<>', '"');
        Customer_Rec.reset;
        if not Customer_Rec.get(AccountNo) then
            // exit('Customer does not exist.');
            Error('Customer does not exist.');//SRBC-412 

        JsonObject.Get('amount', JsonTokenType);
        Amtounttex := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(Amt, Amtounttex);
        Headeramount := Abs(Amt);

        JsonObject.Get('postingDate', JsonTokenType);
        PostingDatetext := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(Postingndate, PostingDatetext);

        JsonObject.Get('Sr_Description', JsonTokenType);
        descriptionJsonTxt := DelChr(Format(JsonTokenType), '<>', '"');
        //Evaluate(description, CopyStr(descriptionJsonTxt, 1, 100));
        Evaluate(description, descriptionJsonTxt);

        JsonObject.Get('balaccountType', JsonTokenType);
        BalAccType := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(BalAccEnum, BalAccType);
        if BalAccType = ' ' then
            // exit('Bal Account Type cannot be blank');
            Error('Bal Account Type cannot be blank');//SRBC-412 

        JsonObject.Get('balaccountNo', JsonTokenType);
        BalAccNo := DelChr(Format(JsonTokenType), '<>', '"');
        if BalAccNo = '' then
            // exit('Bal Account No cannot be blank');
            Error('Bal Account No cannot be blank');//SRBC-412 

        JsonObject.Get('chargePaymentType', JsonTokenType);
        Charge_Payment_Type := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(Charge_Payment_TypeCod, CopyStr(Charge_Payment_Type, 1, 20));

        JsonObject.Get('externalDocumentNo', JsonTokenType);
        External_Document_No := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(External_DocumentCod, CopyStr(External_Document_No, 1, 35));

        JsonObject.Get('license', JsonTokenType);
        License := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(Licenseguid, License);

        JsonObject.Get('bankingAccountInfo', JsonTokenType);
        bankingAccountInfo := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(bankingAccountInfoGUID, bankingAccountInfo);

        JsonObject.Get('convenienceFee', JsonTokenType);
        ConvenienceFee := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(ConvenienceFeeDec, ConvenienceFee);
        //SRBC-290
        JsonObject.Get('accountledgerID', JsonTokenType);
        accountledgerID := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(accountledgerGUID, accountledgerID);
        if accountledgerID = '' then
            Error('Account Ledger GUID Must have a Value');

        JsonObject.Get('convFeeLedgerId', JsonTokenType);
        ConFeeaccountledgerID := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(ConFeeaccountledgerGUID, ConFeeaccountledgerID);
        //SRBC-290
        if AccountNo = '' then
            Error('Account No Should not be blank');
        if Amt = 0 then
            Error('Amount Should not be blank');

        SalonRepubliSetup.Get();
        SourceCOdeSetup_rec.Get();

        SalonRepubliSetup.TestField("New Payment Template");
        SalonRepubliSetup.TestField("New Payment Batch");
        SourceCOdeSetup_rec.TestField("Cash Receipt Journal");
        GenJnlBatch.Get(SalonRepubliSetup."New Payment Template", SalonRepubliSetup."New Payment Batch");
        //Start - AM - BC26 - 12092025 Method 'GetNextNo' is marked for removal.
        // NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);
        NextDocNo := NoSeries_lCdu.GetNextNo(GenJnlBatch."No. Series", Today);
        //End - AM - BC26 - 12092025 


        GJLineRec.RESET();
        GJLineRec.SETRANGE("Journal Template Name", SalonRepubliSetup."New Payment Template");
        GJLineRec.SETRANGE("Journal Batch Name", SalonRepubliSetup."New Payment Batch");
        IF GJLineRec.FINDLAST THEN
            Lineno := GJLineRec."Line No." + 10000
        ELSE
            Lineno := 10000;

        GJLine.INIT();
        GJLine.VALIDATE("Journal Template Name", SalonRepubliSetup."New Payment Template");
        GJLine.VALIDATE("Journal Batch Name", SalonRepubliSetup."New Payment Batch");
        GJLine.VALIDATE("Line No.", Lineno);
        GJLine.Validate("Document Type", GJLine."Document Type"::Payment);
        GJLine.Validate("Posting No. Series", GenJnlBatch."Posting No. Series");
        GJLine.VALIDATE("Document No.", NextDocNo);
        if Postingndate <> 0D then
            GJLine.Validate("Posting Date", Postingndate)
        else
            GJLine.Validate("Posting Date", Today);

        GJLine.VALIDATE("Account Type", AccountTypeEnum); //CRM
        GJLine.Validate("Account No.", AccountNo);
        if description <> '' then //SRBC-210
            GJLine.Validate(Sr_Description, description)
        else
            GJLine.Validate(Sr_Description, Customer_Rec.Name);

        GJLine.Validate("Bal. Account Type", BalAccEnum); //CRM
        GJLine.VALIDATE("Bal. Account No.", BalAccNo);//CRM
        GJLine.Validate("Banking Account Info", bankingAccountInfoGUID);  //CRM //SRBC-226
        GJLine.Validate("Account Ledger GUID CRM", accountledgerGUID); //SRBC-290
        if Charge_Payment_TypeCod <> '' then begin
            GJLine.Validate("Charge Payment Type", Charge_Payment_TypeCod);
            GJLine.Validate("Payment Method Code", Charge_Payment_TypeCod);
        end;

        if Format(Licenseguid) <> '' then
            GJLine.License := Licenseguid;
        if (GJLine."Charge Payment Type" = 'E-PAYMENT') AND (GJLine."Payment Method Code" = 'E-PAYMENT') then begin
            //Uncomment in PROD 
            // if Format(bankingAccountInfoGUID) <> '' then begin
            //     BankAccInfo_lRec.Reset();
            //     BankAccInfo_lRec.Get(bankingAccountInfoGUID);
            //     if BankAccInfo_lRec."BC Cust. Bank Account" <> '' then
            //         if Format(BankAccInfo_lRec.sr_agreement) <> '' then begin//27 NOV
            //             GJLine.Validate("Recipient Bank Account", BankAccInfo_lRec."BC Cust. Bank Account"); //TED1
            //         end;
            // end;
            //Uncomment in PROD 
            GJLine.Validate("Epayment Schedule", true);
        end;

        GJLine."External Document No." := External_DocumentCod;
        GJLine.Validate(Amount, -Headeramount);
        GJLine.INSERT(true);
        TempGJLine.Init();
        TempGJLine.TransferFields(GJLine);
        TempGJLine.Insert();
        SingleInstance.ClearTmpCLE();
        //ReturnValue := 'Applied Entries Inserted';
        JsonObject.Get('appliesEntries', JsonTokenType);
        JsonString := DelChr(Format(JsonTokenType), '<>', '"');
        if JsonArra2.ReadFrom(JsonString) then begin
            foreach JsontokenValu2 in JsonArra2 do begin
                JsonObject2 := JsontokenValu2.AsObject();
                JsonObject2.Get('entryNo', JsonTokenType2);
                EntryNoText := DelChr(Format(JsonTokenType2), '<>', '"');
                Evaluate(EntryNo, EntryNoText);

                JsonObject2.Get('amount', JsonTokenType2);
                Jsonstring2 := DelChr(Format(JsonTokenType2), '<>', '"');
                Evaluate(EntryAmt, Jsonstring2);

                //Apply entry
                Headeramount -= EntryAmt;
                CLE.Reset();
                CLE.SetRange("Customer No.", AccountNo);
                CLE.SetRange("Entry No.", EntryNo);
                cle.SetRange(Open, true);
                if CLE.FindFirst() then begin
                    if CLE."Document Type" <> CLE."Document Type"::Invoice then
                        Error('Please Pass Document Type Invoice');
                    if EntryAmt <> 0 then
                        SingleInstance.InsertTempAutoApply(EntryNo, EntryAmt);
                end;
            end;
            AutoApplyCLEEntries.ApplyEntryForNewPaymentTEST(GJLine);
            SingleInstance.ClearTmpCLE();
            CashReceiptJournal_Dict.Add(1, 'true');//SRBC-362
            // ReturnValue := 'Status Code:200/Cash Receipt Journal - Created Successfully';
            // ReturnValue := SICU.ReturnMsg('', 'Cash Rcpt. Journals Created');//SRBC-362
            // ReturnValue := 'Cash Rcpt. Journals Created';
            //Create Invoice Line for CONV. FEE for EPAYMENT - START
            //SRBC-185
            TempGJConvFeeLine.Reset();
            TempGJConvFeeLine.DeleteAll();
            if (Charge_Payment_TypeCod = 'E-PAYMENT') AND (ConvenienceFeeDec > 0) AND not IsNullGuid(ConFeeaccountledgerGUID) then begin
                //SRBC-290
                // if ConFeeaccountledgerID = '' then
                //     Error('Con. Fee Account Ledger GUID cannot be left blank.');
                // //SRBC-290
                SalonRepubliSetup.TestField("Epay Conv. Fee Template");
                SalonRepubliSetup.TestField("Epay Conv. Fee Batch");
                //SalonRepubliSetup.TestField("Convenience Fee");
                SourceCOdeSetup_rec.TestField("Sales Journal");

                GenJnlBatch.Get(SalonRepubliSetup."Epay Conv. Fee Template", SalonRepubliSetup."Epay Conv. Fee Batch");
                //Start - AM - BC26 - 12092025 Method 'GetNextNo' is marked for removal.
                // NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);
                NextDocNo := NoSeries_lCdu.GetNextNo(GenJnlBatch."No. Series", Today);
                //Start - AM - BC26 - 12092025 Method 'GetNextNo' is marked for removal.

                //FIND LAST line
                FindLastGJLine.RESET();
                FindLastGJLine.SETRANGE("Journal Template Name", SalonRepubliSetup."Epay Conv. Fee Template");
                FindLastGJLine.SETRANGE("Journal Batch Name", SalonRepubliSetup."Epay Conv. Fee Batch");
                IF FindLastGJLine.FINDLAST THEN
                    Lineno := FindLastGJLine."Line No." + 10000
                ELSE
                    Lineno := 10000;

                //Insert GJ LINE for CONV FEE
                InsertConvFeeGJLine.INIT();
                InsertConvFeeGJLine.VALIDATE("Journal Template Name", SalonRepubliSetup."Epay Conv. Fee Template");
                InsertConvFeeGJLine.VALIDATE("Journal Batch Name", SalonRepubliSetup."Epay Conv. Fee Batch");
                InsertConvFeeGJLine.VALIDATE("Line No.", Lineno);
                InsertConvFeeGJLine.Validate("Document Type", InsertConvFeeGJLine."Document Type"::Invoice);
                InsertConvFeeGJLine.Validate("Posting No. Series", GenJnlBatch."Posting No. Series");
                InsertConvFeeGJLine.VALIDATE("Document No.", NextDocNo);
                if Postingndate <> 0D then
                    InsertConvFeeGJLine.Validate("Posting Date", Postingndate)
                else
                    InsertConvFeeGJLine.Validate("Posting Date", Today);
                InsertConvFeeGJLine.VALIDATE("Account Type", AccountTypeEnum);
                InsertConvFeeGJLine.Validate("Account No.", AccountNo);

                if description <> '' then //SRBC-210
                    InsertConvFeeGJLine.Validate(Sr_Description, description)
                else
                    InsertConvFeeGJLine.Validate(Sr_Description, Customer_Rec.Name);


                InsertConvFeeGJLine.Validate("Bal. Account Type", GenJnlBatch."Bal. Account Type"); //CRM
                InsertConvFeeGJLine.VALIDATE("Bal. Account No.", GenJnlBatch."Bal. Account No.");//CRM
                InsertConvFeeGJLine.Validate("Banking Account Info", bankingAccountInfoGUID);  //CRM //SRBC-226
                InsertConvFeeGJLine.Validate("Account Ledger GUID CRM", ConFeeaccountledgerGUID); //SRBC-290
                InsertConvFeeGJLine.Validate("Charge Payment Type", 'E-PAY FEE');
                InsertConvFeeGJLine.Validate("Payment Method Code", 'BANK');
                if Format(Licenseguid) <> '' then
                    InsertConvFeeGJLine.License := Licenseguid;
                InsertConvFeeGJLine."External Document No." := External_DocumentCod;
                InsertConvFeeGJLine.Validate(Amount, ConvenienceFeeDec);
                InsertConvFeeGJLine.INSERT(true);

                //insert in temp
                TempGJConvFeeLine.Init();
                TempGJConvFeeLine.TransferFields(InsertConvFeeGJLine);
                TempGJConvFeeLine.Insert();

                //Post CONV FEE 
                SalesJournal_Dict.Add(1, 'true');//SRBC-362
                // ReturnValue := SICU.ReturnMsg('Conv Fee Invoice Created', '');//SRBC-362
                // ReturnValue := 'Conv Fee Invoice Created';//SRBC-362
                // ReturnValue := 'Status Code:200/Sales Journal - Created Successfully/Cash Receipt Journal - Created Successfully';
                if SalonRepubliSetup."Auto Post New Payment" then begin
                    if TempGJConvFeeLine.FindSet() then begin
                        Commit();
                        //SRBC-297 Start
                        Clear(GenJnlBatch);
                        GenJnlBatch.Reset();
                        GenJnlBatch.SetRange("Journal Template Name", InsertConvFeeGJLine."Journal Template Name");
                        GenJnlBatch.SetRange(Name, InsertConvFeeGJLine."Journal Batch Name");
                        if GenJnlBatch.FindFirst() then begin
                            if GenJnlBatch."Skip Error lines" then begin
                                _SalesGenJnlPost := _CustomGenJnlBatchPost.GenJnlPostProcess(InsertConvFeeGJLine, false, GenJnlPostBatch);
                                if Evaluate(_SalesGenJnlPost_bool, _SalesGenJnlPost.Get(1)) then
                                    if _SalesGenJnlPost_bool then begin//SRBC-362
                                        SalesJournal_Dict.Add(2, 'false');//SRBC-362
                                        // ReturnValue := _SalesGenJnlPost.Get(2)//SRBC-362
                                    end else begin//SRBC-362
                                        SalesJournal_Dict.Add(2, 'true');//SRBC-362
                                        // ReturnValue := 'Conv. Fee Posted';//SRBC-362
                                    end;//SRBC-362
                            end else begin
                                if not GenJnlPostBatch.RUN(InsertConvFeeGJLine) then begin
                                    IF GuiAllowed then
                                        Message(GetLastErrorText());
                                    SalesJournal_Dict.Add(2, 'false');
                                end else
                                    SalesJournal_Dict.Add(2, 'true');
                                // ReturnValue := 'Conv. Fee Posted';//SRBC-362
                            end;
                        end;
                        //SRBC-297 End
                    end;
                end;
            end;
            //     ReturnValue := SICU.ReturnMsg('Not to Created', '');//SRBC-362
            //SRBC-185
            //Create Invoice Line for CONV. FEE for EPAYMENT - END

            //Post Payment
            if SalonRepubliSetup."Auto Post New Payment" then begin
                if TempGJLine.FindSet() then begin
                    Commit();
                    //SRBC-297 Start
                    Clear(GenJnlBatch);
                    GenJnlBatch.Reset();
                    GenJnlBatch.SetRange("Journal Template Name", GJLine."Journal Template Name");
                    GenJnlBatch.SetRange(Name, GJLine."Journal Batch Name");
                    if GenJnlBatch.FindFirst() then begin
                        if GenJnlBatch."Skip Error lines" then begin
                            _CashRcptGenJnlPost := _CustomGenJnlBatchPost.GenJnlPostProcess(GJLine, false, GenJnlPostBatch);
                            if Evaluate(_CashRcptGenJnlPost_bool, _CashRcptGenJnlPost.Get(1)) then
                                if _CashRcptGenJnlPost_bool then begin
                                    CashReceiptJournal_Dict.Add(2, 'false');
                                    //ReturnValue := _CashRcptGenJnlPost.Get(2)
                                end else begin//SRBC-362
                                    CashReceiptJournal_Dict.Add(2, 'true');
                                    // ReturnValue := 'New Payment Entries Posted';//SRBC-362
                                end;//SRBC-362
                        end else begin
                            //SRBC-290
                            if not GenJnlPostBatch.RUN(GJLine) then begin
                                IF GuiAllowed then
                                    Message(GetLastErrorText());
                                CashReceiptJournal_Dict.Add(2, 'false');//SRBC-362
                                // ReturnValue := GetLastErrorText();//SRBC-362
                            end else begin
                                CashReceiptJournal_Dict.Add(2, 'true');//SRBC-362
                                // ReturnValue := 'New Payment Entries Posted';//SRBC-362
                            end;
                            //SRBC-290
                        end;
                    end;
                    //SRBC-297 End
                end;
            end;
            //SRBC-362 Start
            CashReceiptJournalTxt := CashReceiptJournal_Dict.Get(1);
            if ConvenienceFeeDec = 0 then begin
                if (not SalesJournal_Dict.ContainsKey(1)) and (CashReceiptJournalTxt = 'false') then begin
                    Clear(JsonObj);
                    JsonObj.Add('Status Code', '400, Convenience Fee is Zero, Payment Journal Failed to Create');
                end;
                if (not SalesJournal_Dict.ContainsKey(1)) and (CashReceiptJournalTxt = 'true') then begin
                    Clear(JsonObj);
                    JsonObj.Add('Status Code', '200, Convenience Fee is Zero, Payment Journal Created Successfully');
                end;
                if (not SalesJournal_Dict.ContainsKey(1)) and (CashReceiptJournalTxt = 'true') then begin
                    if SalonRepubliSetup."Auto Post New Payment" then begin
                        CLE_lRec.Reset();
                        CLE_lRec.SetRange("CRM AccountLedger ID", accountledgerID);
                        if CLE_lRec.FindFirst() then begin
                            Clear(JsonObj);
                            JsonObj.Add('Status Code', '201, Convenience Fee is Zero, Payment Journal Posted Successfully');
                        end else begin
                            Clear(JsonObj);
                            JsonObj.Add('Status Code', '401, Convenience Fee is Zero, Payment Journal Failed to Post');
                        end;
                    end;
                end;
            end;
            if ConvenienceFeeDec <> 0 then begin
                if (not SalesJournal_Dict.ContainsKey(1)) and (CashReceiptJournalTxt = 'false') then begin
                    Clear(JsonObj);
                    JsonObj.Add('Status Code', '402, Convenience Fee and Payment Journal Failed to Create');
                end;
                if (not SalesJournal_Dict.ContainsKey(1)) and (CashReceiptJournalTxt = 'true') then begin
                    Clear(JsonObj);
                    JsonObj.Add('Status Code', '403, Convenience Fee Journal Failed to Create and Payment Journal Created Successfully');
                end;
                if (SalesJournal_Dict.ContainsKey(1)) and (CashReceiptJournalTxt = 'false') then begin
                    Clear(JsonObj);
                    JsonObj.Add('Status Code', '404, Convenience Fee Journal Created Successfully and Payment Journal Failed to Create');
                end;
                if (SalesJournal_Dict.ContainsKey(1)) and (CashReceiptJournalTxt = 'true') then begin
                    Clear(JsonObj);
                    JsonObj.Add('Status Code', '405, Convenience Fee and Payment Journal Created Successfully');
                end;

                if (SalesJournal_Dict.ContainsKey(1)) and (CashReceiptJournalTxt = 'true') then begin
                    if SalonRepubliSetup."Auto Post New Payment" then begin
                        CLE_lRec.Reset();
                        CLE_lRec.SetRange("CRM AccountLedger ID", accountledgerID);
                        CLE_lRec1.Reset();
                        CLE_lRec1.SetRange("CRM AccountLedger ID", ConFeeaccountledgerGUID);
                        if CLE_lRec1.FindFirst() and CLE_lRec.FindFirst() then begin
                            Clear(JsonObj);
                            JsonObj.Add('Status Code', '202, Convenience Fee and Payment Journal Posted Successfully');
                        end else begin
                            if (not CLE_lRec1.FindFirst()) and (not CLE_lRec.FindFirst()) then begin
                                Clear(JsonObj);
                                JsonObj.Add('Status Code', '406, Convenience Fee and Payment Journal Failed to Post');
                            end else begin
                                if (CLE_lRec1.FindFirst()) and (not CLE_lRec.FindFirst()) then begin
                                    Clear(JsonObj);
                                    JsonObj.Add('Status Code', '407, Convenience Fee Journal Posted Successfully and Payment Journal Failed to Post');
                                end else begin
                                    if (not CLE_lRec1.FindFirst()) and (CLE_lRec.FindFirst()) then begin
                                        Clear(JsonObj);
                                        JsonObj.Add('Status Code', '408, Convenience Fee Journal Failed to Post and Payment Journal Posted Successfully');
                                    end;
                                end;
                            end;
                        end;
                    end;
                end else begin
                    if (not SalesJournal_Dict.ContainsKey(1)) and (CashReceiptJournalTxt = 'true') then begin
                        if SalonRepubliSetup."Auto Post New Payment" then begin
                            CLE_lRec.Reset();
                            CLE_lRec.SetRange("CRM AccountLedger ID", accountledgerID);
                            CLE_lRec1.Reset();
                            CLE_lRec1.SetRange("CRM AccountLedger ID", ConFeeaccountledgerGUID);
                            if CLE_lRec1.FindFirst() and CLE_lRec.FindFirst() then begin
                                Clear(JsonObj);
                                if Charge_Payment_Type = 'E-PAYMENT' then
                                    JsonObj.Add('Status Code', '202, Convenience Fee and Payment Journal Posted Successfully')
                                else
                                    JsonObj.Add('Status Code', '202, Payment Journal Posted Successfully');
                            end else begin
                                if (not CLE_lRec1.FindFirst()) and (not CLE_lRec.FindFirst()) then begin
                                    Clear(JsonObj);
                                    JsonObj.Add('Status Code', '406, Convenience Fee and Payment Journal Failed to Post');
                                end else begin
                                    if (CLE_lRec1.FindFirst()) and (not CLE_lRec.FindFirst()) then begin
                                        Clear(JsonObj);
                                        JsonObj.Add('Status Code', '407, Convenience Fee Journal Posted Successfully and Payment Journal Failed to Post');
                                    end else begin
                                        if (not CLE_lRec1.FindFirst()) and (CLE_lRec.FindFirst()) then begin
                                            Clear(JsonObj);
                                            JsonObj.Add('Status Code', '408, Convenience Fee Journal Failed to Post and Payment Journal Posted Successfully');
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end else begin
                        if (not SalesJournal_Dict.ContainsKey(1)) and (CashReceiptJournalTxt = 'false') then begin
                            if SalonRepubliSetup."Auto Post New Payment" then begin
                                CLE_lRec.Reset();
                                CLE_lRec.SetRange("CRM AccountLedger ID", accountledgerID);
                                CLE_lRec1.Reset();
                                CLE_lRec1.SetRange("CRM AccountLedger ID", ConFeeaccountledgerGUID);
                                if CLE_lRec1.FindFirst() and CLE_lRec.FindFirst() then begin
                                    Clear(JsonObj);
                                    JsonObj.Add('Status Code', '202, Convenience Fee and Payment Journal Posted Successfully');
                                end else begin
                                    if (not CLE_lRec1.FindFirst()) and (not CLE_lRec.FindFirst()) then begin
                                        Clear(JsonObj);
                                        JsonObj.Add('Status Code', '406, Convenience Fee and Payment Journal Failed to Post');
                                    end else begin
                                        if (CLE_lRec1.FindFirst()) and (not CLE_lRec.FindFirst()) then begin
                                            Clear(JsonObj);
                                            JsonObj.Add('Status Code', '407, Convenience Fee Journal Posted Successfully and Payment Journal Failed to Post');
                                        end else begin
                                            if (not CLE_lRec1.FindFirst()) and (CLE_lRec.FindFirst()) then begin
                                                Clear(JsonObj);
                                                JsonObj.Add('Status Code', '408, Convenience Fee Journal Failed to Post and Payment Journal Posted Successfully');
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end else begin
                            if (SalesJournal_Dict.ContainsKey(1)) and (CashReceiptJournalTxt = 'false') then begin
                                if SalonRepubliSetup."Auto Post New Payment" then begin
                                    CLE_lRec.Reset();
                                    CLE_lRec.SetRange("CRM AccountLedger ID", accountledgerID);
                                    CLE_lRec1.Reset();
                                    CLE_lRec1.SetRange("CRM AccountLedger ID", ConFeeaccountledgerGUID);
                                    if CLE_lRec1.FindFirst() and CLE_lRec.FindFirst() then begin
                                        Clear(JsonObj);
                                        JsonObj.Add('Status Code', '202, Convenience Fee and Payment Journal Posted Successfully');
                                    end else begin
                                        if (not CLE_lRec1.FindFirst()) and (not CLE_lRec.FindFirst()) then begin
                                            Clear(JsonObj);
                                            JsonObj.Add('Status Code', '406, Convenience Fee and Payment Journal Failed to Post');
                                        end else begin
                                            if (CLE_lRec1.FindFirst()) and (not CLE_lRec.FindFirst()) then begin
                                                Clear(JsonObj);
                                                JsonObj.Add('Status Code', '407, Convenience Fee Journal Posted Successfully and Payment Journal Failed to Post');
                                            end else begin
                                                if (not CLE_lRec1.FindFirst()) and (CLE_lRec.FindFirst()) then begin
                                                    Clear(JsonObj);
                                                    JsonObj.Add('Status Code', '408, Convenience Fee Journal Failed to Post and Payment Journal Posted Successfully');
                                                end;
                                            end;
                                        end;
                                    end;
                                end;
                            end;
                        end;
                    end;
                end;
            end;
            JsonObj.WriteTo(ReturnValue);
            //SRBC-362 End

            //SRBC-412 START - API logs in ledger functions
            if SalonRepubliSetup."Auto Post New Payment" and (CashReceiptJournalTxt = 'true') then begin
                //     CLE.Reset();
                //     CLE.SetRange("CRM AccountLedger ID", accountledgerGUID);
                //     CLE.SetRange("Document Type", CLE."Document Type"::Payment);
                //     if CLE.FindFirst() then
                //         CLEEntryNo := CLE."Entry No.";
                // end;
                // // Get Convenience Fee Entry No if applicable
                // if (ConvenienceFeeDec > 0) and (ConFeeaccountledgerGUID <> '00000000-0000-0000-0000-000000000000') then begin
                //     CLE.Reset();
                //     CLE.SetRange("CRM AccountLedger ID", ConFeeaccountledgerGUID);
                //     CLE.SetRange("Document Type", CLE."Document Type"::Invoice);
                //     if CLE.FindFirst() then
                //         ConvFeeEntryNo := CLE."Entry No.";
                // end else
                //     // Explicitly set to 0 or empty if no convenience fee was processed
                //     ConvFeeEntryNo := 0;
                CLE.Reset();
                // Find the posted entry by journal details since CRM AccountLedger ID will be populated after posting
                CLE.SetRange("Document Type", CLE."Document Type"::Payment);
                CLE.SetRange("Document No.", GJLine."Document No.");
                CLE.SetRange("Posting Date", GJLine."Posting Date");
                CLE.SetRange("Customer No.", GJLine."Account No.");
                CLE.SetRange(Amount, GJLine.Amount);
                if CLE.FindFirst() then
                    CLEEntryNo := CLE."Entry No."
            end else
                CLEEntryNo := 0;

            // Get Convenience Fee Entry No if applicable
            if (ConvenienceFeeDec > 0) and (ConFeeaccountledgerGUID <> '00000000-0000-0000-0000-000000000000') then begin
                CLE.Reset();
                CLE.SetRange("Document Type", CLE."Document Type"::Invoice);
                CLE.SetRange("Document No.", InsertConvFeeGJLine."Document No.");
                CLE.SetRange("Posting Date", InsertConvFeeGJLine."Posting Date");
                CLE.SetRange("Customer No.", InsertConvFeeGJLine."Account No.");
                CLE.SetRange(Amount, InsertConvFeeGJLine.Amount);
                if CLE.FindFirst() then
                    ConvFeeEntryNo := CLE."Entry No."
            end else
                ConvFeeEntryNo := 0;

            JsonObj.Add('BC Entry No', Format(CLEEntryNo));
            JsonObj.Add('Conv Fee Entry No', Format(ConvFeeEntryNo));
            JsonObj.WriteTo(ReturnValue);

            //     APILogmanagement.InsertLogDetails(
            //         Amt,
            //        AccountNo,
            //        ConvenienceFeeDec,
            //        Postingndate,
            //        BalAccType,
            //        BalAccNo,
            //        Charge_Payment_TypeCod,
            //        Licenseguid,
            //        bankingAccountInfoGUID,
            //        accountledgerGUID,
            //        ConFeeaccountledgerGUID,
            //        'ApplyEntryForNewPayment',
            //       ReturnValue, CLEEntryNo
            //    );//SRBC-412 END - API logs in ledger functions
            // APILogmanagement.InsertLogDetailsforAll(jsonPayload, 'ApplyEntryForNewPayment', ReturnValue, CLEEntryNo);
        end;
    end;
    //end;
    local procedure SetApplyingCustLedgEntryGenJnlLine(var GenJlines: Record "Gen. Journal Line")
    var
        Customer: Record Customer;
    begin
        TempApplyingCustLedgEntry."Entry No." := 1;
        TempApplyingCustLedgEntry."Posting Date" := GenJnlLine."Posting Date";
        TempApplyingCustLedgEntry."Document Type" := GenJnlLine."Document Type";
        TempApplyingCustLedgEntry."Document No." := GenJnlLine."Document No.";
        if GenJnlLine."Bal. Account Type" = GenJnlLine."Account Type"::Customer then begin
            TempApplyingCustLedgEntry."Customer No." := GenJnlLine."Bal. Account No.";
            Customer.Get(TempApplyingCustLedgEntry."Customer No.");
            TempApplyingCustLedgEntry.Description := Customer.Name;
        end else begin
            TempApplyingCustLedgEntry."Customer No." := GenJnlLine."Account No.";
            TempApplyingCustLedgEntry.Description := GenJnlLine.Description;
        end;
        TempApplyingCustLedgEntry."Currency Code" := GenJnlLine."Currency Code";
        TempApplyingCustLedgEntry.Amount := GenJnlLine.Amount;
        TempApplyingCustLedgEntry."Remaining Amount" := GenJnlLine.Amount;
    end;

    procedure CheckCustLedgEntry(var CustLedgerEntry: Record "Cust. Ledger Entry")
    var
        RaiseError: Boolean;
    begin
        if CustLedgerEntry.FindSet() then
            repeat
                if CalcType = CalcType::"Gen. Jnl. Line" then begin
                    RaiseError := TempApplyingCustLedgEntry."Posting Date" < CustLedgerEntry."Posting Date";
                    //OnBeforeEarlierPostingDateError(TempApplyingCustLedgEntry, CustLedgerEntry, RaiseError, CalcType.AsInteger(), OK);
                    if RaiseError then
                        Error(
                            EarlierPostingDateErr, TempApplyingCustLedgEntry."Document Type", TempApplyingCustLedgEntry."Document No.",
                            CustLedgerEntry."Document Type", CustLedgerEntry."Document No.");

                    //OnCheckCustLedgEntryOnAfterEarlierPostingDateTest(TempApplyingCustLedgEntry, Rec, CalcType, OK);
                end;

                //OnCheckCustLedgEntryOnBeforeCheckAgainstApplnCurrency(CustLedgerEntry, GenJnlLine, TempApplyingCustLedgEntry, CalcType);

                if TempApplyingCustLedgEntry."Entry No." <> 0 then begin
                    //OnCheckCustLedgEntryOnBeforeCheckAgainstApplnCurrencyWhenEntryNoIsNotNull(CustLedgerEntry, GenJnlLine);
                    GenJnlApply.CheckAgainstApplnCurrency(
                        ApplnCurrencyCode, CustLedgerEntry."Currency Code", GenJnlLine."Account Type"::Customer, true);
                end;
            until CustLedgerEntry.Next() = 0;
    end;

    local procedure SetCustEntryApplyID(var CustLEntry: Record "Cust. Ledger Entry"; GJlines: Record "Gen. Journal Line")
    var
        myInt: Integer;
    begin
        // CustLedgEntry.Copy(CustLEntry);
        // CustLedgEntry.SetRecFilter();
        CustEntrySetApplID.SetApplId(CustLedgEntry, TempApplyingCustLedgEntry, GJlines."Document No.");
    end;

    procedure ApplyEntryForNewPayment2()
    //Edit Payment - Delete Payment
    var
        JsonString: Text;
        JsonArray: JsonArray;
        JsonObject: JsonObject;
        ReturnJsonObject: JsonObject;
        JsonTokenType: JsonToken;
        JsonTokenValue: JsonToken;
        JsonText: Text[2000];
        JsonItem: JsonObject;
        i: Integer;
        Customer_Rec: Record Customer;
        GeneJournaLine_Rec: Record "Gen. Journal Line";
        Amt: Decimal;
        AppliedEntry: JsonObject;
        JsonResponse: JsonArray;
        JsonArra2: JsonArray;
        JsonTokeValue: JsonToken;
        JsonObject2: JsonObject;
        JsontokenValu2: JsonToken;
        Jsonstring2: Text;
        JsonTokenType2: JsonToken;
        J: Integer;
        AccountNo: Code[20];
        Amtounttex: Text;
        EntryNoText: Text;
        EntryNo: Integer;
        GJLine_Rec: Record "Gen. Journal Line";
        CLERec: Record "Cust. Ledger Entry";
        GJLine: Record "Gen. Journal Line";
        TempGJLine: Record "Gen. Journal Line" temporary;
        GJApplyCU: Codeunit "Gen. Jnl.-Apply";
        CustEntryEdit: CODEUNIT "Cust. Entry-Edit";
        Lineno: Integer;
        SalonRepubliSetup: Record "Salon Republic Setup";
        GJLineRec: Record "Gen. Journal Line";
        CLE: Record "Cust. Ledger Entry";

        ApplyCustEntries: Page "Apply Customer Entries";
        EntryAmt: Decimal;
        NoSeriesMgt: Codeunit "No. Series";
        GenJnlBatch: Record "Gen. Journal Batch";
        NextDocNo: Code[20];
        PrevDocNo: Code[20];
        Totaamout: Decimal;
        DiffAmt: Decimal;
        Headeramount: Decimal;
        _NoSeries: Codeunit "No. Series";
        Postingndate: Date;
        PostingDatetext: Text;
        Charge_Payment_Type: Text;
        External_Document_No: Code[50];
        License: Text;
        Licenseguid: Guid;
        SourceCOdeSetup_rec: Record "Source Code Setup";


        ApplicationPostedMsg: Label 'The application was successfully posted.';
    begin
        //ReturnJsonObject := Json;
        Headeramount := 0;
        JsonText := '{"accountNo": "C03630","amount": "-500","postingDate": "2024-04-01","chargePaymentType": "Bank","externalDocumentNo":"SO-10","license": "64098b9d-a5db-ee11-904d-002248081975",appliesEntries:[{amount: 5,entryNo: 5494 },{amount: 50,entryNo: 5496}]}'; // Parse the JSON string into a JsonArray
        //JsonText := Json;
        if not JsonObject.ReadFrom(JsonText) then
            Error('invalid Json');
        //foreach JsonTokenValue in JsonArray do begin
        //JsonObject := JsonTokenValue.AsObject();
        JsonObject.Get('accountNo', JsonTokenType);
        AccountNo := DelChr(Format(JsonTokenType), '<>', '"');
        Customer_Rec.reset;
        if not Customer_Rec.get(AccountNo) then
            Error('Customer does not exist.');
        JsonObject.Get('amount', JsonTokenType);
        Amtounttex := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(Amt, Amtounttex);
        Headeramount := Abs(Amt);
        JsonObject.Get('postingDate', JsonTokenType);
        PostingDatetext := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(Postingndate, PostingDatetext);

        JsonObject.Get('chargePaymentType', JsonTokenType);
        Charge_Payment_Type := DelChr(Format(JsonTokenType), '<>', '"');

        JsonObject.Get('externalDocumentNo', JsonTokenType);
        External_Document_No := DelChr(Format(JsonTokenType), '<>', '"');

        JsonObject.Get('license', JsonTokenType);
        License := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(Licenseguid, License);
        if AccountNo = '' then
            Error('Account No Should not be blank');
        if Amt = 0 then
            Error('Amount Should not be blank');
        SalonRepubliSetup.Get();
        SourceCOdeSetup_rec.Get();

        SalonRepubliSetup.TestField("New Payment Template");
        SalonRepubliSetup.TestField("New Payment Batch");
        SourceCOdeSetup_rec.TestField("Cash Receipt Journal");
        GenJnlBatch.Get(SalonRepubliSetup."New Payment Template", SalonRepubliSetup."New Payment Batch");
        NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);


        JsonObject.Get('appliesEntries', JsonTokenType);
        JsonString := DelChr(Format(JsonTokenType), '<>', '"');
        if JsonArra2.ReadFrom(JsonString) then begin
            foreach JsontokenValu2 in JsonArra2 do begin
                JsonObject2 := JsontokenValu2.AsObject();
                JsonObject2.Get('entryNo', JsonTokenType2);
                EntryNoText := DelChr(Format(JsonTokenType2), '<>', '"');
                Evaluate(EntryNo, EntryNoText);
                JsonObject2.Get('amount', JsonTokenType2);
                Jsonstring2 := DelChr(Format(JsonTokenType2), '<>', '"');
                Evaluate(EntryAmt, Jsonstring2);
                //Apply entry

                Headeramount -= EntryAmt;
                CLE.Reset();
                CLE.SetRange("Customer No.", AccountNo);
                CLE.SetRange("Entry No.", EntryNo);
                cle.SetRange(Open, true);
                if CLE.FindFirst() then begin
                    if CLE."Document Type" <> CLE."Document Type"::Invoice then
                        Error('Please Pass Document Type Invoice');

                    GJLineRec.RESET();
                    GJLineRec.SETRANGE("Journal Template Name", SalonRepubliSetup."New Payment Template");
                    GJLineRec.SETRANGE("Journal Batch Name", SalonRepubliSetup."New Payment Batch");
                    IF GJLineRec.FINDLAST THEN
                        Lineno := GJLineRec."Line No." + 10000
                    ELSE
                        Lineno := 10000;

                    //PrevDocNo := NextDocNo;
                    GJLine.INIT();
                    GJLine.VALIDATE("Journal Template Name", SalonRepubliSetup."New Payment Template");
                    GJLine.VALIDATE("Journal Batch Name", SalonRepubliSetup."New Payment Batch");
                    GJLine.VALIDATE("Line No.", Lineno);
                    GJLine.Validate("Document Type", GJLine."Document Type"::Payment);
                    GJLine.Validate("Posting No. Series", GenJnlBatch."Posting No. Series");
                    GJLine.VALIDATE("Document No.", NextDocNo);
                    if Postingndate <> 0D then
                        GJLine.Validate("Posting Date", Postingndate)
                    else
                        GJLine.Validate("Posting Date", Today);
                    GJLine.VALIDATE("Account Type", GJLine."Account Type"::Customer);
                    GJLine.Validate("Account No.", AccountNo);
                    GJLine.Validate(Amount, -EntryAmt);
                    GJLine.Validate("Bal. Account Type", GenJnlBatch."Bal. Account Type");
                    GJLine.VALIDATE("Bal. Account No.", GenJnlBatch."Bal. Account No.");
                    GJLine.Validate("Applies-to Doc. Type", GJLine."Applies-to Doc. Type"::Invoice);
                    GJLine.Validate("Applies-to Doc. No.", CLE."Document No.");
                    if Charge_Payment_Type <> '' then
                        GJLine.Validate("Charge Payment Type", Charge_Payment_Type);
                    if Format(Licenseguid) <> '' then
                        GJLine.License := Licenseguid;
                    GJLine."External Document No." := External_Document_No;

                    GJLine.INSERT(true);


                end;
            end;
            if Headeramount > 0 then begin
                GJLineRec.RESET();
                GJLineRec.SETRANGE("Journal Template Name", SalonRepubliSetup."New Payment Template");
                GJLineRec.SETRANGE("Journal Batch Name", SalonRepubliSetup."New Payment Batch");
                IF GJLineRec.FINDLAST THEN
                    Lineno := GJLineRec."Line No." + 10000
                ELSE
                    Lineno := 10000;

                GJLine.INIT();
                GJLine.VALIDATE("Journal Template Name", SalonRepubliSetup."New Payment Template");
                GJLine.VALIDATE("Journal Batch Name", SalonRepubliSetup."New Payment Batch");
                GJLine.VALIDATE("Line No.", Lineno);
                GJLine.Validate("Document Type", GJLine."Document Type"::Payment);
                GJLine.Validate("Posting No. Series", GenJnlBatch."Posting No. Series");
                GJLine.VALIDATE("Document No.", NextDocNo);
                if Postingndate <> 0D then
                    GJLine.Validate("Posting Date", Postingndate)
                else
                    GJLine.Validate("Posting Date", Today);
                GJLine.VALIDATE("Account Type", GJLine."Account Type"::Customer);
                GJLine.Validate("Account No.", AccountNo);
                GJLine.Validate(Amount, -Headeramount);
                GJLine.Validate("Bal. Account Type", GenJnlBatch."Bal. Account Type");
                GJLine.VALIDATE("Bal. Account No.", GenJnlBatch."Bal. Account No.");
                if Charge_Payment_Type <> '' then begin
                    GJLine.Validate("Charge Payment Type", Charge_Payment_Type);
                    GJLine.Validate("Payment Method Code", Charge_Payment_Type);
                end;
                if Format(Licenseguid) <> '' then
                    GJLine.License := Licenseguid;

                GJLine."External Document No." := External_Document_No;

                GJLine.INSERT(true);
                TempGJLine.Init();
                TempGJLine.TransferFields(GJLine);
                TempGJLine.Insert();
            end;
            //post application
        end;
    end;


    local procedure GetAppliesToID() AppliesToID: Code[50]
    begin
        case CalcType of
            CalcType::"Gen. Jnl. Line":
                AppliesToID := GenJnlLine."Applies-to ID";
        // CalcType::"Sales Header":
        //     AppliesToID := SalesHeader."Applies-to ID";
        // CalcType::"Service Header":
        //     AppliesToID := ServHeader."Applies-to ID";
        end;
    end;
    // procedure CalcApplnAmount()
    // var
    //     IsHandled: Boolean;
    // begin
    //     IsHandled := false;

    //     if not IsHandled then begin
    //         AppliedAmount := 0;
    //         PmtDiscAmount := 0;
    //         DifferentCurrenciesInAppln := false;

    //         case CalcType of
    //             CalcType::Direct:
    //                 begin
    //                     FindAmountRounding();
    //                     CustEntryApplID := UserId;
    //                     if CustEntryApplID = '' then
    //                         CustEntryApplID := '***';

    //                     CustLedgEntry := TempApplyingCustLedgEntry;

    //                     AppliedCustLedgEntry.SetCurrentKey("Customer No.", Open, Positive);
    //                     AppliedCustLedgEntry.SetRange("Customer No.", Rec."Customer No.");
    //                     AppliedCustLedgEntry.SetRange(Open, true);
    //                     if AppliesToID = '' then
    //                         AppliedCustLedgEntry.SetRange("Applies-to ID", CustEntryApplID)
    //                     else
    //                         AppliedCustLedgEntry.SetRange("Applies-to ID", AppliesToID);

    //                     if TempApplyingCustLedgEntry."Entry No." <> 0 then begin
    //                         CustLedgEntry.CalcFields("Remaining Amount");
    //                         AppliedCustLedgEntry.SetFilter("Entry No.", '<>%1', TempApplyingCustLedgEntry."Entry No.");
    //                     end;

    //                     HandleChosenEntries(
    //                         CalcType::Direct, CustLedgEntry."Remaining Amount", CustLedgEntry."Currency Code", CustLedgEntry."Posting Date");
    //                 end;
    //             CalcType::"Gen. Jnl. Line":
    //                 begin
    //                     FindAmountRounding();
    //                     if GenJnlLine."Bal. Account Type" = GenJnlLine."Bal. Account Type"::Customer then
    //                         CODEUNIT.Run(CODEUNIT::"Exchange Acc. G/L Journal Line", GenJnlLine);

    //                     case ApplnType of
    //                         ApplnType::"Applies-to Doc. No.":
    //                             begin
    //                                 AppliedCustLedgEntry := Rec;
    //                                 with AppliedCustLedgEntry do begin
    //                                     CalcFields("Remaining Amount");
    //                                     if "Currency Code" <> ApplnCurrencyCode then
    //                                         UpdateAmountsForApplication(ApplnDate, ApplnCurrencyCode, false, false);

    //                                     OnCalcApplnAmountOnCalcTypeGenJnlLineOnApplnTypeToDocNoOnBeforeSetAppliedAmount(Rec, ApplnDate, ApplnCurrencyCode);
    //                                     if "Amount to Apply" <> 0 then
    //                                         AppliedAmount := Round("Amount to Apply", AmountRoundingPrecision)
    //                                     else
    //                                         AppliedAmount := Round("Remaining Amount", AmountRoundingPrecision);
    //                                     OnCalcApplnAmountOnCalcTypeGenJnlLineOnApplnTypeToDocNoOnAfterSetAppliedAmount(Rec, ApplnDate, ApplnCurrencyCode, AppliedAmount);

    //                                     if PaymentToleranceMgt.CheckCalcPmtDiscGenJnlCust(
    //                                         GenJnlLine, AppliedCustLedgEntry, 0, false) and
    //                                        ((Abs(GenJnlLine.Amount) + ApplnRoundingPrecision >=
    //                                         Abs(AppliedAmount - GetRemainingPmtDiscPossible(GenJnlLine."Posting Date"))) or
    //                                         (GenJnlLine.Amount = 0))
    //                                     then
    //                                         PmtDiscAmount := GetRemainingPmtDiscPossible(GenJnlLine."Posting Date");

    //                                     if not DifferentCurrenciesInAppln then
    //                                         DifferentCurrenciesInAppln := ApplnCurrencyCode <> "Currency Code";
    //                                 end;
    //                                 CheckRounding();
    //                             end;
    //                         ApplnType::"Applies-to ID":
    //                             begin
    //                                 GenJnlLine2 := GenJnlLine;
    //                                 AppliedCustLedgEntry.SetCurrentKey("Customer No.", Open, Positive);
    //                                 AppliedCustLedgEntry.SetRange("Customer No.", GenJnlLine."Account No.");
    //                                 AppliedCustLedgEntry.SetRange(Open, true);
    //                                 AppliedCustLedgEntry.SetRange("Applies-to ID", GenJnlLine."Applies-to ID");

    //                                 HandleChosenEntries(
    //                                     CalcType::"Gen. Jnl. Line", GenJnlLine2.Amount, GenJnlLine2."Currency Code", GenJnlLine2."Posting Date");
    //                             end;
    //                     end;
    //                 end;

    //         end;
    //     end;

    // end;
    procedure UpdateCLE()
    var
        CLE: Record "Cust. Ledger Entry";
    begin
        CLE.Reset();
        cle.get(10388);
        CLE.Validate("Modified On", CurrentDateTime);
        cle.SkipEventTrigger := true;
        Cle.Modify(true);
    end;

    procedure ModifyAgreement()
    var
        Agreement: Record Agreements;
    begin
        Agreement.Reset();
        Agreement.Get('e68e36d5-ebda-ee11-904d-002248081665');
        Agreement.Validate("Security Deposit Amount", 1);
        Agreement.Modify(true);

    end;

    procedure CreateReccCharges()
    var
        myInt: Integer;
        PaymentSR: Record "Payments SR BC";
        AgreementSchedule: Record "Agreement Schedule";
        ReccChargeMgmt: Codeunit "Recurring Charges Mgt.";
        Variant: Variant;
        Variant2: Variant;
    begin
        //Create Charges from Agg Schedule.
        AgreementSchedule.Reset();
        AgreementSchedule.SetRange("Recurring Entry No.", 0);
        if AgreementSchedule.FindSet() then begin
            repeat
                Variant := AgreementSchedule;
                ReccChargeMgmt.InsertRecurringLicenseFeeCharges(Variant);
            until AgreementSchedule.Next() = 0;
        end;
    end;


    procedure MoveOutandTerminate()
    var
        myInt: Integer;
        JsonString: Text;
        JsonArray: JsonArray;
        JsonObject: JsonObject;
        ReturnJsonObject: JsonObject;
        JsonTokenType: JsonToken;
        JsonTokenValue: JsonToken;
        JsonText: Text[2000];
        JsonItem: JsonObject;
        TempBufferRec: Record "Temp Buffer" temporary;
        EntrNoTemp: Integer;
        LineNo: Integer;
        CLERec: Record "Cust. Ledger Entry";
        TotalRemainingamountCLE: Decimal;
        GJLine: Record "Gen. Journal Line";
        GJLineno: Integer;
        SalonRepubliSetup: Record "Salon Republic Setup";
        GJLineRec: Record "Gen. Journal Line";
        NoSeriesMgt: Codeunit "No. Series";
        GenJnlBatch: Record "Gen. Journal Batch";
        NextDocNo: Code[20];
        CustomerRec: Record Customer;
        TempGJLine: Record "Gen. Journal Line" temporary;
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        TotalAmountsub: Decimal;
        AutoChargeTypeRec: Record "Auto Charge";
        IsLessRemainingamountCheck: Boolean;
        IsZeroRemainingamountCheck: Boolean;
        IsNotBlank: Boolean;
        AgreementId: Guid;
        AgreementTxt: Text;
        terminationDateTxt: Text;
        terminationDate: Text;
        AccountNo: Code[50];
        Customer_Rec: Record Customer;
        totalSecurityDepositAmttxt: Text;
        totalSecurityDepositAmt: Decimal;
        constructDepositAmounttxt: text;
        constructDepositAmount: Decimal;
        paintDepositAmounttxt: Text;
        paintDepositAmount: Decimal;
        stylChairDepositAmounttext: Text;
        stylChairDepositAmount: Decimal;
        petDepositAmount: Decimal;
        petDepositAmounttxt: Text;
        securityDepositAmounttxt: Text;
        securityDepositAmount: Decimal;
        DifferenceAmount: Decimal;
        GenJnlBatchPostErrorHandling: Codeunit "Gen Batch Post Error Handling";//SRBC-388
        IsHandled: Boolean;//SRBC-388
    begin

        JsonText := '{"agreementId": "2eacc0f8-4517-ef11-9f89-000d3a4df725","accountNo": "C00407","terminationDate": "2024-05-23","totalSecurityDeposit": "800","constructDepositAmount":"","paintDepositAmount": "300","stylChairDepositAmount":"0","petDepositAmount":"0","securityDepositAmount":"500"}';
        if not JsonObject.ReadFrom(JsonText) then;

        //foreach JsonTokenValue in JsonArray do begin
        //JsonObject := JsonTokenValue.AsObject();
        JsonObject.Get('agreementId', JsonTokenType);
        AgreementTxt := DelChr(Format(JsonTokenType), '<>', '"');
        if AgreementTxt <> '' then
            Evaluate(AgreementId, AgreementTxt);
        if AgreementTxt = '' then;

        JsonObject.Get('accountNo', JsonTokenType);
        AccountNo := DelChr(Format(JsonTokenType), '<>', '"');
        Customer_Rec.reset;
        if not Customer_Rec.get(AccountNo) then;


        JsonObject.Get('terminationDate', JsonTokenType);
        terminationDateTxt := DelChr(Format(JsonTokenType), '<>', '"');
        if terminationDateTxt <> '' then
            Evaluate(terminationDate, terminationDateTxt);

        JsonObject.Get('totalSecurityDeposit', JsonTokenType);
        totalSecurityDepositAmttxt := DelChr(Format(JsonTokenType), '<>', '"');
        if totalSecurityDepositAmttxt <> '' then
            Evaluate(totalSecurityDepositAmt, totalSecurityDepositAmttxt);
        if totalSecurityDepositAmttxt = '' then;


        JsonObject.Get('constructDepositAmount', JsonTokenType);
        constructDepositAmounttxt := DelChr(Format(JsonTokenType), '<>', '"');
        if constructDepositAmounttxt <> '' then
            Evaluate(constructDepositAmount, constructDepositAmounttxt);
        if constructDepositAmounttxt = '' then;


        JsonObject.Get('paintDepositAmount', JsonTokenType);
        paintDepositAmounttxt := DelChr(Format(JsonTokenType), '<>', '"');
        if paintDepositAmounttxt <> '' then
            Evaluate(paintDepositAmount, paintDepositAmounttxt);
        if constructDepositAmounttxt = '' then;


        JsonObject.Get('stylChairDepositAmount', JsonTokenType);
        stylChairDepositAmounttext := DelChr(Format(JsonTokenType), '<>', '"');
        if stylChairDepositAmounttext <> '' then
            Evaluate(stylChairDepositAmount, stylChairDepositAmounttext);
        if constructDepositAmounttxt = '' then;


        JsonObject.Get('petDepositAmount', JsonTokenType);
        petDepositAmounttxt := DelChr(Format(JsonTokenType), '<>', '"');

        if petDepositAmounttxt <> '' then
            Evaluate(petDepositAmount, petDepositAmounttxt);
        if petDepositAmounttxt = '' then;


        JsonObject.Get('securityDepositAmount', JsonTokenType);
        securityDepositAmounttxt := DelChr(Format(JsonTokenType), '<>', '"');
        if securityDepositAmounttxt <> '' then
            Evaluate(securityDepositAmount, securityDepositAmounttxt);
        if securityDepositAmounttxt = '' then;



        IF TempBufferRec.FINDLAST THEN
            LineNo := TempBufferRec."Line No." + 1
        ELSE
            LineNo := 1;

        // if totalSecurityDepositAmt <> 0 then begin
        //     TempBufferRec.Reset();
        //     TempBufferRec.Init();
        //     TempBufferRec."Document No." := AccountNo;
        //     TempBufferRec."Line No." := LineNo;
        //     TempBufferRec.Amount := totalSecurityDepositAmt;
        //     TempBufferRec."Account Name" := 'LICENSE FEE SECURITY';
        //     TempBufferRec.Insert();
        //     IsNotBlank := true;
        //     LineNo += 1;
        // end;

        if constructDepositAmount <> 0 then begin
            TempBufferRec.Reset();
            TempBufferRec.Init();
            TempBufferRec."Document No." := AccountNo;
            TempBufferRec."Line No." := LineNo;
            TempBufferRec.Amount := constructDepositAmount;
            TempBufferRec."Account Name" := 'STUDIO MODIFICATION DEPOSIT';
            TempBufferRec.Insert();
            IsNotBlank := true;
            LineNo += 1;

        end;

        if paintDepositAmount <> 0 then begin
            TempBufferRec.Reset();
            TempBufferRec.Init();
            TempBufferRec."Document No." := AccountNo;
            TempBufferRec."Line No." := LineNo;
            TempBufferRec.Amount := paintDepositAmount;
            TempBufferRec."Account Name" := 'PAINT DEPOSIT';
            TempBufferRec.Insert();
            IsNotBlank := true;
            LineNo += 1;
        end;

        if stylChairDepositAmount <> 0 then begin
            TempBufferRec.Reset();
            TempBufferRec.Init();
            TempBufferRec."Document No." := AccountNo;
            TempBufferRec."Line No." := LineNo;
            TempBufferRec.Amount := stylChairDepositAmount;
            TempBufferRec."Account Name" := 'CHAIR DEPOSIT';
            TempBufferRec.Insert();
            IsNotBlank := true;
            LineNo += 1;
        end;
        if petDepositAmount <> 0 then begin
            TempBufferRec.Reset();
            TempBufferRec.Init();
            TempBufferRec."Document No." := AccountNo;
            TempBufferRec."Line No." := LineNo;
            TempBufferRec.Amount := petDepositAmount;
            TempBufferRec."Account Name" := 'PET DEPOSIT';
            TempBufferRec.Insert();
            IsNotBlank := true;
            LineNo += 1;
        end;
        if securityDepositAmount <> 0 then begin
            TempBufferRec.Reset();
            TempBufferRec.Init();
            TempBufferRec."Document No." := AccountNo;
            TempBufferRec."Line No." := LineNo;
            TempBufferRec.Amount := securityDepositAmount;
            TempBufferRec."Account Name" := 'LICENSE FEE SECURITY';
            TempBufferRec.Insert();
            IsNotBlank := true;
            LineNo += 1;
        end;

        CLERec.Reset();
        CLERec.SetRange("Customer No.", AccountNo);
        CLERec.SetRange(Open, true);
        if CLERec.FindSet() then begin
            repeat
                CLERec.CalcFields("Remaining Amount");
                TotalRemainingamountCLE += CLERec."Remaining Amount";
            until CLERec.Next() = 0;

            if TotalRemainingamountCLE < 0 then
                TotalRemainingamountCLE := 0;
        end;
        SalonRepubliSetup.Get();
        SalonRepubliSetup.TestField("Transfer Agreement Template");
        SalonRepubliSetup.TestField("Transfer Agreement Batch");
        CustomerRec.get(AccountNo);
        TempBufferRec.SetCurrentKey(Amount);
        if TempBufferRec.FindSet() then begin
            repeat
                IsLessRemainingamountCheck := false;
                IsZeroRemainingamountCheck := false;
                AutoChargeTypeRec.Reset();
                AutoChargeTypeRec.SetRange(Code, TempBufferRec."Account Name");
                if AutoChargeTypeRec.FindFirst() then;

                if TempBufferRec.Amount <= TotalRemainingamountCLE then begin

                    GJLineRec.RESET();
                    GJLineRec.SETRANGE("Journal Template Name", SalonRepubliSetup."Transfer Agreement Template");
                    GJLineRec.SETRANGE("Journal Batch Name", SalonRepubliSetup."Transfer Agreement Batch");
                    IF GJLineRec.FINDLAST THEN
                        Lineno := GJLineRec."Line No." + 10000
                    ELSE
                        Lineno := 10000;
                    GenJnlBatch.Get(SalonRepubliSetup."Transfer Agreement Template", SalonRepubliSetup."Transfer Agreement Batch");
                    NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);
                    GJLine.INIT();
                    GJLine.VALIDATE("Journal Template Name", SalonRepubliSetup."Transfer Agreement Template");
                    GJLine.VALIDATE("Journal Batch Name", SalonRepubliSetup."Transfer Agreement Batch");
                    GJLine.VALIDATE("Line No.", Lineno);
                    GJLine.VALIDATE("Document No.", NextDocNo);
                    GJLine.VALIDATE("Document Type", GJLine."Document Type"::"Credit Memo");
                    GJLine.VALIDATE("Account Type", GJLine."Account Type"::Customer);
                    GJLine.Validate("Account No.", AccountNo);
                    GJLine.Validate("Bal. Account Type", GJLine."Bal. Account Type"::"G/L Account");
                    GJLine.Validate("Bal. Account No.", AutoChargeTypeRec."GL Account No.");
                    GJLine.Validate("Charge Payment Type", TempBufferRec."Account Name");
                    GJLine.Validate("Shortcut Dimension 1 Code", CustomerRec."Global Dimension 1 Code");
                    GJLine.Validate("Shortcut Dimension 2 Code", CustomerRec."Global Dimension 2 Code");
                    GJLine.Validate(Description, 'Move Out and Terminate');
                    GJLine.Validate(Amount, -TempBufferRec.Amount);
                    GJLine.Validate("Posting Date", Today);
                    GJLine.INSERT(true);

                    if TotalRemainingamountCLE <> 0 then
                        TotalRemainingamountCLE -= ABS(TempBufferRec.Amount);

                    IsLessRemainingamountCheck := true;
                    IsZeroRemainingamountCheck := true;
                    TempGJLine.Init();
                    TempGJLine.TransferFields(GJLine);
                    TempGJLine.Insert();
                end;

                //When CLE have Balance in +ve 
                if TotalRemainingamountCLE <> 0 then begin
                    if (TempBufferRec.Amount > TotalRemainingamountCLE) and (IsLessRemainingamountCheck = false) then begin
                        //remaining
                        GJLineRec.RESET();
                        GJLineRec.SETRANGE("Journal Template Name", SalonRepubliSetup."Transfer Agreement Template");
                        GJLineRec.SETRANGE("Journal Batch Name", SalonRepubliSetup."Transfer Agreement Batch");
                        IF GJLineRec.FINDLAST THEN
                            Lineno := GJLineRec."Line No." + 10000
                        ELSE
                            Lineno := 10000;
                        GenJnlBatch.Get(SalonRepubliSetup."Transfer Agreement Template", SalonRepubliSetup."Transfer Agreement Batch");
                        NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);
                        GJLine.INIT();
                        GJLine.VALIDATE("Journal Template Name", SalonRepubliSetup."Transfer Agreement Template");
                        GJLine.VALIDATE("Journal Batch Name", SalonRepubliSetup."Transfer Agreement Batch");
                        GJLine.VALIDATE("Line No.", Lineno);
                        GJLine.VALIDATE("Document No.", NextDocNo);
                        GJLine.VALIDATE("Document Type", GJLine."Document Type"::"Credit Memo");
                        GJLine.VALIDATE("Account Type", GJLine."Account Type"::Customer);
                        GJLine.Validate("Account No.", AccountNo);
                        GJLine.Validate("Bal. Account Type", GJLine."Bal. Account Type"::"G/L Account");
                        GJLine.Validate("Bal. Account No.", AutoChargeTypeRec."GL Account No.");
                        GJLine.Validate("Charge Payment Type", TempBufferRec."Account Name");
                        GJLine.Validate("Shortcut Dimension 1 Code", CustomerRec."Global Dimension 1 Code");
                        GJLine.Validate("Shortcut Dimension 2 Code", CustomerRec."Global Dimension 2 Code");
                        //  GJLine.Validate("Payment Method Code", 'BALTRAN');
                        GJLine.Validate(Description, 'Move Out and Terminate');

                        GJLine.Validate(Amount, -TotalRemainingamountCLE);
                        GJLine.Validate("Posting Date", Today);
                        GJLine.INSERT(true);
                        TempGJLine.Init();
                        TempGJLine.TransferFields(GJLine);
                        TempGJLine.Insert();

                        GJLineRec.RESET();
                        GJLineRec.SETRANGE("Journal Template Name", SalonRepubliSetup."Transfer Agreement Template");
                        GJLineRec.SETRANGE("Journal Batch Name", SalonRepubliSetup."Transfer Agreement Batch");
                        IF GJLineRec.FINDLAST THEN
                            Lineno := GJLineRec."Line No." + 10000
                        ELSE
                            Lineno := 10000;
                        GenJnlBatch.Get(SalonRepubliSetup."Transfer Agreement Template", SalonRepubliSetup."Transfer Agreement Batch");
                        NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);
                        GJLine.INIT();
                        GJLine.VALIDATE("Journal Template Name", SalonRepubliSetup."Transfer Agreement Template");
                        GJLine.VALIDATE("Journal Batch Name", SalonRepubliSetup."Transfer Agreement Batch");
                        GJLine.VALIDATE("Line No.", Lineno);
                        GJLine.VALIDATE("Document No.", NextDocNo);
                        GJLine.VALIDATE("Document Type", GJLine."Document Type"::"Credit Memo");
                        GJLine.VALIDATE("Account Type", GJLine."Account Type"::Customer);
                        GJLine.Validate("Account No.", AccountNo);
                        GJLine.Validate("Bal. Account Type", GJLine."Bal. Account Type"::"G/L Account");
                        GJLine.Validate("Bal. Account No.", AutoChargeTypeRec."GL Account No.");
                        GJLine.Validate("Charge Payment Type", TempBufferRec."Account Name");
                        GJLine.Validate("Shortcut Dimension 1 Code", CustomerRec."Global Dimension 1 Code");
                        GJLine.Validate("Shortcut Dimension 2 Code", CustomerRec."Global Dimension 2 Code");
                        GJLine.Validate(Description, 'Move Out and Terminate');
                        GJLine.Validate(Amount, -(TempBufferRec.Amount - TotalRemainingamountCLE));
                        GJLine.Validate("Posting Date", Today);
                        GJLine.INSERT(true);
                        TempGJLine.Init();
                        TempGJLine.TransferFields(GJLine);
                        TempGJLine.Insert();
                        IsZeroRemainingamountCheck := true;
                        DifferenceAmount := 0;
                        DifferenceAmount := TempBufferRec.Amount - TotalRemainingamountCLE;
                        if DifferenceAmount <= 0 then
                            TotalRemainingamountCLE := 0;
                    end;
                end;

                // when CLE balance is -ve or 0
                if ((TotalRemainingamountCLE = 0) and (IsZeroRemainingamountCheck = false)) then begin
                    GJLineRec.RESET();
                    GJLineRec.SETRANGE("Journal Template Name", SalonRepubliSetup."Transfer Agreement Template");
                    GJLineRec.SETRANGE("Journal Batch Name", SalonRepubliSetup."Transfer Agreement Batch");
                    IF GJLineRec.FINDLAST THEN
                        Lineno := GJLineRec."Line No." + 10000
                    ELSE
                        Lineno := 10000;
                    GenJnlBatch.Get(SalonRepubliSetup."Transfer Agreement Template", SalonRepubliSetup."Transfer Agreement Batch");
                    NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);
                    GJLine.INIT();
                    GJLine.VALIDATE("Journal Template Name", SalonRepubliSetup."Transfer Agreement Template");
                    GJLine.VALIDATE("Journal Batch Name", SalonRepubliSetup."Transfer Agreement Batch");
                    GJLine.VALIDATE("Line No.", Lineno);
                    GJLine.VALIDATE("Document No.", NextDocNo);
                    GJLine.VALIDATE("Document Type", GJLine."Document Type"::"Credit Memo");
                    GJLine.VALIDATE("Account Type", GJLine."Account Type"::Customer);
                    GJLine.Validate("Account No.", AccountNo);
                    GJLine.Validate("Bal. Account Type", GJLine."Bal. Account Type"::"G/L Account");
                    GJLine.Validate("Bal. Account No.", AutoChargeTypeRec."GL Account No.");
                    GJLine.Validate("Charge Payment Type", TempBufferRec."Account Name");
                    GJLine.Validate("Shortcut Dimension 1 Code", CustomerRec."Global Dimension 1 Code");
                    GJLine.Validate("Shortcut Dimension 2 Code", CustomerRec."Global Dimension 2 Code");
                    GJLine.Validate(Description, 'Move Out and Terminate');
                    GJLine.Validate(Amount, -TempBufferRec.Amount);
                    GJLine.Validate("Posting Date", Today);
                    GJLine.INSERT(true);
                    TempGJLine.Init();
                    TempGJLine.TransferFields(GJLine);
                    TempGJLine.Insert();
                end;
            until TempBufferRec.Next() = 0;



            if SalonRepubliSetup."Auto Post Transfer Agreement" then begin
                if TempGJLine.FindSet() then begin
                    Commit();
                    //SRBC-388 Start
                    Clear(GenJnlBatch);
                    if GenJnlBatch.Get(GJLine."Journal Template Name", GJLine."Journal Batch Id") then begin
                        if GenJnlBatch."Skip Error lines" then
                            GenJnlBatchPostErrorHandling.PostGenJnlBatch(GJLine, IsHandled, GenJnlPostBatch)
                        else
                            if not GenJnlPostBatch.RUN(GJLine) then
                                IF GuiAllowed then
                                    Message(GetLastErrorText());
                    end;
                    //SRBC-388 End
                end;
            end;
        end;
    end;

    procedure CDSALCount()
    var
        CDSaccountledger: Record "CDS sr_accountledger";
        ALDataverse: Page "Account Ledger - Dataverse";
    begin
        //if not GuiAllowed then
        Clear(ALDataverse);
        ALDataverse.Activate();
        //ALDataverse.Run();
        CDSaccountledger.Reset();
        CDSaccountledger.SetRange(sr_bccustomerledgerentryno, 13585);
        if CDSaccountledger.FindFirst() then begin
            CDSaccountledger.Delete();
        end;
    end;

    local procedure RecurrsionA()
    var
        myInt: Integer;
    begin

    end;

    local procedure RecurrsionB()
    var
        myInt: Integer;
    begin

    end;

    local procedure InsertTempCustLedgerEntry(CLE: Record "Cust. Ledger Entry");
    begin
        IF not TempCLE.Get(CLE."Entry No.") then begin
            TempCLE."Entry No." := RefundCLEntry."Entry No.";
            TempCLE."Posting Date" := RefundCLEntry."Posting Date";
            TempCLE."Customer No." := TempCLE."Customer No.";
            TempCLE.Insert();
            //message(Format(TempCLE."Entry No."));
        end else
            exit;
    end;

    procedure FindLastAppliedEntry(EntryNo: Integer) ReturnValue: Integer //16300
    var
        DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        AppliedCLEEntryNo: Integer;
        ApplyUnapplyParameters: Record "Apply Unapply Parameters";

        CustEntryApplyPostedEntries: Codeunit "CustEntry-Apply Posted Entries";
    begin
        AppliedCLEEntryNo := CustEntryApplyPostedEntries.FindLastApplEntry(EntryNo);
        Message(Format(AppliedCLEEntryNo));
        // if AppliedCLEEntryNo <> 0 then
        //     EntryNo := AppliedCLEEntryNo;
        // DtldCustLedgEntry1.SetCurrentKey("Cust. Ledger Entry No.");
        // DtldCustLedgEntry1.SetRange("Cust. Ledger Entry No.", EntryNo);
        // DtldCustLedgEntry1.SetRange(Unapplied, false);
        // if DtldCustLedgEntry1.Find('-') then begin
        //     repeat
        //         if DtldCustLedgEntry1."Cust. Ledger Entry No." =
        //            DtldCustLedgEntry1."Applied Cust. Ledger Entry No."
        //         then begin
        //             DtldCustLedgEntry2.Init();
        //             DtldCustLedgEntry2.SetCurrentKey("Applied Cust. Ledger Entry No.", "Entry Type");
        //             DtldCustLedgEntry2.SetRange(
        //               "Applied Cust. Ledger Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
        //             DtldCustLedgEntry2.SetRange("Entry Type", DtldCustLedgEntry2."Entry Type"::Application);
        //             DtldCustLedgEntry2.SetRange(Unapplied, false);
        //             if DtldCustLedgEntry2.FindSet() then
        //                 repeat
        //                     if DtldCustLedgEntry2."Cust. Ledger Entry No." <>
        //                        DtldCustLedgEntry2."Applied Cust. Ledger Entry No."
        //                     then begin
        //                         RefundCLEntry.SetCurrentKey("Entry No.");
        //                         RefundCLEntry.SetRange("Entry No.", DtldCustLedgEntry2."Cust. Ledger Entry No.");
        //                         if RefundCLEntry.FindFirst() then begin
        //                             RefundCLEntry.Mark(true);
        //                             AppliedCLEEntryNo := RefundCLEntry."Entry No.";
        //                             InsertTempCustLedgerEntry(RefundCLEntry);
        //                         end;
        //                     end;
        //                 until DtldCustLedgEntry2.Next() = 0;
        //         end else begin
        //             RefundCLEntry.Reset();
        //             RefundCLEntry.SetCurrentKey("Entry No.");
        //             RefundCLEntry.SetRange("Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
        //             if RefundCLEntry.FindFirst() then begin
        //                 RefundCLEntry.Mark(true);
        //                 AppliedCLEEntryNo := RefundCLEntry."Entry No.";
        //                 InsertTempCustLedgerEntry(RefundCLEntry);
        //             end;

        //         end;
        //     until DtldCustLedgEntry1.Next() = 0;

        //     //if AppliedCLEEntryNo > LastAppliedCLEEntryNo then
        //     //LastAppliedCLEEntryNo := AppliedCLEEntryNo;
        //     //else
        //     //    exit;
        //     // if LastAppliedCLEEntryNo = 0 then
        //     //     LastAppliedCLEEntryNo := AppliedCLEEntryNo;
        //     if AppliedCLEEntryNo <> 0 then begin
        //         Message(Format(AppliedCLEEntryNo));
        //         RefundCLEntry.SetRange("Entry No.");
        //         RefundCLEntry.MarkedOnly(true);
        //         if RefundCLEntry.FindSet() then begin
        //             repeat
        //                 //CustEntryApplyPostedEntries.GetAppliedCustLedgerEntries(TempApplyingCustLedgEntry, AppliedCLEEntryNo);
        //                 FindLastAppliedEntry(AppliedCLEEntryNo);
        //             until RefundCLEntry.Next() = 0;
        //         end;
        //     end;
        // end else begin
        //     AppliedCLEEntryNo := 0;
        // end;
        // if TempCLE.IsEmpty then
        //     exit;

        // TempCLE.SetCurrentKey("Entry No.");
        // TempCLE.SetAscending("Entry No.", false);
        // if TempCLE.FindSet() then begin
        //     repeat
        //         ApplicationEntryNo := CustEntryApplyPostedEntries.FindLastApplEntry(TempCLE."Entry No.");
        //         if ApplicationEntryNo <> 0 then begin
        //             CustEntryApplyPostedEntries.CheckCustLedgEntryToUnapply(TempCLE."Entry No.", DetailedCustLedgEntry);
        //             ApplyUnapplyParameters.Init();
        //             ApplyUnapplyParameters."Document No." := DetailedCustLedgEntry."Document No.";
        //             ApplyUnapplyParameters."Posting Date" := DetailedCustLedgEntry."Posting Date";
        //             CustEntryApplyPostedEntries.PostUnApplyCustomer(DetailedCustLedgEntry, ApplyUnapplyParameters);
        //             //CustEntryApplyPostedEntries.UnApplyCustLedgEntry(TempCLE."Entry No.");
        //         end;
        //     until TempCLE.Next() = 0;
        // end;

    end;

    //Refund
    procedure RefundUnapplyCLETrans(EntryNo: Integer) ReturnValue: Text
    //Refund Process

    var
        CLE: Record "Cust. Ledger Entry";
        ModOriginalCLE: Record "Cust. Ledger Entry";
        ModReverseCLE: Record "Cust. Ledger Entry";
        ReversalEntry: Record "Reversal Entry";
        ReversePaymentRecJournal: Codeunit "Reverse Payment Rec. Journal";
        CalcRunningCustBalance: Codeunit "Calc. Running Cust. Balance";
        CustEntryApplyPostedEntries: Codeunit "CustEntry-Apply Posted Entries";
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
        LoopDtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        ApplyUnapplyParameters: Record "Apply Unapply Parameters";
        ApplicationEntryNo: Integer;
        TempDetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry" temporary;


    begin
        // if EntryNo = 0 then
        //     exit('Entry No Input Parameter is Blank');
        CLE.get(EntryNo);
        TempDetailedCustLedgEntry.Reset();
        TempDetailedCustLedgEntry.DeleteAll();

        LoopDtldCustLedgEntry.Reset();
        LoopDtldCustLedgEntry.SetRange("Customer No.", CLE."Customer No.");
        LoopDtldCustLedgEntry.SetRange(Unapplied, false);
        LoopDtldCustLedgEntry.SetRange("Entry Type", LoopDtldCustLedgEntry."Entry Type"::Application);
        if LoopDtldCustLedgEntry.FindSet() then begin
            repeat
                TempDetailedCustLedgEntry.Reset();
                TempDetailedCustLedgEntry."Entry No." := TempDetailedCustLedgEntry."Entry No." + 1;
                TempDetailedCustLedgEntry."Posting Date" := LoopDtldCustLedgEntry."Posting Date";
                TempDetailedCustLedgEntry."Customer No." := LoopDtldCustLedgEntry."Customer No.";
                TempDetailedCustLedgEntry."Cust. Ledger Entry No." := LoopDtldCustLedgEntry."Cust. Ledger Entry No.";
                TempDetailedCustLedgEntry."Applied Cust. Ledger Entry No." := LoopDtldCustLedgEntry."Applied Cust. Ledger Entry No.";
                TempDetailedCustLedgEntry.Insert();
            until LoopDtldCustLedgEntry.Next() = 0;
        end;
        TempDetailedCustLedgEntry.SetCurrentKey("Entry No.");
        TempDetailedCustLedgEntry.SetAscending("Entry No.", false);
        if TempDetailedCustLedgEntry.FindSet() then begin
            repeat
                if TempDetailedCustLedgEntry."Cust. Ledger Entry No." <> TempDetailedCustLedgEntry."Applied Cust. Ledger Entry No." then begin
                    CustEntryApplyPostedEntries.CheckCustLedgEntryToUnapply(TempDetailedCustLedgEntry."Cust. Ledger Entry No.", DetailedCustLedgEntry);
                    ApplyUnapplyParameters.Init();
                    ApplyUnapplyParameters."Document No." := DetailedCustLedgEntry."Document No.";
                    ApplyUnapplyParameters."Posting Date" := DetailedCustLedgEntry."Posting Date";
                    //CustEntryApplyPostedEntries.PostUnApplyCustomer(DetailedCustLedgEntry, ApplyUnapplyParameters);
                end;
            until TempDetailedCustLedgEntry.Next() = 0;

        end;

        //Find Multiple Application entry associated to original Entry No. and Unapply them first.
        // DtldCustLedgEntry1.Reset();
        // DtldCustLedgEntry1.SetCurrentKey("Applied Cust. Ledger Entry No.", "Entry Type");
        // DtldCustLedgEntry1.SetRange(
        //               "Applied Cust. Ledger Entry No.", cle."Entry No.");
        // DtldCustLedgEntry1.SetRange("Entry Type", DtldCustLedgEntry1."Entry Type"::Application);
        // DtldCustLedgEntry1.SetRange(Unapplied, false);
        // if DtldCustLedgEntry1.FindSet() then begin
        //     repeat
        //         if DtldCustLedgEntry1."Cust. Ledger Entry No." <> DtldCustLedgEntry1."Applied Cust. Ledger Entry No." then begin
        //             //Unapply Customer Ledger Entries - Start
        //             //ApplicationEntryNo := CustEntryApplyPostedEntries.FindLastApplEntry(DtldCustLedgEntry1."Cust. Ledger Entry No.");
        //             //if ApplicationEntryNo <> 0 then begin
        //             CustEntryApplyPostedEntries.CheckCustLedgEntryToUnapply(DtldCustLedgEntry1."Cust. Ledger Entry No.", DetailedCustLedgEntry);
        //             ApplyUnapplyParameters.Init();
        //             ApplyUnapplyParameters."Document No." := DetailedCustLedgEntry."Document No.";
        //             ApplyUnapplyParameters."Posting Date" := DetailedCustLedgEntry."Posting Date";
        //             CustEntryApplyPostedEntries.PostUnApplyCustomer(DetailedCustLedgEntry, ApplyUnapplyParameters);
        //             //end;
        //         end;
        //     until DtldCustLedgEntry1.Next() = 0;
        // end;

        //Unapply Customer Ledger Entries - Start
        // ApplicationEntryNo := CustEntryApplyPostedEntries.FindLastApplEntry(CLE."Entry No.");
        // if ApplicationEntryNo <> 0 then begin
        //     CustEntryApplyPostedEntries.CheckCustLedgEntryToUnapply(CLE."Entry No.", DetailedCustLedgEntry);
        //     ApplyUnapplyParameters.Init();
        //     ApplyUnapplyParameters."Document No." := DetailedCustLedgEntry."Document No.";
        //     ApplyUnapplyParameters."Posting Date" := DetailedCustLedgEntry."Posting Date";
        //     CustEntryApplyPostedEntries.PostUnApplyCustomer(DetailedCustLedgEntry, ApplyUnapplyParameters);
        // end;
        ReturnValue := 'Success';
        //Unapply Customer Ledger Entries - End
        //        ReversePaymentRecJournal.ErrorIfEntryIsNotReversable(CLE);
        //        ReversalEntry.SetHideWarningDialogs;
        //        ReversalEntry.ReverseTransaction(CLE."Transaction No.");

        // ModOriginalCLE.Reset();
        // ModOriginalCLE.GET(CLE."Entry No.");
        // if EditDiscount_iBln then
        //     ModOriginalCLE."Edit Discount" := true;
        // if DeleteDiscount_iBln then
        //     ModOriginalCLE."Delete Discount" := true;
        // ModOriginalCLE."Transaction Type" := ModOriginalCLE."Transaction Type"::Adjustment;
        // ModOriginalCLE."Payment Status" := ModOriginalCLE."Payment Status"::Adjustment;
        // ModOriginalCLE.Modify();

        // ModReverseCLE.Reset();
        // ModReverseCLE.SetRange("Reversed Entry No.", CLE."Entry No.");
        // ModReverseCLE.FindFirst();
        // if EditDiscount_iBln then
        //     ModReverseCLE."Edit Discount" := true;
        // if DeleteDiscount_iBln then
        //     ModReverseCLE."Delete Discount" := true;
        // ModReverseCLE."Transaction Type" := ModReverseCLE."Transaction Type"::Adjustment;
        // ModReverseCLE."Payment Status" := ModReverseCLE."Payment Status"::Adjustment;
        // ModReverseCLE.Modify();

    end;

    // local procedure FindApplnEntriesDtldtLedgEntry()
    // var
    //     DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
    //     DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
    // begin
    //     DtldCustLedgEntry1.SetCurrentKey("Cust. Ledger Entry No.");
    //     DtldCustLedgEntry1.SetRange("Cust. Ledger Entry No.", CreateCustLedgEntry."Entry No.");
    //     DtldCustLedgEntry1.SetRange(Unapplied, false);
    //     if DtldCustLedgEntry1.Find('-') then
    //         repeat
    //             if DtldCustLedgEntry1."Cust. Ledger Entry No." =
    //                DtldCustLedgEntry1."Applied Cust. Ledger Entry No."
    //             then begin
    //                 DtldCustLedgEntry2.Init();
    //                 DtldCustLedgEntry2.SetCurrentKey("Applied Cust. Ledger Entry No.", "Entry Type");
    //                 DtldCustLedgEntry2.SetRange(
    //                   "Applied Cust. Ledger Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
    //                 DtldCustLedgEntry2.SetRange("Entry Type", DtldCustLedgEntry2."Entry Type"::Application);
    //                 DtldCustLedgEntry2.SetRange(Unapplied, false);
    //                 if DtldCustLedgEntry2.Find('-') then
    //                     repeat
    //                         if DtldCustLedgEntry2."Cust. Ledger Entry No." <>
    //                            DtldCustLedgEntry2."Applied Cust. Ledger Entry No."
    //                         then begin
    //                             Rec.SetCurrentKey("Entry No.");
    //                             Rec.SetRange("Entry No.", DtldCustLedgEntry2."Cust. Ledger Entry No.");
    //                             if Rec.Find('-') then
    //                                 Rec.Mark(true);
    //                         end;
    //                     until DtldCustLedgEntry2.Next() = 0;
    //             end else begin
    //                 Rec.SetCurrentKey("Entry No.");
    //                 Rec.SetRange("Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
    //                 if Rec.Find('-') then
    //                     Rec.Mark(true);
    //             end;
    //         until DtldCustLedgEntry1.Next() = 0;
    // end;

    procedure MyWebhookJson() ReturnValue: Text

    var
        JsonObject: JsonObject;
        JsonValue: JsonValue;
        JsonTokenType: JsonToken;
        PaymentIntentId: Text;
        CustomerId: Text;
        ClientSecret: Text;
        Status: Text;
        WebhookType: Text;
        JsonData: Text;
        ID: Text;
    begin
        JsonData := '{"id": "evt_1PzfZcHPfDAOjLTFQh7nhFtM","object": "event","api_version": "2023-10-16","created": 1726495600,"data": {"object": {"id": "seti_1PzfPaHPfDAOjLTFCT4FlMPb","object": "setup_intent","application": null,"automatic_payment_methods": null,"cancellation_reason": null,"client_secret": "seti_1PzfPaHPfDAOjLTFCT4FlMPb_secret_QrOB2B3JHIxeX1eHDufQPhZMySBlcFo","created": 1726494978,"customer": "cus_QrOB2ngyZSk5yf","description": null,"flow_directions": null,"last_setup_error": null,"latest_attempt": "setatt_1PzfPaHPfDAOjLTFfR5IA7bX","livemode": false,"mandate": "mandate_1PzfPaHPfDAOjLTFBzxpgQO2","metadata": {},"next_action": null,"on_behalf_of": null,"payment_method": "pm_1PzfPaHPfDAOjLTFgdx60n22","payment_method_configuration_details": null,"payment_method_options": {"us_bank_account": {  "mandate_options": {},"verification_method": "automatic"}},"payment_method_types": ["us_bank_account"],"single_use_mandate": null,"status": "succeeded","usage": "off_session"}},"livemode": false,"pending_webhooks": 1,"request": {"id": "req_Ray5L2zZnZIcDo","idempotency_key": "e7fe4164-6102-48c3-b6f7-4ad324f3f48f"},"type": "setup_intent.succeeded"}';

        JsonData := '{"id": "evt_1PzfZcHPfDAOjLTFQh7nhFtM","object": "event","api_version": "2023-10-16","created": 1726495600,"livemode": false,"pending_webhooks": 1}';

        if not JsonObject.ReadFrom(JsonData) then
            exit('Invalid JSON format.');

        // Accessing top-level properties
        JsonObject.Get('id', JsonTokenType);
        ID := DelChr(Format(JsonTokenType), '<>', '"');
        Message(ID);

        if JsonObject.Get('type', JsonTokenType) then
            Message('Webhook Type: %1', WebhookType);

        if JsonObject.Get('id', JsonTokenType) then
            Message('Event ID: %1', JsonValue.AsText());

        JsonObject.Get('client_secret', JsonTokenType);
        ClientSecret := DelChr(Format(JsonTokenType), '<>', '"');
        Message(ClientSecret);


    end;

    procedure InserAS()
    var
        AS_lRec: Record "Agreement Schedule";
    begin
        AS_lRec.Init();
        AS_lRec.sr_agreementscheduleId := '{5d5ea977-03a1-ef11-8a6a-000d3a5af429}';
        AS_lRec.sr_agreementid := '{ce38e942-2486-ef11-ac21-000d3a30190f}';
        AS_lRec."Agreement Status Reason" := AS_lRec."Agreement Status Reason"::Draft;
        AS_lRec.sr_feeduedate := 20251130D;
        AS_lRec."Current Agrement Start Date" := 20250112D;
        AS_lRec."Current Agrement End Date" := 20260103D;
        AS_lRec."Staggered End Due Date" := 20260103D;
        AS_lRec."No. of Weeks" := 4;
        AS_lRec.sr_name := 'Duplicate Payment-West Hollywood-7 Renewal';
        AS_lRec.sr_weeklylicensefee := 800;
        AS_lRec.sr_weeklylicensefee_Base := 800;
        AS_lRec."Highest Amount" := 0;
        AS_lRec.Sequence := 2;
        AS_lRec.sr_IsLastRow := true;
        AS_lRec."CRM Renewal" := true;
        AS_lRec.Insert(true);
    end;

    // //SRBC-280 Start
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post", OnBeforeGenJnlPostBatchRun, '', false, false)]
    // local procedure CU231_OnBeforeGenJnlPostBatchRun(var GenJnlLine: Record "Gen. Journal Line"; var IsHandled: Boolean; var GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch")
    // var
    //     GJLINE: Record "Gen. Journal Line";
    //     GeneralJournalLine: Record "Gen. Journal Line";
    //     P: Page 39;
    //     GJLINE1: Record "Gen. Journal Line";
    //     MODGJLINE: Record "Gen. Journal Line";
    //     TempGJLINE: Record "Gen. Journal Line" temporary;
    //     GenJnlPostBatch2: Codeunit "Gen. Jnl.-Post Batch";
    //     EmailMgmt: Codeunit "Automation Management";
    //     NextDocNo: Code[20];
    //     NoSeriesLine1: Record "No. Series Line";
    // begin
    //     NextDocNo := '';
    //     if not SICU.IsPreviewCheck() then begin
    //         IsHandled := true;
    //         CleareTempGenJnlLine();
    //         if GenJnlLine.findset then begin
    //             repeat
    //                 GJLINE.Reset();
    //                 GJLINE.SetRange("Journal Template Name", GenJnlLine."Journal Template Name");
    //                 GJLINE.SetRange("Journal Batch Name", GenJnlLine."Journal Batch Name");
    //                 GJLINE.SetRange("Line No.", GenJnlLine."Line No.");
    //                 if GJLINE.FindFirst() then begin
    //                     NextDocNo := GJLINE."Document No.";
    //                     if not GenJnlPostBatch.RUN(GJLINE) then begin
    //                         GJLINE.Validate("Error Message", CopyStr(GetLastErrorText(), 1, MaxStrLen(GJLINE."Error Message")));
    //                         Temp_GenJnlLine.Init();
    //                         Temp_GenJnlLine.TransferFields(GJLINE);
    //                         Temp_GenJnlLine.Insert();
    //                         TempName := GenJnlLine."Journal Template Name";
    //                         BatchName := GenJnlLine."Journal Batch Name";
    //                         LineNo := GenJnlLine."Line No.";
    //                     end else begin
    //                         GeneralJournalBatch.Reset();
    //                         GeneralJournalBatch.SetRange("Journal Template Name", GenJnlLine."Journal Template Name");
    //                         GeneralJournalBatch.SetRange(Name, GenJnlLine."Journal Batch Name");
    //                         if GeneralJournalBatch.FindFirst() then begin
    //                             NoSeriesLine.Reset();
    //                             NoSeriesLine.SetRange("Series Code", GeneralJournalBatch."No. Series");
    //                             if NoSeriesLine.FindFirst() then begin
    //                                 if NoSeriesLine."Last No. Used" <> NextDocNo then begin
    //                                     NoSeriesLine.Validate("Last No. Used", NextDocNo);
    //                                     ClearTempNoSeriesLine();
    //                                     Temp_NoSeriesLine_gRec.Init();
    //                                     Temp_NoSeriesLine_gRec.TransferFields(NoSeriesLine);
    //                                     Temp_NoSeriesLine_gRec.Insert();
    //                                 end;
    //                             end;
    //                         end;
    //                     end;
    //                 end;
    //             until GenJnlLine.Next() = 0;
    //             if not Temp_GenJnlLine.IsEmpty then
    //                 UpdateGenJnlLine;
    //             if not Temp_NoSeriesLine_gRec.IsEmpty() then
    //                 UpdateNoSeriesLine();
    //         end;
    //     end else begin
    //         SICU.IsPreview(false);
    //     end;
    // end;

    // procedure UpdateGenJnlLine()
    // var
    //     GenJnlLine: Record "Gen. Journal Line";
    //     EmailMgmt: Codeunit "Automation Management";
    // begin
    //     if Temp_GenJnlLine.FindSet() then begin
    //         repeat
    //             GenJnlLine.Reset();
    //             GenJnlLine.SetRange("Journal Template Name", Temp_GenJnlLine."Journal Template Name");
    //             GenJnlLine.SetRange("Journal Batch Name", Temp_GenJnlLine."Journal Batch Name");
    //             GenJnlLine.SetRange("Line No.", Temp_GenJnlLine."Line No.");
    //             if GenJnlLine.FindFirst() then begin
    //                 GenJnlLine.Validate("Error Message", Temp_GenJnlLine."Error Message");
    //                 GenJnlLine.Modify();
    //             end;
    //             EmailMgmt.SendBatchPostingErrorEmail(GenJnlLine);
    //         until Temp_GenJnlLine.Next() = 0;
    //         CleareTempGenJnlLine();
    //     end;
    // end;

    // procedure CleareTempGenJnlLine()
    // begin
    //     Temp_GenJnlLine.Reset();
    //     Temp_GenJnlLine.DeleteAll();
    // end;

    // procedure ClearTempNoSeriesLine()
    // begin
    //     Temp_NoSeriesLine_gRec.Reset();
    //     Temp_NoSeriesLine_gRec.DeleteAll();
    // end;

    // procedure UpdateNoSeriesLine()
    // var
    //     NoSeriesLine_lRec: Record "No. Series Line";
    // begin
    //     if Temp_NoSeriesLine_gRec.FindLast() then begin
    //         NoSeriesLine_lRec.Reset();
    //         if NoSeriesLine_lRec.Get(Temp_NoSeriesLine_gRec."Series Code", Temp_NoSeriesLine_gRec."Line No.") then begin
    //             if NoSeriesLine_lRec."Last No. Used" <> Temp_NoSeriesLine_gRec."Last No. Used" then begin
    //                 NoSeriesLine_lRec.Validate("Last No. Used", Temp_NoSeriesLine_gRec."Last No. Used");
    //                 NoSeriesLine_lRec.Modify();
    //             end;
    //             ClearTempNoSeriesLine();
    //             if (TempName <> '') and (BatchName <> '') and (LineNo <> 0) then begin
    //                 if GenJnlLine_gRec.Get(TempName, BatchName, LineNo) then
    //                     GenJnlLine_gRec.RenumberDocumentNo();
    //             end;
    //         end;
    //     end;
    // end;

    // [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", OnBeforeSkipRenumberDocumentNo, '', false, false)]
    // local procedure "Gen. Journal Line_OnBeforeSkipRenumberDocumentNo"(var Sender: Record "Gen. Journal Line"; GenJournalLine: Record "Gen. Journal Line"; var Result: Boolean; var IsHandled: Boolean)
    // begin
    //     if not SICU.IsPreviewCheck() then
    //         IsHandled := true;
    // end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Preview", OnBeforeRunPreview, '', false, false)]
    // local procedure "Gen. Jnl.-Post Preview_OnBeforeRunPreview"(Subscriber: Variant; RecVar: Variant)
    // begin
    //     IsPreview := SICU.IsPreview(true);
    // end;
    // //SRBC-280 End

    procedure UpdateCLEARecords()
    var
        CLE: Record "Cust. Ledger Entry";
    begin
        CLE.Reset();
        cle.SetFilter("CRM AccountLedger ID", '<>%1', '00000000-0000-0000-0000-000000000000');
        if CLE.FindSet() then begin
            repeat
                cle.Validate("CRM AccountLedger ID");
                cle.SkipEventTrigger := true;
                CLE.Modify();
            until CLE.Next() = 0;
        end;
    end;

    procedure UpdateCLEAgreementRecords()
    var
        CLE: Record "Cust. Ledger Entry";
    begin
        CLE.Reset();
        cle.SetFilter("Agreement ID", '<>%1', '00000000-0000-0000-0000-000000000000');
        if CLE.FindSet() then begin
            repeat
                cle.Validate("Agreement ID");
                cle.SkipEventTrigger := true;
                CLE.Modify();
            until CLE.Next() = 0;
        end;
    end;

    procedure UpdateautochargeID()
    var
        CLE: Record "Cust. Ledger Entry";
    begin
        CLE.Reset();
        cle.SetFilter("CRM Account Charge Type GUID", '<>%1', '00000000-0000-0000-0000-000000000000');
        if CLE.FindSet() then begin
            repeat
                cle.Validate("CRM Account Charge Type GUID");
                cle.SkipEventTrigger := true;
                CLE.Modify();
            until CLE.Next() = 0;
        end;
    end;

    procedure UpdateBlanklicenseID()
    var
        CLE: Record "Cust. Ledger Entry";
    begin
        CLE.Reset();
        CLE.SetFilter(License, '%1', '00000000-0000-0000-0000-000000000000');
        if CLE.FindSet() then begin
            repeat
                //cle.Validate(License);
                CLE.LicenseIDTxt := '';
                cle.SkipEventTrigger := true;
                CLE.Modify();
            until CLE.Next() = 0;
        end;
    end;


    procedure UpdateNonBlanklicenseID()
    var
        CLE: Record "Cust. Ledger Entry";
    begin
        CLE.Reset();
        CLE.SetFilter(License, '<>%1', '00000000-0000-0000-0000-000000000000');
        if CLE.FindSet() then begin
            repeat
                cle.Validate(License);
                //CLE.LicenseIDTxt := ;
                cle.SkipEventTrigger := true;
                CLE.Modify();
            until CLE.Next() = 0;
        end;
    end;
    //SRBC-299 - Created procedure UdateGLEntry for Update Old Entries of General Ledger Entries & In future will remove this code
    //SRBC-299 Start
    procedure UpdateGLEntry()
    var
        GeneralLedgerEntries: Record "G/L Entry";
        Customer_lRec: Record Customer;
        Vendor_lRec: Record Vendor;
        BankAccuont_lRec: Record "Bank Account";
        FixedAsset_lRec: Record "Fixed Asset";
    begin
        GeneralLedgerEntries.Reset();
        GeneralLedgerEntries.SetFilter("Source Type", '%1|%2|%3|%4', GeneralLedgerEntries."Source Type"::Customer, GeneralLedgerEntries."Source Type"::Vendor, GeneralLedgerEntries."Source Type"::"Fixed Asset", GeneralLedgerEntries."Source Type"::"Bank Account");
        GeneralLedgerEntries.SetFilter("Source No.", '<>%1', '');
        if GeneralLedgerEntries.FindFirst() then
            repeat
                Clear(Customer_lRec);
                Clear(Vendor_lRec);
                Clear(BankAccuont_lRec);
                Clear(FixedAsset_lRec);
                Case GeneralLedgerEntries."Source Type" of
                    GeneralLedgerEntries."Source Type"::Customer:
                        if Customer_lRec.get(GeneralLedgerEntries."Source No.") then begin
                            GeneralLedgerEntries.Validate("Source Name", Customer_lRec.Name);
                            GeneralLedgerEntries.Modify();
                        end;
                    GeneralLedgerEntries."Source Type"::Vendor:
                        if Vendor_lRec.get(GeneralLedgerEntries."Source No.") then begin
                            GeneralLedgerEntries.Validate("Source Name", Vendor_lRec.Name);
                            GeneralLedgerEntries.Modify();
                        end;
                    GeneralLedgerEntries."Source Type"::"Bank Account":
                        if BankAccuont_lRec.get(GeneralLedgerEntries."Source No.") then begin
                            GeneralLedgerEntries.Validate("Source Name", BankAccuont_lRec.Name);
                            GeneralLedgerEntries.Modify();
                        end;
                    GeneralLedgerEntries."Source Type"::"Fixed Asset":
                        if FixedAsset_lRec.get(GeneralLedgerEntries."Source No.") then begin
                            GeneralLedgerEntries.Validate("Source Name", FixedAsset_lRec.Description);
                            GeneralLedgerEntries.Modify();
                        end;
                End;
            until GeneralLedgerEntries.Next() = 0;
    end;
    //SRBC-299 End

    local procedure ExcelBufferProperties()
    var
        TempExcelBuffer_lRec: Record "Excel Buffer" temporary;
    begin
        //TempExcelBuffer_lRec.EnterCell();
    end;

    procedure CreateRecurringChargesfromSRPayment()
    var
        myInt: Integer;
        PaymentSR: Record "Payments SR BC";
        AgreementSchedule: Record "Agreement Schedule";
        ReccChargeMgmt: Codeunit "Recurring Charges Mgt.";
        RecurringCharges: Record "Recurring Charges";
        Variant: Variant;
        Variant2: Variant;
    begin
        PaymentSR.Reset();
        PaymentSR.SetRange("Recurring Entry No.", 0);
        if PaymentSR.FindSet() then begin
            repeat
                Variant := PaymentSR;
                ReccChargeMgmt.InsertRecurringLicenseFeeCharges(Variant);
                ReccChargeMgmt.UpdateBCLocationSalonCode(PaymentSR);
            until PaymentSR.Next() = 0;
        end;

    end;

    procedure CreateRecurringChargesfromAGS()
    var
        myInt: Integer;
        PaymentSR: Record "Payments SR BC";
        AgreementSchedule: Record "Agreement Schedule";
        ReccChargeMgmt: Codeunit "Recurring Charges Mgt.";
        RecurringCharges: Record "Recurring Charges";
        Variant: Variant;
        Variant2: Variant;
    begin
        //Create Charges from Agg Schedule.
        AgreementSchedule.Reset();
        AgreementSchedule.SetRange("Recurring Entry No.", 0);
        AgreementSchedule.SetFilter("Staggered End Due Date", '<>%1', 0D);
        if AgreementSchedule.FindSet() then begin
            repeat
                RecurringCharges.Reset();
                RecurringCharges.SetRange("Agreement Schedule ID", AgreementSchedule.sr_agreementscheduleId);
                if not RecurringCharges.FindFirst() then begin
                    Variant := AgreementSchedule;
                    ReccChargeMgmt.InsertRecurringLicenseFeeCharges(Variant);
                end;
            until AgreementSchedule.Next() = 0;
        end;

    end;
    //AM - 01072025 Added this action to update strip payment status text field with previous values
    //SRBC-328 Start
    procedure UpdateOldCLEForStripPay()
    var
        CustLedEntry: Record "Cust. Ledger Entry";
    begin
        CustLedEntry.Reset();
        CustLedEntry.SetFilter("Stripe Payment Status", '<>%1', CustLedEntry."Stripe Payment Status"::" ");
        if CustLedEntry.FindSet() then
            repeat
                CustLedEntry.Validate(StripePaymentStatusTxt, Format(CustLedEntry."Stripe Payment Status"));
                CustLedEntry.Modify();
            until CustLedEntry.Next() = 0;
    end;
    //SRBC-428 Start
    procedure UpdateOldCleForDimLicTransType()
    var
        CustLedEntry: Record "Cust. Ledger Entry";
        DimensionValue: Record "Dimension Value";
        DimensionValue2: Record "Dimension Value";
        Contact: Record Contact;
    begin
        CustLedEntry.Reset();
        if CustLedEntry.FindSet() then
            repeat
                if CustLedEntry."Global Dimension 1 Code" <> '' then begin
                    DimensionValue.Reset();
                    DimensionValue.SetRange(Code, CustLedEntry."Global Dimension 1 Code");
                    if DimensionValue.FindFirst() then
                        CustLedEntry.Validate("Loc Description", DimensionValue.Name);
                end;
                if CustLedEntry."Global Dimension 2 Code" <> '' then begin
                    DimensionValue2.Reset();
                    DimensionValue2.SetRange(Code, CustLedEntry."Global Dimension 2 Code");
                    if DimensionValue2.FindFirst() then
                        CustLedEntry.Validate("Studio Description", DimensionValue2.Name);
                end;
                if not IsNullGuid(CustLedEntry.License) then begin
                    Contact.Reset();
                    Contact.SetRange("CRM Contact ID", CustLedEntry.License);
                    if Contact.FindFirst() then
                        CustLedEntry.Validate("Licensee Name", Contact.Name);
                end;
                if CustLedEntry."Transaction Type" <> CustLedEntry."Transaction Type"::" " then begin
                    CustLedEntry.Validate(TransactionTypeTxt, Format(CustLedEntry."Transaction Type"));
                end;
                CustLedEntry.Modify();
            until CustLedEntry.Next() = 0;
    end;

    procedure FillUnapplyEntriesinBuffer(Entryno: Integer)
    var
        CLE: Record "Cust. Ledger Entry";
        DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
    begin
        if CLE.Get(Entryno) then begin
            //procedure
            DtldCustLedgEntry1.SetCurrentKey("Cust. Ledger Entry No.");
            DtldCustLedgEntry1.SetRange("Cust. Ledger Entry No.", CLE."Entry No.");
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
                                    if CLE.Find('-') then
                                        CLE.Mark(true);
                                end;
                            until DtldCustLedgEntry2.Next() = 0;
                    end else begin
                        CLE.SetCurrentKey("Entry No.");
                        CLE.SetRange("Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                        if CLE.Find('-') then
                            CLE.Mark(true);
                    end;
                until DtldCustLedgEntry1.Next() = 0;
        end;
    end;
    //SRBC-428 End

    //SRBC-328 End
    //SRBC-368 Start
    // procedure UpdateCustIDNameEmail()
    // var
    //     CustLedEntry_lRec: Record "Cust. Ledger Entry";
    //     Contact_lRec: Record Contact;
    //     GLEntr_lRec: Record "G/L Entry";
    // begin
    //     GLEntr_lRec.Reset();
    //     if GLEntr_lRec.FindSet() then
    //         repeat
    //             // Match the G/L Entry with a Cust. Ledger Entry based on Posting Date and Document No.
    //             CustLedEntry_lRec.Reset();
    //             CustLedEntry_lRec.SetRange("Posting Date", GLEntr_lRec."Posting Date");
    //             CustLedEntry_lRec.SetRange("Document No.", GLEntr_lRec."Document No.");
    //             if CustLedEntry_lRec.FindFirst() then begin
    //                 // Match the Contact using the License (CRM Contact ID)
    //                 Contact_lRec.Reset();
    //                 Contact_lRec.SetRange("CRM Contact ID", CustLedEntry_lRec.License);
    //                 if Contact_lRec.FindFirst() then begin
    //                     // Update only if the fields are currently empty
    //                     if (GLEntr_lRec."Customer ID" = '') and (GLEntr_lRec."Customer Name" = '') and (GLEntr_lRec."Customer Email" = '') then begin
    //                         GLEntr_lRec.Validate("Customer ID", Contact_lRec."Stripe Customer ID");
    //                         GLEntr_lRec.Validate("Customer Name", Contact_lRec.Name);
    //                         GLEntr_lRec.Validate("Customer Email", Contact_lRec."E-Mail");
    //                         GLEntr_lRec.Modify();
    //                     end;
    //                 end;
    //             end;
    //         until GLEntr_lRec.Next() = 0;
    // end;
    //SRBC-368 End

    //SY - Test Start
    // procedure SyncAgreementBalanceAndDeposits(CustomerNo: Text)
    // var
    //     AgreementList: Record Agreements;
    //     CRMIntegrationManagement: Codeunit "CRM Integration Management";
    //     ActionResult: Action;
    //     CRMCouplingManagement: Codeunit "CRM Coupling Management";
    //     CDSIntegrationEnabled: Boolean;
    //     CDSIsCoupledToRecord: Boolean;
    //     SyncAgreement: Boolean;
    // begin
    //     AgreementList.Reset();
    //     AgreementList.SetRange("Customer Code", CustomerNo);
    //     if AgreementList.FindFirst() then begin
    //         CDSIntegrationEnabled := CRMIntegrationManagement.IsCDSIntegrationEnabled();
    //         if CDSIntegrationEnabled then
    //             CDSIsCoupledToRecord := CRMCouplingManagement.IsRecordCoupledToCRM(AgreementList.RecordId);
    //         if CDSIsCoupledToRecord then begin
    //             SyncAgreement := true;
    //             CRMIntegrationManagement.UpdateOneNow(AgreementList.RecordId);
    //         end;
    //     end;
    // end;

    // [EventSubscriber(ObjectType::Table, Database::"Detailed Cust. Ledg. Entry", 'OnAfterInsertEvent', '', true, true)]
    // procedure CLEOnAfterInsertEvent(var Rec: Record "Detailed Cust. Ledg. Entry"; RunTrigger: Boolean)
    // var
    //     Code: Text;
    // begin
    //     SyncAgreementBalanceAndDeposits(Rec."Customer No.");
    // end;
    //SY - Test End
    //SRBC-393 Start
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CustEntry-Apply Posted Entries", OnApplyApplyCustEntryFormEntryOnAfterCustLedgEntrySetFilters, '', false, false)]
    local procedure "CustEntry-Apply Posted Entries_OnApplyApplyCustEntryFormEntryOnAfterCustLedgEntrySetFilters"(var CustLedgerEntry: Record "Cust. Ledger Entry"; var ApplyingCustLedgerEntry: Record "Cust. Ledger Entry" temporary; var IsHandled: Boolean; var CustEntryApplID: Code[50])
    var
        ApplyCLE: Codeunit "Gen. Jnl.-Post Line";
        ABC: Codeunit "Gen. Jnl.-Post Line";
    begin
        if ApplyingCustLedgerEntry."Charge/Payment Type" = 'LICENSE FEE SECURITY DEPOSIT' then begin
            ApplyingCustLedgerEntry.CalcFields("Charge Category");
            if ApplyingCustLedgerEntry."Charge Category" = ApplyingCustLedgerEntry."Charge Category"::"Security Deposit" then
                if ApplyingCustLedgerEntry."Document Type" = ApplyingCustLedgerEntry."Document Type"::Invoice then
                    CustLedgerEntry.SetFilter("Document Type", '%1', CustLedgerEntry."Document Type"::Payment);
            // else
            //     if ApplyingCustLedgerEntry."Document Type" = ApplyingCustLedgerEntry."Document Type"::Payment then
            //         CustLedgerEntry.SetFilter("Document Type", '%1', CustLedgerEntry."Document Type"::Invoice);
        end;
    end;
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnPrepareTempCustLedgEntryOnBeforeExit, '', false, false)]
    // local procedure "Gen. Jnl.-Post Line_OnPrepareTempCustLedgEntryOnBeforeExit"(var GenJournalLine: Record "Gen. Journal Line"; var CVLedgerEntryBuffer: Record "CV Ledger Entry Buffer"; var TempOldCustLedgEntry: Record "Cust. Ledger Entry" temporary)
    // begin

    // end;
    //SRBC-30072026

    procedure SubmitRequest(): Integer
    var
        ReqLog: Record "Edit Delete Transactions Queue";
        SessionId: Integer;
        RecRef: RecordRef;
    begin
        // Save request
        // ReqLog.Init();
        // ReqLog.Status := ReqLog.Status::"In Process";
        // ReqLog.Payload := Payload;
        // ReqLog.Insert(true);

        // Convert record → RecordRef
        ReqLog.find('+');
        RecRef.GetTable(ReqLog);

        // Start background session
        Session.StartSession(SessionId, Codeunit::PriorityJournalPosting, CompanyName, ReqLog);
        Session.ApplicationArea('all');

        // Return immediately
        exit(ReqLog."Entry No.");
    end;
    //Testing SY 10072026 Start
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Integration Rec. Synch. Invoke", OnBeforeTransferRecordFields, '', false, false)]
    // local procedure "Integration Rec. Synch. Invoke_OnBeforeTransferRecordFields"(SourceRecordRef: RecordRef; var DestinationRecordRef: RecordRef)
    // var
    //     TempBuffer: Record "Temp Buffer";
    //     TempBuffer2: Record "Temp Buffer";
    //     LineNo: Integer;
    //     ABC: Codeunit "CDS Setup Defaults";
    //     ABCDEFG: Codeunit 5339;
    //     Int: Record "Integration Table Mapping";
    //     ABCD: Codeunit "Outlook Synch. Type Conv";
    // //OnBeforeJobQueueScheduleTask --------Event for Skip for exit
    // begin
    // DestinationRecordRef       BC-Table
    // SourceRecordRef       CRM-Table
    // TempBuffer2.Reset();
    // if TempBuffer2.FindLast() then begin
    //     TempBuffer2."Location Code" := 'ABC';
    //     TempBuffer2.Modify();
    // end;
    // TempBuffer.Init();
    // TempBuffer."Document No." := 'TEMP-12345';
    // TempBuffer."Line No." := LineNo;
    // TempBuffer.Name := 'Event Name is - OnBeforeTransferRecordFields';
    // TempBuffer."Location Code" := 'CRM Table ID' + Format(SourceRecordRef.Number) + 'BC Table ID' + Format(DestinationRecordRef.Number);
    // TempBuffer.Insert();
    // Message('TEST Inserted');
    // Message(Format(SourceRecordRef.Number));
    // Message(Format(DestinationRecordRef.Number));
    // end;
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Job Queue - Enqueue", OnBeforeJobQueueScheduleTask, '', false, false)]
    // local procedure "Job Queue - Enqueue_OnBeforeJobQueueScheduleTask"(var JobQueueEntry: Record "Job Queue Entry"; var DoNotScheduleTask: Boolean)
    // begin
    // end;
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"CDS Setup Defaults", OnCreateJobQueueEntryOnBeforeJobQueueEnqueue, '', false, false)]
    // local procedure "CDS Setup Defaults_OnCreateJobQueueEntryOnBeforeJobQueueEnqueue"(var JobQueueEntry: Record "Job Queue Entry"; var IntegrationTableMapping: Record "Integration Table Mapping"; JobCodeunitId: Integer; JobDescription: Text)
    // begin
    //     Commit();
    //     // Error('Task Done');
    // end;


    // [EventSubscriber(ObjectType::Table, Database::"Job Queue Entry", OnBeforeScheduleTask, '', false, false)]
    // local procedure "Job Queue Entry_OnBeforeScheduleTask"(var JobQueueEntry: Record "Job Queue Entry"; var TaskGUID: Guid; var IsHandled: Boolean)
    // var
    //     ABCDESF: Codeunit "Outlook Synch. Type Conv";
    // begin
    //     Commit();
    //     IsHandled := true;
    // end;

    // OnBeforeTextToDate
    //codeunit 5302 "Outlook Synch. Type Conv"
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"CRM Integration Management", 'OnBeforeTransferRecordFields', '', false, false)]
    // local procedure ClearBlankDate(...)
    // var
    //     DEBug: Codeunit 5334;
    //     ABC: Codeunit "Integration Record Management";
    // begin
    //     //if CRMRecord."Expiry Date" = 0DT then
    //     //BCRecord."Expiry Date" := 0D;
    // end;
    // [EventSubscriber(ObjectType::Table, Database::"Integration Table Mapping", 'OnAfterInsertEvent', '', true, true)]
    // local procedure T50007_OnAfterInsertEvent(var Rec: Record "Integration Table Mapping")
    // var
    //     ABC: Codeunit 5340;
    // begin
    //     if (Rec."Table ID" = 50000) and (Rec."Integration Table ID" = 50102) then
    //         Message('Table-50102/50000');
    //     Message('Start Event');
    // end;
    // [EventSubscriber(ObjectType::Table, Database::"Recurring Charges", 'OnAfterModifyEvent', '', true, true)]
    // local procedure T50007_OnAfterModifyEvent(var Rec: Record "Recurring Charges")
    // var
    //     ABC: Codeunit "Integration Rec. Synch. Invoke";
    // begin
    //     Message('Inserted Successfully %1 ', Rec.Description);
    // end;
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Integration Rec. Synch. Invoke", OnBeforeTransferRecordFields, '', false, false)]
    // local procedure "Integration Rec. Synch. Invoke_OnBeforeTransferRecordFields"(SourceRecordRef: RecordRef; var DestinationRecordRef: RecordRef)
    // var
    //     BCTableID: Integer;
    //     CRMTableID: Integer;
    //     ABC: Codeunit "CRM Integration Management";
    // begin
    //     CRMTableID := SourceRecordRef.Number;
    //     BCTableID := DestinationRecordRef.Number;
    //     Message('CRM Table ID %1 ', CRMTableID);
    //     Message('BC Table ID %1 ', BCTableID);
    // end;
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"CRM Integration Management", OnBeforeGetIntegrationTableMappingWithRecordId, '', false, false)]
    // local procedure "CRM Integration Management_OnBeforeGetIntegrationTableMappingWithRecordId"(var IntegrationTableMapping: Record "Integration Table Mapping"; BCRecordId: RecordId; var TableID: Integer)
    // var
    //     BCTableID: Integer;
    //     CRMTableID: Integer;
    //     ABC: Codeunit "CRM Integration Management";
    //     TableNo: Integer;
    //     ABCD: Codeunit "Integration Rec. Synch. Invoke";
    // begin
    //     if (IntegrationTableMapping."Table ID" = 50000) and (IntegrationTableMapping."Integration Table ID" = 50102) then
    //         Message('BC & CRM Tables-50102/50000');
    //     TableNo := TableID;//BC Table
    //     BCTableID := BCRecordId.TableNo;//BC Table
    //     Message('CRM Table ID %1 ', TableNo);
    //     Message('BC Table ID %1 ', BCTableID);
    // end;
    // [EventSubscriber(ObjectType::Table, Database::"Job Queue Entry", OnInsertOnBeforeSetDefaultValues, '', false, false)]
    // local procedure "Job Queue Entry_OnInsertOnBeforeSetDefaultValues"(var JobQueueEntry: Record "Job Queue Entry"; var SetupUserId: Boolean)
    // begin
    // end;
    //Testing SY 10072026 End
    //SRBC-393 End
    var
        ABC: Codeunit "CRM Integration Table Synch.";
        TempApplyingCustLedgEntry: Record "Cust. Ledger Entry" temporary;
        GenJnlLine: Record "Gen. Journal Line";
        CustLedgEntry: Record "Cust. Ledger Entry";
        GenJnlApply: Codeunit "Gen. Jnl.-Apply";
        CustEntrySetApplID: Codeunit "Cust. Entry-SetAppl.ID";
        CalcType: Enum "Customer Apply Calculation Type";
        ApplnCurrencyCode: Code[10];
        EarlierPostingDateErr: Label 'You cannot apply and post an entry to an entry with an earlier posting date.\\Instead, post the document of type %1 with the number %2 and then apply it to the document of type %3 with the number %4.', Comment = '%1 - document type, %2 - document number,%3 - document type,%4 - document number';
        RefundCLEntry: Record "Cust. Ledger Entry";
        LastAppliedCLEEntryNo: Integer;
        TempCLE: Record "Cust. Ledger Entry" temporary;
        ApplicationEntryNo: Integer;
        DuplicateEntry: Boolean;
        SICU: Codeunit "Single Instance Mgt.";
        IsPreview: Boolean;
        GenJnlCheckLine: Codeunit 11;
        NoSeriesLine: Record "No. Series Line";
        GeneralJournalBatch: Record "Gen. Journal Batch";
        Temp_GenJnlLine: Record "Gen. Journal Line" temporary;
        Temp_NoSeriesLine_gRec: Record "No. Series Line" temporary;
        GenJnlLine_gRec: Record "Gen. Journal Line";
        TempName: Text;
        BatchName: Text;
        LineNo: Integer;
}
