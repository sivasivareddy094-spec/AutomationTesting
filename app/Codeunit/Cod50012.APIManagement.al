//SRBC-226 - Flow Recpt bank account and bank acc info
//         -1 Update Receipt Bank Account in CLE based on Bank Account info record cust. bank account field.
//         -2 Flow Bank acc info GUID in ApplyNewPayment API process.
//SRBC-210 - Added New Field Sr_Description.
//         - Flow Sr_Description same as Standard Description field.
//SRBC-185 - 20241126 - One Time Payment Method Changes - Portal.
//                    - Create Invoice Line for CONV. FEE for EPAYMENT
//SRBC-248 - 20250102 -NU - Multiple Un-application
//                          -Added Code in below functions
//                          EditDeleteDiscountReverseCLETrans , EditDeletePaymentReverseCLETrans , AutoReverseCLETransactions
//SRBC-276-263 - 20250110 - NU - Running Balance Field Calculation Logic Change in Account Ledger
//                             - Changed Logic To Exclude Edit/Delete Records for running balance.
//SRBC-286 - 20250212 - NU - Made Account Name Dynamics in Move out and terminate function.
//SRBC-301 - 04032025 - SY - Did changes in procedure - AutoReverseCLETransactions for update current date on reversal entries.
//                         - Did changes on EditDeletePaymentReverseCLETrans, AutoReverseCLETransactions for skip posting date validation
//                         - Created procedure - UpdateFindEntries for update reversal entries find entry.
//SRBC-290 - 20250319 - NU - Real Time Data Sync For Ledger Transactions- API and Virtual Tables
//SRBC-297 - 21032025 - SY - Did changes in procedure - ApplyEntryForNewPayment for use Custom Code of Codeunit 50014
//SRBC-344 - 23042025 - SY - Did changes in procedure - UndepositedCheck for update Sr_Description field of GenJnlLine
//SRBC-358 - 08052025 - AM - Did changes in procedure - MoveOutAndTerminate to update the Move Out terminate boolena field of GenJnlLine
//SRBC-362 - 12052025 - SY - Did changes in procedure - ApplyEntryForNewPayment for return value
//SRBC-365 - 26052025 -NU  - Transaction Type missing to update for some ledger.
//                         - Studio Transfer - If the Amount in the 'From' Agreement is positive, then it is Doc Type = Invoice and Transaction Type = charge.
//                         - Update BALANCE TRANSFER ACCOUNT-DR if Document Type = Invoice and Amount > 0
//                         - Update BALANCE TRANSFER ACCOUNT-CR if Document Type = credit memo and Amount < 0.
//SRBC-366 - 02062025 - SY - Did changes in procedure - UndepositedCheck for update CLE
//SRBC-352 - 02062025 - AM - created UpdateDimLateFee procedure to update dimension late fee through API and updating all customers that have the same dimension code and name
//SRBC-376 - 30062025 - SY - Created procedure - CreateNewChargeJournal for create & post Journal from API.
//SRBC-346 - 08072025 - AM - Did changes in procedure UndepositedCheck to update Status , Payment Status and Processing Status in Customer ledger Entry
//SRBC-346 - 08072025 - AM - Did changes in procedure UndepositedCheck added condition for Payment document type
//SRBC-388 - SY - 31072025 - Did changes in procedure - StudioTransferProcess, MoveOutandTerminateAPI, UndepositedCheck for custom post Jnl functionality 
//SRBC-412 - LB - 19082025 - Added logic to get the CLE Entry No  in procedure ApplyEntryForNewPayment procedure.
//SRBC-412 - LB - 20082025 - Did changes in procedure ApplyEntryForNewPayment - Changed exit statements  to Error statements
//SRBC-412 - NT - 20082025 - Did changes in procedure MoveOutandTerminateAPI - Changed exit statements  to Error statements
//SRBC-412 - LB - 22082025 - Did changes in  procedure ApplyentryforNewpayment -  to get the CLE Entry No and Conv Fee Entry No in return value
//SRBC-412 - NT - 22082025 - Did changes in procedures - studio transfer process, ApplyentryforNewpayment, Moveoutandterminate, undepositedcheck,CreateNewChargeJournal - called InsertLogs from APILogmanagement codeunit.
//SRBC-412 - LB - 25082025 - Did changes in  procedure CreateNewChargeJournal -  to get the CLE Entry No  in return value
//SRBC-412 - LB - 26082025 - Did changes in  procedure CreateNewChargeJournal - to show status codes in the postman console 
//SRBC-428 - SY - 19092025 - Did changes in procedure - EditDeleteDiscountReverseCLETrans, EditDeletePaymentReverseCLETrans, AutoReverseCLETransactions for validate Transaction Type
//SRBC-436 - SY - 06102025 - Created procedure - CreateDiscountJournal
//SRBC-461 - AM - 12122025 - Did changes in the procedure - ApplyEntryForNewPayment to update the Charge/Payment Type field
//SRBC-412 - NT - 03032026 - Did changes in ApplyEntryForNEwPayment procedure - Commented old logic and added new one to return CLE Entry No and Conv Fee in return value.
//SRBC-455 - AM - 26032026 - Did changes in the procedure ApplyEntryForNewPayment to update the banking account info for E-Payment Charge/Payment type.
//SRBC-412 - NT - 03062026 - Added return values in MoveOutandTerminateAPI, UndepositedCheck and StudioTransferProcess procedures.
//SRBC-412 - AM - 04062026 - Did changes in procedure MoveOutandTerminateAPI, ApplyEntryForNewPayment, CreateNewChargeJournal, CreateDiscountJournal, UndepositedCheck and StudioTransferProcess procedures.
//SRBC-497 - NT - 18062026 - Created HandleFailedNewPayment procedure to handle the failed new payment and delete the posted cust ledger entry and payment journal.
//SRBC-497 - AM - 20062026 - Did changes in the procedure ApplyEntryForNewPayment,CreateNewChargeJournal, CreateDiscountJournal and created procedure HandleFailedNewPayment ,DeletePostedCustLedgerEntry,DeletePaymentJournal
//SRBC-497 - SY - 27082026 - Did changes on procedure-CreateDiscountJournal, retrieve field LicenseID from payload & flow in Gen Jnl.
//SRBC-509 - AM - 12082026 - Did changes in the procedure ApplyEntryForNewPayment to update the log entries 
//SRBC-535 - SY - 04092026 - Did changes in procedure MoveOutandTerminateAPI, ApplyEntryForNewPayment, CreateNewChargeJournal, CreateDiscountJournal, UndepositedCheck and StudioTransferProcess procedures to update log entries.
//SRBC-539 - NU - 15102026 - Created procedure MarkLastSecurityDepositEntryAsMoveOutTerminate and did changes in the procedure MoveOutandTerminateAPI
//SRBC-534 - SY - 28102026 - Did changes in the procedure StudiTransfer, ApplyEntryForNewPayment, MoveOutTerminate, CreateNewChargeJournal,UnDepositedCheck and created procedure DeleteCreatedJournalLines
//SRBC-544 - SY - 28102026 - Did changes in the procedure StudiTransfer, ApplyEntryForNewPayment, MoveOutTerminate, CreateNewChargeJournal,UnDepositedCheck and created procedure DeleteCreatedJournalLines and created procedure 
//                           BuildReturnResponse, AddCLEEntriesToArr,BuildStudioTransferReturn,BuildLedgerObj,BuildCLERunningBalanceEntriesArr
codeunit 50012 "API Management"
{
    Access = Public;
    Permissions = tabledata "G/L Entry" = rm, tabledata "Detailed Cust. Ledg. Entry" = rm, tabledata "Bank Account Ledger Entry" = rm, tabledata "Cust. Ledger Entry" = rm;
    trigger OnRun()
    begin
    end;

    var
        SICU: Codeunit "Single Instance Mgt.";//SRBC-301

    // procedure EditDeleteDiscountReverseCLETrans(EntryNo: Integer; EditDiscount_iBln: Boolean; DeleteDiscount_iBln: Boolean) ReturnValue: Text
    // //Edit Discount -- Delete Discount
    // var
    //     // DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
    //     //ApplyUnapplyParameters: Record "Apply Unapply Parameters";
    //     ReverseCustomCLE: Record "Custom CustLed Entry";//SRBC-276
    //     CLE_lRec: Record "Cust. Ledger Entry";//SRBC-377
    //     CLE: Record "Cust. Ledger Entry";
    //     ModOriginalCLE: Record "Cust. Ledger Entry";
    //     ModReverseCLE: Record "Cust. Ledger Entry";
    //     ReversalEntry: Record "Reversal Entry";
    //     CustomCustomerLedgerEntry: Record "Custom CustLed Entry";//SRBC-276
    //     UnapplyEntries: Codeunit "UnApply Entries";
    //     SingleInstanceMgt: Codeunit "Single Instance Mgt.";
    //     ReversePaymentRecJournal: Codeunit "Reverse Payment Rec. Journal";
    //     // CalcRunningCustBalance: Codeunit "Calc. Running Cust. Balance";
    //     CustEntryApplyPostedEntries: Codeunit "CustEntry-Apply Posted Entries";
    //     ApplicationEntryNo: Integer;
    //     IsApplied_gBln: Boolean;

    // begin
    //     if EntryNo = 0 then
    //         exit('Entry No Input Parameter is Blank');
    //     if (EditDiscount_iBln and DeleteDiscount_iBln) then
    //         exit('Both Edit and Delete Discount cannot be TRUE ');
    //     if NOT (EditDiscount_iBln) and NOT (DeleteDiscount_iBln) then
    //         exit('Both Edit and Delete Discount cannot be FALSE ');
    //     CLE.get(EntryNo);
    //     //Multiple Unapply Customer Ledger Entries - Start
    //     //SRBC-248
    //     ApplicationEntryNo := CustEntryApplyPostedEntries.FindLastApplEntry(CLE."Entry No."); //Nishant
    //     if ApplicationEntryNo <> 0 then
    //         IsApplied_gBln := true;
    //     if IsApplied_gBln then
    //         UnapplyEntries.OnBeforeUnApplyValidation(CLE."Entry No.", false);
    //     SingleInstanceMgt.MultipleUnApply(false);
    //     SingleInstanceMgt.ClearAppliedEntryNo();
    //     Commit();

    //     //SRBC-276 START
    //     //Updating CLE Boolean before Reversal.
    //     ModOriginalCLE.Reset();
    //     ModOriginalCLE.LockTable(true);//SRBC-377
    //     ModOriginalCLE.GET(CLE."Entry No.");
    //     if EditDiscount_iBln then
    //         ModOriginalCLE."Edit Discount" := true;
    //     if DeleteDiscount_iBln then
    //         ModOriginalCLE."Delete Discount" := true;
    //     ModOriginalCLE.Validate("Transaction Type", ModOriginalCLE."Transaction Type"::Adjustment);//SRBC-428
    //     ModOriginalCLE."Payment Status" := ModOriginalCLE."Payment Status"::Adjustment;
    //     ModOriginalCLE.Modify();
    //     //SRBC-276 END
    //     CLE_lRec.Reset();//SRBC-377
    //     CLE_lRec.get(CLE."Entry No.");//SRBC-377
    //     //SRBC-248 
    //     //Multiple Unapply Customer Ledger Entries - END
    //     ReversePaymentRecJournal.ErrorIfEntryIsNotReversable(CLE_lRec);//SRBC-377
    //     ReversalEntry.SetHideWarningDialogs();
    //     ReversalEntry.ReverseTransaction(CLE_lRec."Transaction No.");//SRBC-377
    //     //SRBC-248
    //     //SRBC-276 START
    //     //Updating Custom CLE runnning balance to 0 for Original reversal Entry.
    //     CustomCustomerLedgerEntry.Reset();
    //     CustomCustomerLedgerEntry.LockTable(true);//SRBC-377
    //     if CustomCustomerLedgerEntry.Get(ModOriginalCLE."Entry No.") then begin
    //         CustomCustomerLedgerEntry."Running Balance" := 0;
    //         CustomCustomerLedgerEntry.Modify(true);
    //     end;
    //     //If entry is reversed from ledger functions make payment status = Adjustment
    //     Clear(ModOriginalCLE);
    //     ModOriginalCLE.Reset();
    //     ModOriginalCLE.LockTable(true);//SRBC-377
    //     if ModOriginalCLE.get(CLE."Entry No.") then begin
    //         ModOriginalCLE.Validate("Payment Status", ModOriginalCLE."Payment Status"::Adjustment);
    //         ModOriginalCLE.Modify;
    //     end;
    //     //SRBC-276 END

    //     ModReverseCLE.Reset();
    //     ModReverseCLE.LockTable(true);//SRBC-377
    //     ModReverseCLE.SetRange("Reversed Entry No.", CLE."Entry No.");
    //     ModReverseCLE.FindFirst();
    //     if EditDiscount_iBln then
    //         ModReverseCLE."Edit Discount" := true;
    //     if DeleteDiscount_iBln then
    //         ModReverseCLE."Delete Discount" := true;
    //     ModReverseCLE.Validate("Transaction Type", ModReverseCLE."Transaction Type"::Adjustment);//SRBC-428
    //     ModReverseCLE."Payment Status" := ModReverseCLE."Payment Status"::Adjustment;
    //     ModReverseCLE.Modify();
    //     UpdateFindEntries(ModReverseCLE);//SRBC-377
    //     ReturnValue := 'Success';

    //     //SRBC-276 START
    //     //Updating Custom CLE runnning balance to 0 for New reversal Entry.
    //     ReverseCustomCLE.LockTable(true);//SRBC-377
    //     if ReverseCustomCLE.Get(ModReverseCLE."Entry No.") then begin
    //         ReverseCustomCLE."Running Balance" := 0;
    //         ReverseCustomCLE.Modify(true);
    //     end;
    //     //SRBC-276 END
    // end;

    procedure EditDeletePaymentReverseCLETrans(EntryNo: Integer; EditPayment_iBln: Boolean; DeletePayment_iBln: Boolean) ReturnValue: Text
    //Edit Payment -- Delete Payment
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
        CustomCustomerLedgerEntry: Record "Custom CustLed Entry";  //SRBC-276
        ReverseCustomCLE: Record "Custom CustLed Entry";  //SRBC-276
        CheckNSFAndEpayReverse: Codeunit "Check NSF & Epay Reverse";//SRBC-301
        CLE_lRec: Record "Cust. Ledger Entry";//SRBC-377
    begin
        //Entry must be payment
        if EntryNo = 0 then
            exit('Entry No Input Parameter is Blank');
        if (EditPayment_iBln and DeletePayment_iBln) then
            exit('Both Edit and Delete Payment cannot be TRUE ');
        if NOT (EditPayment_iBln) and NOT (DeletePayment_iBln) then
            exit('Both Edit and Delete Payment cannot be FALSE ');
        CLE.get(EntryNo);
        SICU.SkipCLEPostingDate(true);//SRBC-301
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

        //SRBC-276 START
        //Updating CLE Boolean before Reversal.
        ModOriginalCLE.Reset();
        ModOriginalCLE.LockTable(true);//SRBC-377
        ModOriginalCLE.GET(CLE."Entry No.");
        if EditPayment_iBln then
            ModOriginalCLE."Edit Payment" := true;
        if DeletePayment_iBln then
            ModOriginalCLE."Delete Payment" := true;
        ModOriginalCLE.Validate("Transaction Type", ModOriginalCLE."Transaction Type"::Adjustment);//SRBC-428
        ModOriginalCLE."Payment Status" := ModOriginalCLE."Payment Status"::Adjustment;
        ModOriginalCLE.Modify();
        //SRBC-276 END
        CLE_lRec.Reset();//SRBC-377
        CLE_lRec.Get(CLE."Entry No.");//SRBC-377
        ReversePaymentRecJournal.ErrorIfEntryIsNotReversable(CLE_lRec);//SRBC-377
        ReversalEntry.SetHideWarningDialogs;
        ReversalEntry.ReverseTransaction(CLE_lRec."Transaction No.");//SRBC-377
        //SRBC-276 START
        //Updating Custom CLE runnning balance to 0 for Original reversal Entry.
        CustomCustomerLedgerEntry.Reset();
        CustomCustomerLedgerEntry.LockTable(true);//SRBC-377
        if CustomCustomerLedgerEntry.Get(ModOriginalCLE."Entry No.") then begin
            CustomCustomerLedgerEntry."Running Balance" := 0;
            CustomCustomerLedgerEntry.Modify(true);
        end;
        //If entry is reversed from ledger functions make payment status = Adjustment
        Clear(ModOriginalCLE);
        ModOriginalCLE.Reset();
        ModOriginalCLE.LockTable(true);//SRBC-377
        if ModOriginalCLE.get(CLE."Entry No.") then begin
            ModOriginalCLE.Validate("Payment Status", ModOriginalCLE."Payment Status"::Adjustment);
            ModOriginalCLE.Modify;
        end;
        //SRBC-276 END
        ModReverseCLE.Reset();
        ModReverseCLE.LockTable(true);//SRBC-377
        ModReverseCLE.SetRange("Reversed Entry No.", CLE."Entry No.");
        ModReverseCLE.FindFirst();
        if EditPayment_iBln then
            ModReverseCLE."Edit Payment" := true;
        if DeletePayment_iBln then
            ModReverseCLE."Delete Payment" := true;
        ModReverseCLE.Validate("Transaction Type", ModReverseCLE."Transaction Type"::Adjustment);//SRBC-428
        ModReverseCLE."Payment Status" := ModReverseCLE."Payment Status"::Adjustment;
        ModReverseCLE.Modify();
        //SRBC-301 Start
        UpdateFindEntries(ModReverseCLE);//SRBC-301
        //SRBC-301 End
        ReturnValue := 'Success';
        //SRBC-276 START
        //Updating Custom CLE runnning balance to 0 for New reversal Entry.
        ReverseCustomCLE.LockTable(true);//SRBC-377
        if ReverseCustomCLE.Get(ModReverseCLE."Entry No.") then begin
            ReverseCustomCLE."Running Balance" := 0;
            ReverseCustomCLE.Modify(true);
        end;
        SICU.SkipCLEPostingDate(false);//SRBC-301
        //SRBC-276 END
    end;

    procedure AutoReverseCLETransactions(EntryNo: Integer; EditCharge_iBln: Boolean; DeleteCharge_iBln: Boolean) ReturnValue: Text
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
        CustomCustomerLedgerEntry: Record "Custom CustLed Entry";  //SRBC-276
        ReverseCustomCLE: Record "Custom CustLed Entry";  //SRBC-276
        CheckNSFEpayReverse: Codeunit "Check NSF & Epay Reverse";//SRBC-301
        SICU: Codeunit "Single Instance Mgt.";//SRBC-301
        CLE_lRec: Record "Cust. Ledger Entry";//SRBC-377
    begin
        if EntryNo = 0 then
            exit('Entry No Input Parameter is Blank');
        if EditCharge_iBln and DeleteCharge_iBln then
            exit('Both Edit and Delete Charge cannot be TRUE ');
        if NOT (EditCharge_iBln) and NOT (DeleteCharge_iBln) then
            exit('Both Edit and Delete Payment cannot be FALSE ');
        CLE.get(EntryNo);
        //SRBC-248
        SICU.SkipCLEPostingDate(true);//SRBC-301
        ApplicationEntryNo := CustEntryApplyPostedEntries.FindLastApplEntry(CLE."Entry No."); //Nishant
        if ApplicationEntryNo <> 0 then
            IsApplied_gBln := true;
        if IsApplied_gBln then
            UnapplyEntries.OnBeforeUnApplyValidation(CLE."Entry No.", false);
        SingleInstanceMgt.MultipleUnApply(false);
        SingleInstanceMgt.ClearAppliedEntryNo();
        Commit();
        //SRBC-248

        //SRBC-276 START
        //Updating CLE Boolean before Reversal.
        ModOriginalCLE.Reset();
        ModOriginalCLE.LockTable(true);//SRBC-377
        ModOriginalCLE.GET(CLE."Entry No.");
        if EditCharge_iBln then
            ModOriginalCLE."Edit Charge" := true;
        if DeleteCharge_iBln then
            ModOriginalCLE."Delete Charge" := true;
        ModOriginalCLE.Validate("Transaction Type", ModOriginalCLE."Transaction Type"::Adjustment);//SRBC-428
        ModOriginalCLE."Payment Status" := ModOriginalCLE."Payment Status"::Adjustment;
        ModOriginalCLE.Modify();
        //SRBC-276 END
        CLE_lRec.Reset();//SRBC-377
        CLE_lRec.get(CLE."Entry No.");//SRBC-377
        ReversePaymentRecJournal.ErrorIfEntryIsNotReversable(CLE_lRec);//SRBC-377
        ReversalEntry.SetHideWarningDialogs;
        ReversalEntry.ReverseTransaction(CLE_lRec."Transaction No.");//SRBC-377
        CheckNSFEpayReverse.ReverseTransaction(CLE_lRec);//SRBC-301 //SRBC-377

        //SRBC-276 START
        //Updating Custom CLE runnning balance to 0 for Original reversal Entry.
        CustomCustomerLedgerEntry.Reset();
        CustomCustomerLedgerEntry.LockTable(true);//SRBC-377
        if CustomCustomerLedgerEntry.Get(ModOriginalCLE."Entry No.") then begin
            CustomCustomerLedgerEntry."Running Balance" := 0;
            CustomCustomerLedgerEntry.Modify(true);
        end;
        //If entry is reversed from ledger functions make payment status = Adjustment
        Clear(ModOriginalCLE);
        ModOriginalCLE.Reset();
        ModOriginalCLE.LockTable(true);//SRBC-377
        if ModOriginalCLE.get(CLE."Entry No.") then begin
            ModOriginalCLE.Validate("Payment Status", ModOriginalCLE."Payment Status"::Adjustment);
            ModOriginalCLE.Modify;
        end;
        //SRBC-276 END
        ModReverseCLE.Reset();
        ModReverseCLE.LockTable(true);//SRBC-377
        ModReverseCLE.SetRange("Reversed Entry No.", CLE."Entry No.");
        ModReverseCLE.FindFirst();
        if EditCharge_iBln then
            ModReverseCLE."Edit Charge" := true;
        if DeleteCharge_iBln then
            ModReverseCLE."Delete Charge" := true;
        ModReverseCLE.Validate("Transaction Type", ModReverseCLE."Transaction Type"::Adjustment);//SRBC-428
        ModReverseCLE."Payment Status" := ModReverseCLE."Payment Status"::Adjustment;
        ModReverseCLE.Modify();
        UpdateFindEntries(ModReverseCLE);//SRBC-301
        ReturnValue := 'Success';
        ReverseCustomCLE.Reset();
        ReverseCustomCLE.LockTable(true);//SRBC-377
        //SRBC-276 START
        //Updating Custom CLE runnning balance to 0 for New reversal Entry.
        if ReverseCustomCLE.Get(ModReverseCLE."Entry No.") then begin
            ReverseCustomCLE."Running Balance" := 0;
            ReverseCustomCLE.Modify(true);
        end;
        SICU.SkipCLEPostingDate(false);//SRBC-301
        //SRBC-276 END
    end;


    /// <summary>
    /// OpenOnedriveLink.
    /// </summary>
    procedure OpenOnedriveLink()
    var
        DocServiceMgt: Codeunit "Document Service Management";
    begin
        Hyperlink(DocServiceMgt.GetMyBusinessCentralFilesLink());
    end;

    //procedure StudioTransferProcess(FromCustomeriCod: Code[20]; ToCustomeriCod: Code[20]) Returnvalue: Text - //SRBC-290 OLD
    procedure StudioTransferProcess(jsonPayload: Text) Returnvalue: Text //SRBC-290 - NEW
    var
        myInt: Integer;
        CustomerFromRec: Record Customer;
        CustomerToRec: Record Customer;
        CLERec: Record "Cust. Ledger Entry";
        GJLine: Record "Gen. Journal Line";
        TempGJLine: Record "Gen. Journal Line" temporary;
        MarkGenJnlLine: Record "Gen. Journal Line";
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        Lineno: Integer;
        SalonRepubliSetup: Record "Salon Republic Setup";
        GJLineRec: Record "Gen. Journal Line";
        //SRBC-290
        fromCustomer: Text;
        ToCustomer: Text;
        //SRBC-290
        TotalFromCustAmount: Decimal;
        CLERec2: Record "Cust. Ledger Entry";
        //Start - AM - BC26 - 12092025 - Codeunit 'NoSeriesManagement' is marked for removal.
        // NoSeriesMgt: Codeunit NoSeriesManagement;
        NoSeries_lCdu: Codeunit "No. Series";
        //End - AM - BC26 - 12092025 
        GenJnlBatch: Record "Gen. Journal Batch";
        NextDocNo: Code[20];
        license: Guid;
        //SRBC-290
        JsonObject: JsonObject;
        ReturnJsonObject: JsonObject;
        JsonTokenType: JsonToken;
        JsonTokenValue: JsonToken;
        JsonText: Text[2000];
        fromCustomer_gCod: Code[20];
        toCustomer_gCod: Code[20];
        fromAccLedgerGUID: Guid;
        toAccLedgerGUID: Guid;
        fromAccLedgerID: Text;
        toAccLedgerID: Text;
        //SRBC-290
        GenJnlBatchPostErrorHandling: Codeunit "Gen Batch Post Error Handling";//SRBC-388
        IsHandled: Boolean;//SRBC-388
        APILogmanagement: Codeunit "API Log Management";//SRBC -412
        NullGuid: Guid; //SRBC- 412
        LogEntryNo: Integer;//SRBC-535
        //SRBC-534 Start
        PostResult: Dictionary of [Integer, Text];
        PostErrorText: Text;
        AutoPostErrorMsg: Text;
        //SRBC-534 End

        //SRBC-544 Start
        Posted_lBol: Boolean;
        LogResponseTxt: Text;
    //SRBC-544 End
    begin
        //SRBC-534 Start
        PostErrorText := '';
        AutoPostErrorMsg := '';
        //SRBC-534 End
        // APILogmanagement.InsertLogs(jsonPayload, 'StudioTransferProcess', '', 0);//SRBC-412 AM 04062026 //SRBC-535
        APILogmanagement.InsertLogs(jsonPayload, 'StudioTransferProcess', '', 0, LogEntryNo);//SRBC-535
        TotalFromCustAmount := 0;
        TempGJLine.Reset();
        SalonRepubliSetup.Get();
        SalonRepubliSetup.TestField("Studio Transfer Template");
        SalonRepubliSetup.TestField("Studio Transfer Batch");
        //SRBC-290
        if not JsonObject.ReadFrom(jsonPayload) then
            exit('Invalid JSON format.');

        JsonObject.Get('fromCustomer', JsonTokenType);
        fromCustomer := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(fromCustomer_gCod, fromCustomer);
        if fromCustomer = '' then
            exit('From Customer No. cannot be blank');

        JsonObject.Get('toCustomer', JsonTokenType);
        ToCustomer := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(toCustomer_gCod, ToCustomer);
        if ToCustomer = '' then
            exit('To Customer No. cannot be blank');

        JsonObject.Get('fromaccountledgerID', JsonTokenType);
        fromAccLedgerID := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(fromAccLedgerGUID, fromAccLedgerID);
        if fromAccLedgerID = '' then
            exit('From Acc Ledger ID cannot be blank');

        JsonObject.Get('toaccountledgerID', JsonTokenType);
        toAccLedgerID := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(toAccLedgerGUID, toAccLedgerID);
        if toAccLedgerID = '' then
            exit('To Acc Ledger ID cannot be blank');
        //SRBC-290
        CustomerFromRec.get(fromCustomer_gCod); //SRBC-290
        CustomerToRec.get(toCustomer_gCod); //SRBC-290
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
                    GJLine.Validate("Account Ledger GUID CRM", fromAccLedgerGUID); //SRBC-290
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
                    GJLine.Validate("Account Ledger GUID CRM", toAccLedgerGUID); //SRBC-290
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
                    //Start - AM - BC26 - 12092025 Method 'GetNextNo' is marked for removal.
                    // NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);
                    NextDocNo := NoSeries_lCdu.GetNextNo(GenJnlBatch."No. Series", Today);
                    //End - AM - BC26 - 12092025 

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

                    //SRBC-365
                    if TotalFromCustAmount > 0 then begin
                        GJLine.Validate("Document Type", GJLine."Document Type"::"Credit Memo");
                        GJLine.Validate("Charge Payment Type", SalonRepubliSetup."Balance Transfer CR");
                    end else begin
                        GJLine.Validate("Document Type", GJLine."Document Type"::Invoice);
                        GJLine.Validate("Charge Payment Type", SalonRepubliSetup."Balance Transfer DR");
                    end;
                    //SRBC-365

                    //SRBC-290
                    GJLine.VALIDATE("Document No.", (NextDocNo));
                    GJLine.VALIDATE("Account Type", GJLine."Account Type"::Customer);
                    GJLine.Validate("Account No.", CustomerFromRec."No.");
                    GJLine.Validate("Bal. Account Type", GJLine."Bal. Account Type"::"G/L Account");
                    GJLine.Validate("Bal. Account No.", SalonRepubliSetup."Studio Transfer Bal. Account");
                    GJLine.Validate("Shortcut Dimension 1 Code", CustomerFromRec."Global Dimension 1 Code");
                    GJLine.Validate("Shortcut Dimension 2 Code", CustomerFromRec."Global Dimension 2 Code");
                    GJLine.Validate(Description, 'BALANCE TRANSFER' + '' + AmtLbl + ' ' + Format(Round(TotalFromCustAmount, 0.01, '=')));
                    //GJLine.Validate("External Document No.", CLERec."External Document No.");
                    //Evaluate(license, CustomerFromRec."CRM Contact ID");
                    // GJLine.Validate(License, license);
                    GJLine.Validate(Amount, (TotalFromCustAmount * -1));
                    GJLine.Validate("Posting Date", Today);
                    // GJLine.Validate("Applies-to Doc. Type", CLERec."Document Type");
                    // GJLine.Validate("Applies-to Doc. No.", CLERec."Document No.");
                    //GJLine.Validate("Charge Payment Type", SalonRepubliSetup."Balance Transfer CR");  //Credit //SRBC-290 //SRBC-365
                    //GJLine.Validate("Transaction Type CRM", CLERec."Transaction Type"); //SRBC-290 //SRBC-365
                    GJLine.Validate("Account Ledger GUID CRM", fromAccLedgerGUID); //SRBC-290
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

                    //SRBC-365
                    if TotalFromCustAmount > 0 then begin
                        GJLine.Validate("Document Type", GJLine."Document Type"::Invoice); //SRBC-365
                        GJLine.Validate("Charge Payment Type", SalonRepubliSetup."Balance Transfer DR");
                    end else begin
                        GJLine.Validate("Document Type", GJLine."Document Type"::"Credit Memo");
                        GJLine.Validate("Charge Payment Type", SalonRepubliSetup."Balance Transfer CR");
                    end;
                    //SRBC-365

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
                    //GJLine.Validate("Charge Payment Type", SalonRepubliSetup."Balance Transfer DR");  //Debit //SRBC-290 //SRBC-365
                    //GJLine.Validate("Transaction Type CRM", CLERec."Transaction Type"); //SRBC-290
                    GJLine.Validate("Account Ledger GUID CRM", toAccLedgerGUID); //SRBC-290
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
        if SalonRepubliSetup."Auto Post Studio Transfer" then begin
            if TempGJLine.FindSet() then begin
                Commit();
                //SRBC-290
                //SRBC-388 Start
                Clear(GenJnlBatch);
                if GenJnlBatch.Get(GJLine."Journal Template Name", GJLine."Journal Batch Name") then begin
                    if GenJnlBatch."Skip Error lines" then begin
                        //SRBC-534 Start
                        PostResult := GenJnlBatchPostErrorHandling.PostGenJnlBatch(GJLine, IsHandled, GenJnlPostBatch);
                        if PostResult.ContainsKey(1) and (PostResult.Get(1) = 'true') then
                            PostErrorText := PostResult.Get(2)
                        else begin
                            //SRBC-534 End
                            Returnvalue := 'Studio Transfer Posted Succesfully'; //SRBC-412 NT 03062026
                            Posted_lBol := true;//SRBC-544
                        end;
                    end
                    else
                        if not GenJnlPostBatch.RUN(GJLine) then begin
                            //SRBC-534 Start
                            PostErrorText := GetLastErrorText();
                            // IF GuiAllowed then
                            //     Message(GetLastErrorText())
                            // else
                            //     Returnvalue := GetLastErrorText();
                            //SRBC-534 End
                        end else begin
                            Returnvalue := 'Studio Transfer Posted Succesfully';
                            Posted_lBol := true;//SRBC-544
                        end;
                end;
                //SRBC-388 End  
                //SRBC-290
            end;
            //SRBC-534 Start
        end else
            if TempGJLine.FindFirst() then
                AutoPostErrorMsg := 'Auto Post Studio Transfer is disabled. Journal lines have been deleted.';
        //SRBC-534 End
        //SRBC-412 Start AM 04062026 
        // APILogmanagement.InsertLogs(jsonPayload, 'StudioTransferProcess', Returnvalue, 0);//SRBC-412
        // APILogmanagement.UpdateAPILog('StudioTransferProcess', Returnvalue, 0);//SRBC-535
        //SRBC-544 Start
        // APILogmanagement.UpdateAPILog('StudioTransferProcess', Returnvalue, 0, LogEntryNo);//SRBC-535
        //SRBC-412 End AM 04062026 
        LogResponseTxt := Returnvalue; // short text for the API log
        if Posted_lBol then
            Returnvalue := BuildStudioTransferReturn(fromCustomer_gCod, toCustomer_gCod, Today, '200, Studio Transfer Posted Successfully'); // full JSON to CRM
        APILogmanagement.UpdateAPILog('StudioTransferProcess', CopyStr(LogResponseTxt, 1, 1024), 0, LogEntryNo);
        //SRBC-544 End

        //SRBC-534 Start
        if AutoPostErrorMsg <> '' then begin
            DeleteCreatedJournalLines(TempGJLine);
            APILogmanagement.UpdateAPILogErrorMsg('StudioTransferProcess', AutoPostErrorMsg, LogEntryNo);
            Commit();
            Error(AutoPostErrorMsg);
        end;
        if PostErrorText <> '' then begin
            DeleteCreatedJournalLines(TempGJLine);
            APILogmanagement.UpdateAPILogErrorMsg('StudioTransferProcess', PostErrorText, LogEntryNo);
            Commit();
            Error(PostErrorText);
        end;
        //SRBC-534 End
    end;

    procedure ApplyEntryForNewPayment(jsonPayload: Text) ReturnValue: Text
    //Edit Payment - Delete Payment New Payment
    var
        APILogmanagement: Codeunit "API Log Management";//SRBC-412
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
        AccountLedgerCLE_Bool: Boolean;//SRBC-412 16062026
        ConvFeeLedgerCLE_Bool: Boolean;//SRBC-412 16062026
        TempBuffer: Record "Temp Buffer";//SRBC-412
        //SRBC-497 Start
        UnApplyDeleteTransactions: Codeunit "UnApply Entries";
        CleanupCLE: Record "Cust. Ledger Entry";
        PaymentJournalCreated: Boolean;
        PaymentPosted: Boolean;
        ConvJournalCreated: Boolean;
        ConvPosted: Boolean;
        //SRBC-497 End
        LogEntryNo: Integer;//SRBC-535
        CustomerLedgerEntry: Record "Cust. Ledger Entry";//SRBC-557
        //SRBC-534 Start
        PaymentErrorMsg: Text;
        ConvFeeErrorMsg: Text;
        AutoPostErrorMsg: Text;
        FinalErrorMsg: Text;
        //SRBC-534 End

        //SRBC-544 Start
        StatusTok: JsonToken;
        StatusCodeTxt: Text;
        ConvFeeExpected: Boolean;
        ResponseReady: Boolean;
    //SRBC-544 End
    begin
        // APILogmanagement.InsertLogs(jsonPayload, 'ApplyEntryForNewPayment', '', 0); //SRBC-412 AM 04062026 //SRBC-535
        APILogmanagement.InsertLogs(jsonPayload, 'ApplyEntryForNewPayment', '', 0, LogEntryNo); //SRBC-412 AM 04062026 //SRBC-535
        Clear(CLE_lRec);
        Clear(CLE_lRec1);
        Clear(AccountLedgerCLE_Bool);//SRBC-497
        Clear(ConvFeeLedgerCLE_Bool);//SRBC-497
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
        if not JsonObject.ReadFrom(jsonPayload) then
            exit('Invalid JSON format.');

        JsonObject.Get('accountType', JsonTokenType);
        AccountType := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(AccountTypeEnum, AccountType);
        if AccountType = '' then
            exit('Account Type cannot be blank');

        JsonObject.Get('accountNo', JsonTokenType);
        AccountNo := DelChr(Format(JsonTokenType), '<>', '"');
        Customer_Rec.reset;
        if not Customer_Rec.get(AccountNo) then
            exit('Customer does not exist.');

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
            exit('Bal Account Type cannot be blank');

        JsonObject.Get('balaccountNo', JsonTokenType);
        BalAccNo := DelChr(Format(JsonTokenType), '<>', '"');
        if BalAccNo = '' then
            exit('Bal Account No cannot be blank');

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

        //SRBC-557 Start
        CustomerLedgerEntry.Reset();
        CustomerLedgerEntry.SetRange("CRM AccountLedger ID", accountledgerGUID);
        if CustomerLedgerEntry.FindFirst() then
            Error('Account ledger GUID ' + Format(accountledgerGUID) + 'is already exist in Account Ledger table');
        if not IsNullGuid(ConFeeaccountledgerGUID) then begin
            CustomerLedgerEntry.Reset();
            CustomerLedgerEntry.SetRange("CRM AccountLedger ID", ConFeeaccountledgerGUID);
            if CustomerLedgerEntry.FindFirst() then
                Error('Con Fee Account Ledger GUID ' + Format(ConFeeaccountledgerGUID) + ' is already exist in Account Ledger table');
        end;
        //SRBC-557 End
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
        //SRBC-455 Start
        if Charge_Payment_TypeCod = 'E-PAYMENT' then
            GJLine.Validate("Banking Account Info", bankingAccountInfoGUID);  //CRM //SRBC-226
        //SRBC-455 End
        GJLine.Validate("Account Ledger GUID CRM", accountledgerGUID); //SRBC-290
        if Charge_Payment_TypeCod <> '' then begin
            //SRBC-461 Start
            if Charge_Payment_TypeCod = 'DOCUSIGN' then
                GJLine.Validate("Charge Payment Type", 'DOCUSIGN CREDIT/DEBIT')
            else
                GJLine.Validate("Charge Payment Type", Charge_Payment_TypeCod);
            // GJLine.Validate("Charge Payment Type", Charge_Payment_TypeCod);
            //SRBC-461 End
            GJLine.Validate("Payment Method Code", Charge_Payment_TypeCod);
        end;
        if not isnullguid(Licenseguid) then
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
        CashReceiptJournal_Dict.Add(1, 'true');//SRBC-362 05052026
        //SRBC-412 03032026 START
        TempBuffer.Reset();
        TempBuffer.DeleteAll();
        TempBuffer.Init();
        TempBuffer."Line No." := 10000;
        TempBuffer."Document No." := 'PAYMENT';
        TempBuffer."Posting Date" := GJLine."Posting Date";
        TempBuffer."Location Code" := GJLine."Account No.";
        TempBuffer.Amount := GJLine.Amount;
        TempBuffer."Account Name" := GJLine."Payment Method Code";
        TempBuffer.Name := GJLine."Charge Payment Type";
        TempBuffer.Insert();
        //SRBC-412 03032026 END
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
            // CashReceiptJournal_Dict.Add(1, 'true');//SRBC-362 05052026
            // ReturnValue := 'Status Code:200/Cash Receipt Journal - Created Successfully';
            // ReturnValue := SICU.ReturnMsg('', 'Cash Rcpt. Journals Created');//SRBC-362
            // ReturnValue := 'Cash Rcpt. Journals Created';
            //Create Invoice Line for CONV. FEE for EPAYMENT - START
            //SRBC-185
            TempGJConvFeeLine.Reset();
            TempGJConvFeeLine.DeleteAll();
            //SRBC-412 16062026 Start
            if (Charge_Payment_TypeCod = 'E-PAYMENT') AND (ConvenienceFeeDec > 0) AND not IsNullGuid(ConFeeaccountledgerGUID) then begin
                //SRBC-290
                // if ConFeeaccountledgerID = '' then
                //     Error('Con. Fee Account Ledger GUID cannot be left blank.');
                // //SRBC-290
                //SRBC-412 16062026 End
                SalonRepubliSetup.TestField("Epay Conv. Fee Template");
                SalonRepubliSetup.TestField("Epay Conv. Fee Batch");
                //SalonRepubliSetup.TestField("Convenience Fee");
                SourceCOdeSetup_rec.TestField("Sales Journal");

                GenJnlBatch.Get(SalonRepubliSetup."Epay Conv. Fee Template", SalonRepubliSetup."Epay Conv. Fee Batch");
                //Start - AM - BC26 - 12092025 Method 'GetNextNo' is marked for removal.
                // NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);
                NextDocNo := NoSeries_lCdu.GetNextNo(GenJnlBatch."No. Series", Today);
                //End - AM - BC26 - 12092025 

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
                if not IsNullGuid(Licenseguid) then
                    InsertConvFeeGJLine.License := Licenseguid;
                InsertConvFeeGJLine."External Document No." := External_DocumentCod;
                InsertConvFeeGJLine.Validate(Amount, ConvenienceFeeDec);
                InsertConvFeeGJLine.INSERT(true);
                //SRBC-412 03032026 START
                TempBuffer.Init();
                TempBuffer."Document No." := 'INVOICE';
                TempBuffer."Line No." := 20000;
                TempBuffer."Posting Date" := InsertConvFeeGJLine."Posting Date";
                TempBuffer."Location Code" := InsertConvFeeGJLine."Account No.";
                TempBuffer.Amount := InsertConvFeeGJLine.Amount;
                TempBuffer."Account Name" := InsertConvFeeGJLine."Payment Method Code";
                TempBuffer.Name := InsertConvFeeGJLine."Charge Payment Type";
                TempBuffer.Insert();
                //SRBC-412 03032026 END
                //insert in temp
                TempGJConvFeeLine.Init();
                TempGJConvFeeLine.TransferFields(InsertConvFeeGJLine);
                TempGJConvFeeLine.Insert();
                //Post CONV FEE 
                SalesJournal_Dict.Add(1, 'true');//SRBC-362
                // ReturnValue := SICU.ReturnMsg('Conv Fee Invoice Created', '');//SRBC-362
                // ReturnValue := 'Conv Fee Invoice Created';//SRBC-362
                // ReturnValue := 'Status Code:200/Sales Journal - Created Successfully/Cash Receipt Journal - Created Successfully';
                if SalonRepubliSetup."Auto Post New Payment" then begin//convience fee post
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
                                        SalesJournal_Dict.Add(2, 'false');//SRBC-362 //False for Success
                                        // ReturnValue := _SalesGenJnlPost.Get(2)//SRBC-362
                                        ConvFeeErrorMsg := APILogmanagement.BuildJournalErrorTxt(InsertConvFeeGJLine."Journal Template Name", InsertConvFeeGJLine."Journal Batch Name", _SalesGenJnlPost.Get(2)) //SRBC-509
                                    end else begin//SRBC-362
                                        SalesJournal_Dict.Add(2, 'true');//SRBC-362 //True for Error
                                        // ReturnValue := 'Conv. Fee Posted';//SRBC-362
                                    end;//SRBC-362
                            end else begin
                                if not GenJnlPostBatch.RUN(InsertConvFeeGJLine) then begin
                                    //SRBC-534 Start
                                    ConvFeeErrorMsg := APILogmanagement.BuildJournalErrorTxt(InsertConvFeeGJLine."Journal Template Name", InsertConvFeeGJLine."Journal Batch Name", GetLastErrorText());
                                    // IF GuiAllowed then
                                    //     Message(GetLastErrorText());
                                    //SRBC-534 End
                                    SalesJournal_Dict.Add(2, 'false');//False for Success
                                end else
                                    SalesJournal_Dict.Add(2, 'true');//True for Error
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
            if SalonRepubliSetup."Auto Post New Payment" then begin//Payment Post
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
                                    PaymentErrorMsg := APILogmanagement.BuildJournalErrorTxt(GJLine."Journal Template Name", GJLine."Journal Batch Name", _CashRcptGenJnlPost.Get(2)) //SRBC-509
                                    //ReturnValue := _CashRcptGenJnlPost.Get(2)
                                end else begin//SRBC-362
                                    CashReceiptJournal_Dict.Add(2, 'true');
                                    // ReturnValue := 'New Payment Entries Posted';//SRBC-362
                                end;//SRBC-362
                        end else begin
                            //SRBC-290
                            if not GenJnlPostBatch.RUN(GJLine) then begin
                                //SRBC-534 Start
                                PaymentErrorMsg := APILogmanagement.BuildJournalErrorTxt(GJLine."Journal Template Name", GJLine."Journal Batch Name", GetLastErrorText());
                                // IF GuiAllowed then
                                //     Message(GetLastErrorText());
                                //SRBC-534 End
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
            AccountLedgerCLE_Bool := false;//SRBC-497
            ConvFeeLedgerCLE_Bool := false;//SRBC-497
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
                        //SRBC-412 16062026 Start
                        if not IsNullGuid(accountledgerID) then begin
                            AccountLedgerCLE_Bool := false;
                            CLE_lRec.Reset();
                            CLE_lRec.SetRange("CRM AccountLedger ID", accountledgerID);
                            if CLE_lRec.FindFirst() then
                                AccountLedgerCLE_Bool := true;
                        end;
                        if AccountLedgerCLE_Bool then begin
                            //SRBC-412 16062026 End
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
                    JsonObj.Add('Status Code', '403, Convenience Fee Journal Failed to Create and Payment Journal Created Successfully');//First Conv<>0,ChargePaymentType-Check,LedgerID<>0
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
                        //SRBC-412 16062026 Start
                        if not IsNullGuid(accountledgerID) then begin
                            CLE_lRec.Reset();
                            CLE_lRec.SetRange("CRM AccountLedger ID", accountledgerID);
                            if CLE_lRec.FindFirst() then
                                AccountLedgerCLE_Bool := true;
                        end;
                        if not IsNullGuid(ConFeeaccountledgerGUID) then begin
                            CLE_lRec1.Reset();
                            CLE_lRec1.SetRange("CRM AccountLedger ID", ConFeeaccountledgerGUID);
                            if CLE_lRec1.FindFirst() then
                                ConvFeeLedgerCLE_Bool := true;
                        end;
                        // if CLE_lRec1.FindFirst() and CLE_lRec.FindFirst() then begin
                        if AccountLedgerCLE_Bool and ConvFeeLedgerCLE_Bool then begin
                            Clear(JsonObj);
                            JsonObj.Add('Status Code', '202, Convenience Fee and Payment Journal Posted Successfully');
                        end else begin
                            // if (not CLE_lRec1.FindFirst()) and (not CLE_lRec.FindFirst()) then begin
                            if (not ConvFeeLedgerCLE_Bool) and (not AccountLedgerCLE_Bool) then begin
                                Clear(JsonObj);
                                JsonObj.Add('Status Code', '406, Convenience Fee and Payment Journal Failed to Post');
                            end else begin
                                // if (CLE_lRec1.FindFirst()) and (not CLE_lRec.FindFirst()) then begin
                                if (ConvFeeLedgerCLE_Bool) and (not AccountLedgerCLE_Bool) then begin
                                    Clear(JsonObj);
                                    JsonObj.Add('Status Code', '407, Convenience Fee Journal Posted Successfully and Payment Journal Failed to Post');
                                end else begin
                                    // if (not CLE_lRec1.FindFirst()) and (CLE_lRec.FindFirst()) then begin
                                    if (not ConvFeeLedgerCLE_Bool) and (AccountLedgerCLE_Bool) then begin
                                        Clear(JsonObj);
                                        JsonObj.Add('Status Code', '408, Convenience Fee Journal Failed to Post and Payment Journal Posted Successfully');
                                    end;
                                    //SRBC-412 16062026 End
                                end;
                            end;
                        end;
                    end;
                end else begin
                    if (not SalesJournal_Dict.ContainsKey(1)) and (CashReceiptJournalTxt = 'true') then begin
                        if SalonRepubliSetup."Auto Post New Payment" then begin
                            //SRBC-412 16062026 Start
                            if not IsNullGuid(accountledgerID) then begin
                                CLE_lRec.Reset();
                                CLE_lRec.SetRange("CRM AccountLedger ID", accountledgerID);
                                if CLE_lRec.FindFirst() then
                                    AccountLedgerCLE_Bool := true;
                            end;
                            if not IsNullGuid(ConFeeaccountledgerGUID) then begin
                                CLE_lRec1.Reset();
                                CLE_lRec1.SetRange("CRM AccountLedger ID", ConFeeaccountledgerGUID);
                                if CLE_lRec1.FindFirst() then
                                    ConvFeeLedgerCLE_Bool := true;
                            end;
                            // if CLE_lRec1.FindFirst() and CLE_lRec.FindFirst() then begin
                            if AccountLedgerCLE_Bool and ConvFeeLedgerCLE_Bool then begin
                                Clear(JsonObj);
                                // JsonObj.Add('Status Code', '202, Convenience Fee and Payment Journal Posted Successfully');
                                JsonObj.Add('Status Code', '202, Convenience Fee Journal Failed to Create and Payment Journal Posted Successfully');//First Conv<>0,ChargePaymentType-Check,LedgerID<>0
                            end else begin
                                // if (not CLE_lRec1.FindFirst()) and (not CLE_lRec.FindFirst()) then begin
                                if (not ConvFeeLedgerCLE_Bool) and (not AccountLedgerCLE_Bool) then begin
                                    Clear(JsonObj);
                                    JsonObj.Add('Status Code', '406, Convenience Fee and Payment Journal Failed to Post');
                                end else begin
                                    // if (CLE_lRec1.FindFirst()) and (not CLE_lRec.FindFirst()) then begin
                                    if (ConvFeeLedgerCLE_Bool) and (not AccountLedgerCLE_Bool) then begin
                                        Clear(JsonObj);
                                        JsonObj.Add('Status Code', '407, Convenience Fee Journal Posted Successfully and Payment Journal Failed to Post');
                                    end else begin
                                        // if (not CLE_lRec1.FindFirst()) and (CLE_lRec.FindFirst()) then begin
                                        if (not ConvFeeLedgerCLE_Bool) and (AccountLedgerCLE_Bool) then begin
                                            Clear(JsonObj);
                                            JsonObj.Add('Status Code', '408, Convenience Fee Journal Failed to Post and Payment Journal Posted Successfully');
                                        end;
                                        //SRBC-412 16062026 End
                                    end;
                                end;
                            end;
                        end;
                    end else begin
                        if (not SalesJournal_Dict.ContainsKey(1)) and (CashReceiptJournalTxt = 'false') then begin
                            if SalonRepubliSetup."Auto Post New Payment" then begin
                                //SRBC-412 16062026 Start
                                if not IsNullGuid(accountledgerID) then begin
                                    CLE_lRec.Reset();
                                    CLE_lRec.SetRange("CRM AccountLedger ID", accountledgerID);
                                    if CLE_lRec.FindFirst() then
                                        AccountLedgerCLE_Bool := true;
                                end;
                                if not IsNullGuid(ConFeeaccountledgerGUID) then begin
                                    CLE_lRec1.Reset();
                                    CLE_lRec1.SetRange("CRM AccountLedger ID", ConFeeaccountledgerGUID);
                                    if CLE_lRec1.FindFirst() then
                                        ConvFeeLedgerCLE_Bool := true;
                                end;
                                // if CLE_lRec1.FindFirst() and CLE_lRec.FindFirst() then begin
                                if AccountLedgerCLE_Bool and ConvFeeLedgerCLE_Bool then begin
                                    Clear(JsonObj);
                                    JsonObj.Add('Status Code', '202, Convenience Fee and Payment Journal Posted Successfully');
                                end else begin
                                    // if (not CLE_lRec1.FindFirst()) and (not CLE_lRec.FindFirst()) then begin
                                    if (not ConvFeeLedgerCLE_Bool) and (not AccountLedgerCLE_Bool) then begin
                                        Clear(JsonObj);
                                        JsonObj.Add('Status Code', '406, Convenience Fee and Payment Journal Failed to Post');
                                    end else begin
                                        // if (CLE_lRec1.FindFirst()) and (not CLE_lRec.FindFirst()) then begin
                                        if (ConvFeeLedgerCLE_Bool) and (not AccountLedgerCLE_Bool) then begin
                                            Clear(JsonObj);
                                            JsonObj.Add('Status Code', '407, Convenience Fee Journal Posted Successfully and Payment Journal Failed to Post');
                                        end else begin
                                            // if (not CLE_lRec1.FindFirst()) and (CLE_lRec.FindFirst()) then begin
                                            if (not ConvFeeLedgerCLE_Bool) and (AccountLedgerCLE_Bool) then begin
                                                Clear(JsonObj);
                                                JsonObj.Add('Status Code', '408, Convenience Fee Journal Failed to Post and Payment Journal Posted Successfully');
                                            end;
                                            //SRBC-412 16062026 End
                                        end;
                                    end;
                                end;
                            end;
                        end else begin
                            if (SalesJournal_Dict.ContainsKey(1)) and (CashReceiptJournalTxt = 'false') then begin
                                if SalonRepubliSetup."Auto Post New Payment" then begin
                                    //SRBC-412 16062026 Start
                                    if not IsNullGuid(accountledgerID) then begin
                                        CLE_lRec.Reset();
                                        CLE_lRec.SetRange("CRM AccountLedger ID", accountledgerID);
                                        if CLE_lRec.FindFirst() then
                                            AccountLedgerCLE_Bool := true;
                                    end;
                                    if not IsNullGuid(ConFeeaccountledgerGUID) then begin
                                        CLE_lRec1.Reset();
                                        CLE_lRec1.SetRange("CRM AccountLedger ID", ConFeeaccountledgerGUID);
                                        if CLE_lRec1.FindFirst() then
                                            ConvFeeLedgerCLE_Bool := true;
                                    end;
                                    // if CLE_lRec1.FindFirst() and CLE_lRec.FindFirst() then begin
                                    if AccountLedgerCLE_Bool and ConvFeeLedgerCLE_Bool then begin
                                        Clear(JsonObj);
                                        JsonObj.Add('Status Code', '202, Convenience Fee and Payment Journal Posted Successfully');
                                    end else begin
                                        // if (not CLE_lRec1.FindFirst()) and (not CLE_lRec.FindFirst()) then begin
                                        if (not ConvFeeLedgerCLE_Bool) and (not AccountLedgerCLE_Bool) then begin
                                            Clear(JsonObj);
                                            JsonObj.Add('Status Code', '406, Convenience Fee and Payment Journal Failed to Post');
                                        end else begin
                                            // if (CLE_lRec1.FindFirst()) and (not CLE_lRec.FindFirst()) then begin\
                                            if (ConvFeeLedgerCLE_Bool) and (not AccountLedgerCLE_Bool) then begin
                                                Clear(JsonObj);
                                                JsonObj.Add('Status Code', '407, Convenience Fee Journal Posted Successfully and Payment Journal Failed to Post');
                                            end else begin
                                                // if (not CLE_lRec1.FindFirst()) and (CLE_lRec.FindFirst()) then begin
                                                if (not ConvFeeLedgerCLE_Bool) and (AccountLedgerCLE_Bool) then begin
                                                    Clear(JsonObj);
                                                    JsonObj.Add('Status Code', '408, Convenience Fee Journal Failed to Post and Payment Journal Posted Successfully');
                                                end;
                                                //SRBC-412 16062026 End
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
            //SRBC-412 03032026 START - Commented previous logic and created new to return entry no in response and insert data in log details table.
            // //SRBC-412 START - API logs in ledger functions
            // if SalonRepubliSetup."Auto Post New Payment" and (CashReceiptJournalTxt = 'true') then begin
            //     CLE.Reset();
            //     // Find the posted entry by journal details since CRM AccountLedger ID will be populated after posting
            //     CLE.SetRange("Document Type", CLE."Document Type"::Payment);
            //     CLE.SetRange("Document No.", GJLine."Document No.");
            //     CLE.SetRange("Posting Date", GJLine."Posting Date");
            //     CLE.SetRange("Customer No.", GJLine."Account No.");
            //     //CLE.SetRange(Amount, GJLine.Amount);
            //     if CLE.FindFirst() then
            //         CLEEntryNo := CLE."Entry No."
            // end else
            //     CLEEntryNo := 0;

            // // Get Convenience Fee Entry No if applicable
            // if (ConvenienceFeeDec > 0) and (ConFeeaccountledgerGUID <> '00000000-0000-0000-0000-000000000000') then begin
            //     CLE.Reset();
            //     CLE.SetRange("Document Type", CLE."Document Type"::Invoice);
            //     CLE.SetRange("Document No.", InsertConvFeeGJLine."Document No.");
            //     CLE.SetRange("Posting Date", InsertConvFeeGJLine."Posting Date");
            //     CLE.SetRange("Customer No.", InsertConvFeeGJLine."Account No.");
            //     //CLE.SetRange(Amount, InsertConvFeeGJLine.Amount);
            //     if CLE.FindFirst() then
            //         ConvFeeEntryNo := CLE."Entry No."
            // end else
            //     ConvFeeEntryNo := 0;

            // JsonObj.Add('BC Entry No', Format(CLEEntryNo));
            // JsonObj.Add('Conv Fee Entry No', Format(ConvFeeEntryNo));
            // JsonObj.WriteTo(ReturnValue);

            // APILogmanagement.InsertLogs(jsonPayload, 'ApplyEntryForNewPayment', ReturnValue, CLEEntryNo);
            // //SRBC-412 END
            CLEEntryNo := 0;
            ConvFeeEntryNo := 0;
            if SalonRepubliSetup."Auto Post New Payment" and (CashReceiptJournalTxt = 'true') then begin
                TempBuffer.Reset();
                TempBuffer.SetRange("Document No.", 'PAYMENT');
                TempBuffer.SetRange("Line No.", 10000);
                if TempBuffer.FindFirst() then;
                CLE.Reset();
                CLE.SetCurrentKey("Entry No.");
                CLE.Ascending(false); // Get latest entry first
                CLE.SetRange("Document Type", CLE."Document Type"::Payment);
                CLE.SetRange("Customer No.", TempBuffer."Location Code");
                CLE.SetRange("Posting Date", TempBuffer."Posting Date");
                CLE.SetRange("Charge/Payment Type", TempBuffer.Name);
                CLE.SetRange("Payment Method Code", TempBuffer."Account Name");
                CLE.SetRange("CRM AccountLedger ID", accountledgerID); //SRBC-509 AM 12082026
                if CLE.FindFirst() then begin
                    CLE.CalcFields(Amount);
                    if CLE.Amount = TempBuffer.Amount then
                        CLEEntryNo := CLE."Entry No.";
                end;
            end;
            if SalonRepubliSetup."Auto Post New Payment" then begin //SRBC-509 
                if (ConvenienceFeeDec > 0) and not IsNullGuid(ConFeeaccountledgerGUID) then begin
                    TempBuffer.Reset();
                    TempBuffer.SetRange("Document No.", 'INVOICE');
                    TempBuffer.SetRange("Line No.", 20000);
                    if TempBuffer.FindFirst() then;
                    CLE.Reset();
                    CLE.SetCurrentKey("Entry No.");
                    CLE.Ascending(false);
                    CLE.SetRange("Document Type", CLE."Document Type"::Invoice);
                    CLE.SetRange("Customer No.", TempBuffer."Location Code");
                    CLE.SetRange("Posting Date", TempBuffer."Posting Date");
                    CLE.SetRange("Charge/Payment Type", TempBuffer.Name);
                    CLE.SetRange("Payment Method Code", TempBuffer."Account Name");
                    CLE.SetRange("CRM AccountLedger ID", ConFeeaccountledgerGUID); //SRBC-509 AM 12082026
                    if CLE.FindFirst() then begin
                        CLE.CalcFields(Amount);
                        if CLE.Amount = TempBuffer.Amount then
                            ConvFeeEntryNo := CLE."Entry No.";
                    end;
                end;
            end;
            JsonObj.Add('BC Entry No', CLEEntryNo);
            JsonObj.Add('Conv Fee Entry No', ConvFeeEntryNo);

            JsonObj.WriteTo(ReturnValue);
            // Log API
            //SRBC-412 Start AM 04062026 
            // APILogmanagement.InsertLogs(jsonPayload, 'ApplyEntryForNewPayment', ReturnValue, CLEEntryNo);
            //SRBC-534 Start
            if not SalonRepubliSetup."Auto Post New Payment" then
                AutoPostErrorMsg := 'Journal was created successfully but not posted because Auto Post New Payment is disabled.';
            FinalErrorMsg := PaymentErrorMsg + ConvFeeErrorMsg;
            if AutoPostErrorMsg <> '' then begin
                if FinalErrorMsg <> '' then
                    FinalErrorMsg += ' ';

                FinalErrorMsg += AutoPostErrorMsg;
            end;
            if FinalErrorMsg <> '' then
                //SRBC-509 Start
                // if (PaymentErrorMsg + ConvFeeErrorMsg) <> '' then
                // APILogmanagement.UpdateAPILogErrorMsg('ApplyEntryForNewPayment', (PaymentErrorMsg + ConvFeeErrorMsg));//SRBC-535
                APILogmanagement.UpdateAPILogErrorMsg('ApplyEntryForNewPayment', FinalErrorMsg, LogEntryNo);//SRBC-535

            //SRBC-509 End
            //SRBC-534 End
            // APILogmanagement.UpdateAPILog('ApplyEntryForNewPayment', ReturnValue, CLEEntryNo);
            APILogmanagement.UpdateAPILog('ApplyEntryForNewPayment', ReturnValue, CLEEntryNo, LogEntryNo);//SRBC-535
            //SRBC-412 End AM 04062026 
            //SRBC-412 03032026 END
            //SRBC-497 Start
            //PaymentJournalCreated := CashReceiptJournal_Dict.ContainsKey(1);
            PaymentJournalCreated := (CashReceiptJournalTxt = 'true');
            PaymentPosted := AccountLedgerCLE_Bool;
            ConvJournalCreated := SalesJournal_Dict.ContainsKey(1);
            ConvPosted := ConvFeeLedgerCLE_Bool;
            //SRBC-497 End
            //SRBC-544 Start
            StatusCodeTxt := '';
            if JsonObj.Get('Status Code', StatusTok) then
                StatusCodeTxt := StatusTok.AsValue().AsText();
            // build the new response only when everything expected is posted
            ConvFeeExpected := (Charge_Payment_TypeCod = 'E-PAYMENT') and (ConvenienceFeeDec > 0) and not IsNullGuid(ConFeeaccountledgerGUID);
            ResponseReady := (FinalErrorMsg = '') and (CLEEntryNo <> 0) and ((not ConvFeeExpected) or (ConvFeeEntryNo <> 0));
            if ResponseReady then
                ReturnValue := BuildReturnResponse(AccountNo, Postingndate, StatusCodeTxt);
            if (not ResponseReady) and (FinalErrorMsg <> '') then
                APILogmanagement.UpdateAPILogErrorMsg('ApplyEntryForNewPayment', FinalErrorMsg, LogEntryNo);
            //SRBC-544 End
            // HandleFailedNewPayment(accountledgerGUID, ConFeeaccountledgerGUID, PaymentJournalCreated, PaymentPosted, ConvJournalCreated, ConvPosted, ConvenienceFeeDec, CLEEntryNo, ConvFeeEntryNo, SalonRepubliSetup."Auto Post New Payment");//SRBC-497 //SRBC-534
            HandleFailedNewPayment(accountledgerGUID, ConFeeaccountledgerGUID, PaymentJournalCreated, PaymentPosted, ConvJournalCreated, ConvPosted, ConvenienceFeeDec, CLEEntryNo, ConvFeeEntryNo);//SRBC-534

            //SRBC-534 Start
            if FinalErrorMsg <> '' then begin
                Commit();
                Error(FinalErrorMsg);
            end;
            //SRBC-534 End
        end;
    end;
    // //SRBC-497
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post", OnBeforeGenJnlPostBatchRun, '', false, false)]
    // local procedure CU231_OnBeforeGenJnlPostBatchRun(var GenJnlLine: Record "Gen. Journal Line"; var IsHandled: Boolean; var GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch")
    // begin
    //     IsHandled := true;
    //     Error('Entry is not posted');
    // end;
    //SRBC-280 Start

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

    procedure MoveOutandTerminateAPI(jsonPayload: Text) ReturnValue: Text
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
        DifferenceAmount: Decimal;
        GJLine: Record "Gen. Journal Line";
        GJLineno: Integer;
        SalonRepubliSetup: Record "Salon Republic Setup";
        GJLineRec: Record "Gen. Journal Line";
        //Start - AM - BC26 - 12092025 - Codeunit 'NoSeriesManagement' is marked for removal.
        // NoSeriesMgt: Codeunit NoSeriesManagement;
        NoSeries_lCdu: Codeunit "No. Series";
        //End - AM - BC26 - 12092025 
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
        //SRBC-290
        accountledgerID: Text;
        accountledgerGUID: Guid;
        ConFeeaccountledgerID: Text;
        ConFeeaccountledgerGUID: Guid;
        //SRBC-290
        Agreement: Record Agreements;//SRBC-358
        GenJnlBatchPostErrorHandling: Codeunit "Gen Batch Post Error Handling";//SRBC-388
        IsHandled: Boolean;//SRBC-388
        APILogManagement: Codeunit "API Log Management";//SRBC-412
        nullguid: Guid;//SRBC-412
        LogEntryNo: Integer;//SRBC-535
        PostResult: Dictionary of [Integer, Text]; //SRBC-534
        PostErrorText: Text;//SRBC-534
        Posted_lBol: Boolean; //SRBC-544
        LogResponseTxt: Text; //SRBC-544
    begin
        // APILogManagement.InsertLogs(jsonPayload, 'MoveOutandTerminateAPI', '', 0);//SRBC-412 AM 04062026 //SRBC-535
        APILogManagement.InsertLogs(jsonPayload, 'MoveOutandTerminateAPI', '', 0, LogEntryNo);//SRBC-412 AM 04062026 //SRBC-535
        if not JsonObject.ReadFrom(jsonPayload) then
            exit('Invalid JSON format.');
        SalonRepubliSetup.Get(); //SRBC-286
        JsonObject.Get('agreementId', JsonTokenType);
        AgreementTxt := DelChr(Format(JsonTokenType), '<>', '"');
        if AgreementTxt <> '' then
            Evaluate(AgreementId, AgreementTxt);
        if AgreementTxt = '' then
            exit('Agreement Id cannot be blank');
        //SRBC-358 Start
        if Agreement.Get(AgreementId) then begin
            Agreement."MoveOutTerminate" := true;
            Agreement.Modify();
        end;
        //SRBC-358 End
        JsonObject.Get('accountNo', JsonTokenType);
        AccountNo := DelChr(Format(JsonTokenType), '<>', '"');
        Customer_Rec.reset;
        if not Customer_Rec.get(AccountNo) then
            exit('Customer does not exist.');
        JsonObject.Get('terminationDate', JsonTokenType);
        terminationDateTxt := DelChr(Format(JsonTokenType), '<>', '"');
        if terminationDateTxt <> '' then
            Evaluate(terminationDate, terminationDateTxt);

        JsonObject.Get('totalSecurityDeposit', JsonTokenType);
        totalSecurityDepositAmttxt := DelChr(Format(JsonTokenType), '<>', '"');
        if totalSecurityDepositAmttxt <> '' then
            Evaluate(totalSecurityDepositAmt, totalSecurityDepositAmttxt);
        if totalSecurityDepositAmttxt = '' then
            exit('totalSecurityDeposit amount cannot be blank');

        JsonObject.Get('constructDepositAmount', JsonTokenType);
        constructDepositAmounttxt := DelChr(Format(JsonTokenType), '<>', '"');
        if constructDepositAmounttxt <> '' then
            Evaluate(constructDepositAmount, constructDepositAmounttxt);
        if constructDepositAmounttxt = '' then
            exit('constructDeposit amount cannot be blank');

        JsonObject.Get('paintDepositAmount', JsonTokenType);
        paintDepositAmounttxt := DelChr(Format(JsonTokenType), '<>', '"');
        if paintDepositAmounttxt <> '' then
            Evaluate(paintDepositAmount, paintDepositAmounttxt);
        if constructDepositAmounttxt = '' then
            exit('paintDeposit amount cannot be blank');

        JsonObject.Get('stylChairDepositAmount', JsonTokenType);
        stylChairDepositAmounttext := DelChr(Format(JsonTokenType), '<>', '"');
        if stylChairDepositAmounttext <> '' then
            Evaluate(stylChairDepositAmount, stylChairDepositAmounttext);
        if constructDepositAmounttxt = '' then
            exit('stylChairDeposit amount cannot be blank');

        JsonObject.Get('petDepositAmount', JsonTokenType);
        petDepositAmounttxt := DelChr(Format(JsonTokenType), '<>', '"');
        if petDepositAmounttxt <> '' then
            Evaluate(petDepositAmount, petDepositAmounttxt);
        if petDepositAmounttxt = '' then
            exit('petDeposit amount cannot be blank');

        JsonObject.Get('securityDepositAmount', JsonTokenType);
        securityDepositAmounttxt := DelChr(Format(JsonTokenType), '<>', '"');
        if securityDepositAmounttxt <> '' then
            Evaluate(securityDepositAmount, securityDepositAmounttxt);
        if securityDepositAmounttxt = '' then
            exit('securityDeposit amount cannot be blank');

        //SRBC-290
        // JsonObject.Get('accountledgerID', JsonTokenType);
        // accountledgerID := DelChr(Format(JsonTokenType), '<>', '"');
        // Evaluate(accountledgerGUID, accountledgerID);
        //SRBC-290

        MarkSecurityDepositEntriesAsMoveOutTerminate(AccountNo, AgreementId);//SRBC-539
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
            TempBufferRec."Account Name" := SalonRepubliSetup.ConstrucAgreeSTUDMODIDIPOSIT; //SRBC-286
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
            TempBufferRec."Account Name" := SalonRepubliSetup."LICENSE FEE SECURITY"; //SRBC-286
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
                    //Start - AM - BC26 - 12092025 Method 'GetNextNo' is marked for removal.
                    // NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);
                    NextDocNo := NoSeries_lCdu.GetNextNo(GenJnlBatch."No. Series", Today);
                    //End - AM - BC26 - 12092025 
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
                    GJLine.Validate(Sr_Description, 'Move Out and Terminate');
                    GJLine.Validate(Amount, -TempBufferRec.Amount);
                    GJLine.Validate("Posting Date", Today);
                    GJLine.Validate(MoveOutTerminate, true); //SRBC-358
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
                        //Start - AM - BC26 - 12092025 Method 'GetNextNo' is marked for removal.
                        // NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);
                        NextDocNo := NoSeries_lCdu.GetNextNo(GenJnlBatch."No. Series", Today);
                        //End - AM - BC26 - 12092025 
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
                        GJLine.Validate(Sr_Description, 'Move Out and Terminate');

                        GJLine.Validate(Amount, -TotalRemainingamountCLE);
                        GJLine.Validate("Posting Date", Today);
                        GJLine.Validate(MoveOutTerminate, true); //SRBC-358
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
                        //Start - AM - BC26 - 12092025 Method 'GetNextNo' is marked for removal.
                        // NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);
                        NextDocNo := NoSeries_lCdu.GetNextNo(GenJnlBatch."No. Series", Today);
                        //End - AM - BC26 - 12092025 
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
                        GJLine.Validate(Sr_Description, 'Move Out and Terminate');
                        GJLine.Validate(Amount, -(TempBufferRec.Amount - TotalRemainingamountCLE));
                        GJLine.Validate("Posting Date", Today);
                        GJLine.Validate(MoveOutTerminate, true); //SRBC-358
                        GJLine.INSERT(true);
                        TempGJLine.Init();
                        TempGJLine.TransferFields(GJLine);
                        TempGJLine.Insert();
                        IsZeroRemainingamountCheck := true;
                        DifferenceAmount := 0;
                        DifferenceAmount := TotalRemainingamountCLE - TempBufferRec.Amount;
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
                    //Start - AM - BC26 - 12092025 Method 'GetNextNo' is marked for removal.
                    // NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);
                    NextDocNo := NoSeries_lCdu.GetNextNo(GenJnlBatch."No. Series", Today);
                    //End - AM - BC26 - 12092025 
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
                    GJLine.Validate(Sr_Description, 'Move Out and Terminate');
                    GJLine.Validate(Amount, -TempBufferRec.Amount);
                    GJLine.Validate("Posting Date", Today);
                    GJLine.Validate(MoveOutTerminate, true); //SRBC-358 16062025
                    GJLine.INSERT(true);
                    TempGJLine.Init();
                    TempGJLine.TransferFields(GJLine);
                    TempGJLine.Insert();
                end;
            until TempBufferRec.Next() = 0;

            ReturnValue := 'Move out and terminate Journals Inserted';
            if SalonRepubliSetup."Auto Post Transfer Agreement" then begin
                if TempGJLine.FindSet() then begin
                    Commit();
                    //SRBC-388 Start
                    Clear(GenJnlBatch);
                    if GenJnlBatch.Get(GJLine."Journal Template Name", GJLine."Journal Batch Name") then begin
                        ClearLastError();//SRBC-534
                        if GenJnlBatch."Skip Error lines" then begin
                            //SRBC-534 Start
                            PostResult := GenJnlBatchPostErrorHandling.PostGenJnlBatch(GJLine, IsHandled, GenJnlPostBatch);
                            if PostResult.ContainsKey(1) and (PostResult.Get(1) = 'true') then
                                PostErrorText := PostResult.Get(2)
                            else begin
                                ReturnValue := 'Move out and terminate posted Successfully';//SRBC-412 NT 03062026
                                                                                            //SRBC-534 End
                                Posted_lBol := True;  //SRBC-544                                                         
                            end;
                        end else
                            if not GenJnlPostBatch.RUN(GJLine) then begin
                                //SRBC-534 Start
                                PostErrorText := GetLastErrorText();
                                // IF GuiAllowed then
                                //     Message(GetLastErrorText());
                                //SRBC-534 End
                            end else begin
                                ReturnValue := 'Move out and terminate posted';
                                Posted_lBol := True;  //SRBC-544 
                            end;
                    end;
                    //SRBC-388 End
                end;
            end else begin //SRBC-534
                PostErrorText := 'Move out and terminate journals were created successfully but not posted because Auto Post Transfer Agreement is disabled.';
                ReturnValue := PostErrorText;
            end;
        end;
        //SRBC-412 Start AM 04062026 
        // APILogManagement.InsertLogs(jsonPayload, 'MoveOutandTerminateAPI', ReturnValue, 0);//SRBC-412
        // APILogManagement.UpdateAPILog('MoveOutandTerminateAPI', ReturnValue, 0);//SRBC-535
        // APILogManagement.UpdateAPILog('MoveOutandTerminateAPI', ReturnValue, 0, LogEntryNo);//SRBC-535//SRBC-544
        //SRBC-412 End AM 04062026 

        //SRBC-544 Start
        LogResponseTxt := ReturnValue; // short text for the API log
        if Posted_lBol then
            ReturnValue := BuildReturnResponse(AccountNo, Today, '200, Move out and terminate posted Successfully'); // full JSON to CRM
        APILogManagement.UpdateAPILog('MoveOutandTerminateAPI', CopyStr(LogResponseTxt, 1, 1024), 0, LogEntryNo);
        //SRBC-544 End

        //SRBC-534 Start
        if PostErrorText <> '' then begin
            APILogManagement.UpdateAPILogErrorMsg('MoveOutandTerminateAPI', PostErrorText, LogEntryNo);
            DeleteCreatedJournalLines(TempGJLine);
            Commit();
            Error(PostErrorText);
        end;
        //SRBC-534 End
    end;

    //SRBC-344 Start
    procedure UndepositedCheck(jsonPayload: Text) ReturnValue: Text
    var
        GJLineRec: Record "Gen. Journal Line";
        CLERec: Record "Cust. Ledger Entry";
        GJLine: Record "Gen. Journal Line";
        Lineno: Integer;
        SalonRepubliSetup: Record "Salon Republic Setup";
        //Start - AM - BC26 - 12092025 - Codeunit 'NoSeriesManagement' is marked for removal.
        // NoSeriesMgt: Codeunit NoSeriesManagement;
        NoSeries_lCdu: Codeunit "No. Series";
        //End - AM - BC26 - 12092025 
        GenJnlBatch: Record "Gen. Journal Batch";
        NextDocNo: Code[20];
        CustomerRec: Record Customer;
        TempGJLine: Record "Gen. Journal Line" temporary;
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        TotalAmount: Decimal;
        JsonString: Text;
        JsonObject: JsonObject;
        JsonTokenType: JsonToken;
        JsonTokenValue: JsonToken;
        JsonText: Text[2000];
        JsonArray: JsonArray;
        JsonItem: JsonObject;
        i: Integer;
        AccountNo: Code[50];
        Amtounttex: Text;
        EntryNoText: Text;
        EntryNo: Integer;
        Postingndate: Date;
        PostingDatetext: Text;
        Charge_Payment_Type: Text;
        External_Document_No: Code[50];
        License: Text;
        Licenseguid: Guid;
        Amt: Decimal;
        JsonArra2: JsonArray;
        JsonTokeValue: JsonToken;
        JsonObject2: JsonObject;
        JsontokenValu2: JsonToken;
        Jsonstring2: Text;
        JsonTokenType2: JsonToken;
        J: Integer;
        EntryAmt: Decimal;
        MODCLE: Record "Cust. Ledger Entry";
        SR_Description: Text;//SRBC-344
        //07052025
        TempTable: Record "Temp Table";
        TempTable1: Record "Temp Table";
        TempLineNo: Integer;
        //07052025
        Postingdate_var: Date;  //SRBC-366
        GenJnlBatchPostErrorHandling: Codeunit "Gen Batch Post Error Handling";//SRBC-388
        IsHandled: Boolean;//SRBC-388
        APILogmanagement: Codeunit "API Log Management";//SRBC-412
        NullGuid: Guid;//SRBC-412
        Amount: Decimal;//SRBC-412
        LogEntryNo: Integer;//SRBC-535

        //SRBC-534 Start
        JournalPostingError: Text;
        _CashRcptGenJnlPost: Dictionary of [Integer, Text];
        _CustomGenJnlBatchPost: Codeunit "Gen Batch Post Error Handling";
        _CashRcptGenJnlPost_bool: Boolean;
        CashReceiptJournal_Dict: Dictionary of [Integer, Text];
        PaymentErrorMsg: Text;
        AutoPostErrorMsg: Text;
        EntryNoList: List of [Integer];
    //SRBC-534 End
    begin
        // APILogmanagement.InsertLogs(jsonPayload, 'UndepositedCheck', '', 0);//SRBC-412 AM 04062006
        APILogmanagement.InsertLogs(jsonPayload, 'UndepositedCheck', '', 0, LogEntryNo);//SRBC-412 AM 04062006 //SRBC-535
        //09052025
        TempLineNo := 0;
        SR_Description := '';
        NextDocNo := '';
        JsonString := '';
        Clear(JsonTokenType);
        Clear(JsonObject);
        Clear(TempTable1);
        Clear(TempTable);
        Clear(GJLineRec);
        Clear(JsonArra2);
        Clear(JsontokenValu2);
        Clear(EntryNoText);
        Clear(JsonTokenType2);
        Clear(CLERec);
        Clear(EntryNo);
        Clear(Lineno);
        Clear(MODCLE);
        Clear(GenJnlPostBatch);
        Clear(Postingdate_var); //SRBC-366
        //09052025

        //07052025
        //TempTable1.Reset();
        //TempTable1.SetCurrentKey("Line No.");
        //if TempTable1.FindLast() then
        //    TempLineNo := TempTable1."Line No." + 10000
        //else
        //    TempLineNo := 10000;
        //TempTable.Init();
        //TempTable."Document No." := '001';
        //TempTable."Line No." := TempLineNo;
        //TempTable."Get CRM Request" := jsonPayload;
        //TempTable.Insert();
        //07052025

        SR_Description := '';//SRBC-344
        //jsonPayload := '{"jsonPayload": "{\"accountNo\": \"C03620\",\"amount\": -450,\"postingDate\": \"2024-03-31\",\"chargePaymentType\": \"Bank\",\"externalDocumentNo\": \"waew\",\"license\":\"64098b9d-a5db-ee11-904d-002248081975\",\"DocumentNo\":\"001004\",\"SRDescription\":\"TEST Description\",\"undepositedCheck\": [{\"amount\":300,\"entryNo\":8927},{\"amount\":50,\"entryNo\":8925}]}"}';
        if not JsonObject.ReadFrom(jsonPayload) then
            exit('Invalid Json Format');
        //SRBC-344 Start
        if JsonObject.Get('DocumentNo', JsonTokenType) then
            NextDocNo := JsonTokenType.AsValue().AsText();//SRBC -412 added if 
        //SRBC-366 Start
        if JsonObject.Get('postingDate', JsonTokenType) then begin//04062025
            if not JsonTokenType.AsValue().IsNull then
                Postingdate_var := JsonTokenType.AsValue().AsDate();
        end else//04062025
            Postingdate_var := Today;//04062025
        //SRBC-366 End
        if JsonObject.Get('amount', JsonTokenType) then begin//SRBC-412 BEGIN
            Amount := JsonTokenType.AsValue().AsDecimal();
        end;
        if JsonObject.Get('SRDescription', JsonTokenType) then//SRBC -412 added if 
            SR_Description := JsonTokenType.AsValue().AsText();
        //SRBC-344 End
        SalonRepubliSetup.Get();
        SalonRepubliSetup.TestField("Undeposited Bank Account");
        SalonRepubliSetup.TestField("Undeposited Check Batch");
        SalonRepubliSetup.TestField("Undeposited Check Template");
        SalonRepubliSetup.TestField("Undeposited GL Account");
        //SRBC-344 Start
        JsonObject.Get('undepositedCheck', JsonTokenType);
        JsonString := DelChr(Format(JsonTokenType), '<>', '"');
        if JsonArra2.ReadFrom(JsonString) then begin
            foreach JsontokenValu2 in JsonArra2 do begin
                JsonObject2 := JsontokenValu2.AsObject();
                JsonObject2.Get('entryNo', JsonTokenType2);
                EntryNoText := DelChr(Format(JsonTokenType2), '<>', '"');
                //SRBC-344 Start
                // JsonObject2.Get('entryNo', JsonTokenType2);
                // EntryNoText := DelChr(Format(JsonTokenType2), '<>', '"');
                //SRBC-344 End
                Evaluate(EntryNo, EntryNoText);
                CLERec.Reset();
                CLERec.Get(EntryNo);
                CLERec.CalcFields(Amount);
                GJLineRec.RESET();
                GJLineRec.SETRANGE("Journal Template Name", SalonRepubliSetup."Undeposited Check Template");
                GJLineRec.SETRANGE("Journal Batch Name", SalonRepubliSetup."Undeposited Check Batch");
                IF GJLineRec.FINDLAST THEN
                    Lineno := GJLineRec."Line No." + 10000
                ELSE
                    Lineno := 10000;

                GJLine.INIT();
                GJLine.VALIDATE("Journal Template Name", SalonRepubliSetup."Undeposited Check Template");
                GJLine.VALIDATE("Journal Batch Name", SalonRepubliSetup."Undeposited Check Batch");
                GJLine.VALIDATE("Line No.", Lineno);
                GJLine.VALIDATE("Document No.", NextDocNo);
                GJLine.Validate("Posting Date", Today);
                GJLine.VALIDATE("Document Type", GJLine."Document Type"::Payment);
                GJLine.VALIDATE("Account Type", GJLine."Account Type"::"G/L Account");
                GJLine.Validate("Account No.", SalonRepubliSetup."Undeposited GL Account");
                GJLine.Validate("Shortcut Dimension 1 Code", CLERec."Global Dimension 1 Code");
                GJLine.Validate("Shortcut Dimension 2 Code", CLERec."Global Dimension 2 Code");
                GJLine.Validate("Charge Payment Type", CLERec."Charge/Payment Type");
                GJLine.Validate("Payment Method Code", CLERec."Payment Method Code");
                GJLine.Validate("External Document No.", CLERec."External Document No.");
                if CLERec.Sr_Description <> '' then
                    GJLine.Validate(Sr_Description, CLERec.Sr_Description);  //SRBC-210
                GJLine.Validate(Amount, -Abs(CLERec.Amount));
                GJLine.INSERT(true);
                TotalAmount += abs(CLERec.Amount);
                TempGJLine.Init();
                TempGJLine.TransferFields(GJLine);
                TempGJLine.Insert();
                //end;
                //SRBC-534 Start code optimization
                EntryNoList.Add(CLERec."Entry No.");
                // MODCLE.Reset();
                // MODCLE.get(CLERec."Entry No.");
                // MODCLE.Validate(sr_Deposited, true);
                // //SRBC-346 - AM - Start - 08072025 
                // if MODCLE."Document Type" = MODCLE."Document Type"::Payment then begin  //SRBC-346 - AM  - 11072025
                //     MODCLE.Validate("Payment Status", MODCLE."Payment Status"::Deposited);
                //     MODCLE.Validate("Processing Status", MODCLE."Processing Status"::Processed);
                //     MODCLE.Validate(Status, MODCLE.Status::Processed);
                // end; //SRBC-346 - AM  - 11072025
                // //SRBC-346 - AM - End
                // //SRBC-366 Start
                // // MODCLE.NSF := true;
                // MODCLE."Deposit date" := Postingdate_var;
                // MODCLE."Deposit No." := NextDocNo;
                // //SRBC-366 End
                // MODCLE.Modify();
                //SRBC-534 End code optimization
            end;
            GJLineRec.RESET();
            GJLineRec.SETRANGE("Journal Template Name", SalonRepubliSetup."Undeposited Check Template");
            GJLineRec.SETRANGE("Journal Batch Name", SalonRepubliSetup."Undeposited Check Batch");
            IF GJLineRec.FINDLAST THEN
                Lineno := GJLineRec."Line No." + 10000
            ELSE
                Lineno := 10000;
            GJLine.INIT();
            GJLine.VALIDATE("Journal Template Name", SalonRepubliSetup."Undeposited Check Template");
            GJLine.VALIDATE("Journal Batch Name", SalonRepubliSetup."Undeposited Check Batch");
            GJLine.VALIDATE("Line No.", Lineno);
            GJLine.VALIDATE("Document No.", NextDocNo);
            GJLine.Validate("Posting Date", Today);
            GJLine.VALIDATE("Document Type", GJLine."Document Type"::Payment);
            GJLine.Validate("Account Type", GJLine."Account Type"::"Bank Account");
            GJLine.Validate("Account No.", SalonRepubliSetup."Undeposited Bank Account");
            GJLine.Validate("Shortcut Dimension 1 Code", CLERec."Global Dimension 1 Code");
            GJLine.Validate("Shortcut Dimension 2 Code", CLERec."Global Dimension 2 Code");
            GJLine.Validate("Charge Payment Type", CLERec."Charge/Payment Type");
            GJLine.Validate("Payment Method Code", CLERec."Payment Method Code");
            GJLine.Validate(Sr_Description, SR_Description);//SRBC-344
            // if CLERec.Sr_Description <> '' then//SRBC-344
            //     GJLine.Validate(Sr_Description, CLERec.Sr_Description); //SRBC-210 //SRBC-344
            GJLine.Validate(Amount, TotalAmount);
            GJLine.INSERT(true);
            TotalAmount += GJLine.Amount;
            TempGJLine.Init();
            TempGJLine.TransferFields(GJLine);
            TempGJLine.Insert();
            ReturnValue := 'Success';
        end;
        if SalonRepubliSetup."Auto Post Undeposited Check" then begin
            if TempGJLine.FindSet() then begin
                Commit();
                //SRBC-388 Start
                Clear(GenJnlBatch);
                if GenJnlBatch.Get(GJLine."Journal Template Name", GJLine."Journal Batch Name") then begin
                    ClearLastError(); //SRBC-534
                    if GenJnlBatch."Skip Error lines" then begin
                        //SRBC-534 Start
                        // GenJnlBatchPostErrorHandling.PostGenJnlBatch(GJLine, IsHandled, GenJnlPostBatch);
                        // ReturnValue := 'Posted';//SRBC-412 NT 03062026
                        _CashRcptGenJnlPost := _CustomGenJnlBatchPost.GenJnlPostProcess(GJLine, IsHandled, GenJnlPostBatch);
                        if Evaluate(_CashRcptGenJnlPost_bool, _CashRcptGenJnlPost.Get(1)) then begin
                            if _CashRcptGenJnlPost_bool then begin
                                CashReceiptJournal_Dict.Add(2, 'false');
                                PaymentErrorMsg := _CashRcptGenJnlPost.Get(2);
                            end;
                        end else begin
                            CashReceiptJournal_Dict.Add(2, 'true');
                            ReturnValue := 'Posted';
                            //SRBC-534 End
                        end;
                    end else begin
                        if not GenJnlPostBatch.RUN(GJLine) then begin
                            //SRBC-534 Start
                            // IF GuiAllowed then begin
                            // Message(GetLastErrorText()); 
                            PaymentErrorMsg := GetLastErrorText();
                            // end;
                            //SRBC-534 end
                        end else
                            ReturnValue := 'Posted';
                    end;
                    //SRBC-388 End
                end;
            end;
        end;
        //SRBC-534 Start
        if (ReturnValue = 'Success') and (not SalonRepubliSetup."Auto Post Undeposited Check") then
            AutoPostErrorMsg := 'Journal was created successfully but not posted because Auto Post Undeposited Check is disabled.';
        //SRBC-534 End
        //SRBC-412 Start AM 04062026 
        // APILogmanagement.InsertLogs(jsonPayload, 'UndepositedCheck', ReturnValue, 0);//SRBC-412
        // APILogmanagement.UpdateAPILog('UndepositedCheck', ReturnValue, 0);//SRBC-535
        APILogmanagement.UpdateAPILog('UndepositedCheck', ReturnValue, 0, LogEntryNo);//SRBC-535
                                                                                      //SRBC-412 End AM 04062026 

        //SRBC-534 Start
        if SalonRepubliSetup."Auto Post Undeposited Check" and (PaymentErrorMsg = '') and (AutoPostErrorMsg = '') then
            MarkCLEAsDeposited(EntryNoList, Postingdate_var, NextDocNo);
        if AutoPostErrorMsg <> '' then begin
            DeleteCreatedJournalLines(TempGJLine);
            APILogmanagement.UpdateAPILogErrorMsg('UndepositedCheck', AutoPostErrorMsg, LogEntryNo);
            Commit();
            Error(AutoPostErrorMsg);
        end;
        if PaymentErrorMsg <> '' then begin
            DeleteCreatedJournalLines(TempGJLine);
            APILogmanagement.UpdateAPILogErrorMsg('UndepositedCheck', PaymentErrorMsg, LogEntryNo);
            Commit();
            Error(PaymentErrorMsg);
        end;
        //SRBC-534 End
    end;
    // SRBC-344 End

    //SRBC-290 START
    procedure UpdateRecurringCharges(jsonPayload: Text) ReturnValue: Text //sr_autocharge in CRM
    var
        CLERec: Record "Cust. Ledger Entry";
        GJLine: Record "Gen. Journal Line";
        TempGJLine: Record "Gen. Journal Line" temporary;
        MarkGenJnlLine: Record "Gen. Journal Line";
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        Lineno: Integer;
        SalonRepubliSetup: Record "Salon Republic Setup";
        GJLineRec: Record "Gen. Journal Line";
        fromCustomer: Text;
        bcEntryno: Text;
        bcEntryno_lInt: Integer;
        EndDate: Text;
        EndDate_lDt: Date;
        ToCustomer: Text;
        TotalFromCustAmount: Decimal;
        CLERec2: Record "Cust. Ledger Entry";
        //Start - AM - BC26 - 12092025 - Codeunit 'NoSeriesManagement' is marked for removal.
        // NoSeriesMgt: Codeunit NoSeriesManagement;
        NoSeries_lCdu: Codeunit "No. Series";
        //End - AM - BC26 - 12092025 
        GenJnlBatch: Record "Gen. Journal Batch";
        NextDocNo: Code[20];
        license: Guid;
        //POC
        JsonObject: JsonObject;
        ReturnJsonObject: JsonObject;
        JsonTokenType: JsonToken;
        JsonTokenValue: JsonToken;
        JsonText: Text[2000];
        fromCustomer_gCod: Code[20];
        toCustomer_gCod: Code[20];
        fromAccLedgerGUID: Guid;
        toAccLedgerGUID: Guid;
        fromAccLedgerID: Text;
        toAccLedgerID: Text;
        RecurringCharges: Record "Recurring Charges";
    begin
        if not JsonObject.ReadFrom(jsonPayload) then
            exit('Invalid JSON format.');

        JsonObject.Get('bcEntryno', JsonTokenType);
        bcEntryno := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(bcEntryno_lInt, bcEntryno);
        if bcEntryno = '' then
            Error('BC Entry No. Must have a Value in Json Payload');
        JsonObject.Get('endDate', JsonTokenType);
        EndDate := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(EndDate_lDt, EndDate);
        if EndDate = '' then
            Error('End Date Must have a Value in Json Payload');
        RecurringCharges.Get(bcEntryno_lInt);
        RecurringCharges.Validate("End Date", EndDate_lDt);
        RecurringCharges.Modify;
        ReturnValue := 'Success'
    end;
    //SRBC-290 END
    //SRBC-290 START
    procedure UpdateEpaySchedule(jsonPayload: Text) ReturnValue: Text //sr_autoepayment in CRM
    var
        bcEntryno: Text;
        bcEntryno_lInt: Integer;
        EndDate: Text;
        EndDate_lDt: Date;

        //POC
        JsonObject: JsonObject;
        ReturnJsonObject: JsonObject;
        JsonTokenType: JsonToken;
        JsonTokenValue: JsonToken;
        JsonText: Text[2000];
        EpaySchedule: Record "E Payment Schedule";
    begin
        if not JsonObject.ReadFrom(jsonPayload) then
            exit('Invalid JSON format.');


        JsonObject.Get('bcEntryno', JsonTokenType);
        bcEntryno := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(bcEntryno_lInt, bcEntryno);
        if bcEntryno = '' then
            Error('BC Entry No. Must have a Value in Json Payload');
        JsonObject.Get('endDate', JsonTokenType);
        EndDate := DelChr(Format(JsonTokenType), '<>', '"');
        Evaluate(EndDate_lDt, EndDate);
        if EndDate = '' then
            Error('End Date Must have a Value in Json Payload');

        EpaySchedule.Get(bcEntryno_lInt);
        EpaySchedule.Validate("End Date", EndDate_lDt);
        EpaySchedule.Modify;
        ReturnValue := 'Success'
    end;
    //SRBC-290 END

    //SRBC-301 Start
    procedure UpdateFindEntries(Rec: Record "Cust. Ledger Entry")
    var
        CLERec: Record "Cust. Ledger Entry";
        GLEntryRec: Record "G/L Entry";
        DetailCustLedgerEntryRec: Record "Detailed Cust. Ledg. Entry";
        BankAccountLedgerEntrRec: Record "Bank Account Ledger Entry";
    begin
        CLERec.Reset();
        CLERec.LockTable(true);//SRBC-377
        CLERec.SetRange("Customer No.", Rec."Customer No.");
        CLERec.SetRange(Reversed, true);
        CLERec.SetRange("Entry No.", Rec."Entry No.");
        if CLERec.FindFirst() then begin
            CLERec.Validate("Posting Date", WorkDate());
            CLERec.Modify();
            GLEntryRec.Reset();
            GLEntryRec.LockTable(true);//SRBC-377
            GLEntryRec.SetRange("Transaction No.", CLERec."Transaction No.");
            if GLEntryRec.FindSet() then begin
                repeat
                    GLEntryRec.Validate("Posting Date", CLERec."Posting Date");
                    GLEntryRec.Modify();
                until GLEntryRec.Next() = 0;
            end;
            DetailCustLedgerEntryRec.Reset();
            DetailCustLedgerEntryRec.LockTable(true);//SRBC-377
            DetailCustLedgerEntryRec.SetRange("Cust. Ledger Entry No.", CLERec."Entry No.");
            if DetailCustLedgerEntryRec.FindSet() then begin
                repeat
                    DetailCustLedgerEntryRec.Validate("Posting Date", CLERec."Posting Date");
                    DetailCustLedgerEntryRec.Modify();
                until DetailCustLedgerEntryRec.Next() = 0;
            end;
            BankAccountLedgerEntrRec.Reset();
            BankAccountLedgerEntrRec.LockTable(true);//SRBC-377
            BankAccountLedgerEntrRec.SetRange("Document No.", CLERec."Document No.");
            BankAccountLedgerEntrRec.SetRange("Transaction No.", CLERec."Transaction No.");
            if BankAccountLedgerEntrRec.FindFirst() then begin
                repeat
                    BankAccountLedgerEntrRec.Validate("Posting Date", CLERec."Posting Date");
                    BankAccountLedgerEntrRec.Modify();
                until BankAccountLedgerEntrRec.Next() = 0;
            end;
        end;
    end;
    //SRBC-301 End

    //SRBC-352 Start
    procedure UpdateDimLateFee(DimName: Text; LateFee: Boolean) ReturnValue: Text[50]
    var
        DimensionValue_lvar: Record "Dimension Value";
        DefaulDimension_lRec: Record "Default Dimension";
        Customer_lRec: Record Customer;
        SalonSetup_lRec: Record "Salon Republic Setup";
    begin
        DimensionValue_lvar.Reset();
        DimensionValue_lvar.SetRange(Name, DimName);
        DimensionValue_lvar.SetRange("Dimension Code", 'LOC');
        if DimensionValue_lvar.FindFirst() then begin
            DimensionValue_lvar.Validate("Late Fee", LateFee);
            DimensionValue_lvar.Modify();
            if LateFee then
                ReturnValue := 'Late Fee for salon ' + DimName + ' is enabled.';
            if not LateFee then
                ReturnValue := 'Late Fee for salon ' + DimName + ' is disabled.';
        end else
            ReturnValue := 'Salon ' + DimName + ' not found.';

        SalonSetup_lRec.Get();
        if SalonSetup_lRec."Update Late Fee - In Customer" then begin
            DefaulDimension_lRec.Reset();
            DefaulDimension_lRec.SetRange("Dimension Code", 'LOC');
            DefaulDimension_lRec.SetRange("Dimension Value Name", DimName);
            DefaulDimension_lRec.SetRange("Table ID", 18);
            if DefaulDimension_lRec.FindSet() then
                repeat
                    Customer_lRec.Reset();
                    if Customer_lRec.Get(DefaulDimension_lRec."No.") then begin
                        Customer_lRec.Validate("Late Fee", LateFee);
                        Customer_lRec.Modify();
                    end;
                until DefaulDimension_lRec.Next() = 0;
        end;
    end;
    //SRBC-352 End

    //SRBC-376 Start
    procedure CreateNewChargeJournal(jsonPayload: Text) ReturnValue: Text;
    var
        JsonObject: JsonObject;
        JsonToken: JsonToken;
        DocumentType: Text;
        GenJnlLine: Record "Gen. Journal Line";
        GenJnlLine1: Record "Gen. Journal Line";
        AccountType: Text;
        BalanceAccountType: Text;
        SalOnRepublicSetup: Record "Salon Republic Setup";
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        //Start - AM - BC26 - 12092025 - Codeunit 'NoSeriesManagement' is marked for removal.
        // NoSeriesMgt: Codeunit NoSeriesManagement;
        NoSeries_lCdu: Codeunit "No. Series";
        //End - AM - BC26 - 12092025 
        NextDocNo: Code[50];
        GenJnlBatch: Record "Gen. Journal Batch";
        LineNo: Integer;
        ApplyEntryNo: Integer;
        ApplyEntryNo_Txt: Text;
        CustLedEntry: Record "Cust. Ledger Entry";
        AccountNo: Code[50];
        Customer: Record Customer;
        _CashRcptGenJnlPost: Dictionary of [Integer, Text];
        _CashRcptGenJnlPost_bool: Boolean;
        _CustomGenJnlBatchPost: Codeunit "Gen Batch Post Error Handling";
        AccountLedgerID: Text;
        APILogmanagement: Codeunit "API Log Management";//SRBC-412 START
        NullGuid: Guid;
        PostingDate: Date;
        BalanceAccountNo: Code[50];
        Amount: Decimal;
        PostedEntryNo: Integer;
        JournalCreated: Boolean;
        JournalPosted: Boolean;
        ResponseJson: JsonObject;//SRBC-412 END      
        ChargePaymentType: Code[50];//SRBC-412
        FromPowerFlow_lBol: Boolean;//SRBC-412
        LogEntryNo: Integer;//SRBC-535
        JournalPostingError: Text;//SRBC-534
        AutoPostErrorMsg: Text;//SRBC-534
        StatusCodeTxt: Text; //SRBC-544
        LogResponseTxt: Text;//SRBC-544
    begin
        // APILogmanagement.InsertLogs(jsonPayload, 'CreateNewChargeJournal', '', 0);//SRBC-412 AM 04062006
        APILogmanagement.InsertLogs(jsonPayload, 'CreateNewChargeJournal', '', 0, LogEntryNo);//SRBC-412 AM 04062006
        // Initialize variables
        JournalCreated := false;//SRBC-412
        JournalPosted := false;//SRBC-412
        ApplyEntryNo_Txt := '';
        AccountLedgerID := '';
        AccountNo := '';
        Clear(Customer);
        Clear(ResponseJson);//SRBC -412
        if not JsonObject.ReadFrom(jsonPayload) then
            exit('Invalid JSON format.');
        SalOnRepublicSetup.Get();
        GenJnlLine1.Reset();
        GenJnlLine1.SetRange("Journal Template Name", SalOnRepublicSetup."New Charge Template");
        GenJnlLine1.SetRange("Journal Batch Name", SalOnRepublicSetup."New Charge Batch");
        if GenJnlLine1.FindLast() then
            LineNo := GenJnlLine1."Line No." + 10000
        else
            LineNo := 10000;
        GenJnlLine.Init();
        GenJnlLine.Validate("Journal Template Name", SalOnRepublicSetup."New Charge Template");
        GenJnlLine.Validate("Journal Batch Name", SalOnRepublicSetup."New Charge Batch");
        if JsonObject.Get('postingDate', JsonToken) then begin
            if not JsonToken.AsValue().IsNull then begin
                GenJnlLine.Validate("Posting Date", JsonToken.AsValue().AsDate());
                PostingDate := JsonToken.AsValue().AsDate(); // Store in variable//SRBC-412
            end;
        end else
            exit('Posting Date must have value.');
        if JsonObject.Get('documentType', JsonToken) then begin
            DocumentType := JsonToken.AsValue().AsText();
            if DocumentType <> '' then
                Evaluate(GenJnlLine."Document Type", DocumentType);
        end else
            exit('Document Type must have value.');
        if JsonObject.Get('externalDocumentNo', JsonToken) then begin
            GenJnlLine.Validate("External Document No.", JsonToken.AsValue().AsCode());
        end;
        if JsonObject.Get('accountType', JsonToken) then begin
            AccountType := JsonToken.AsValue().AsText();
            if AccountType <> '' then
                Evaluate(GenJnlLine."Account Type", AccountType);
        end else
            exit('Account Type must have value.');
        if JsonObject.Get('accountNo', JsonToken) then begin
            AccountNo := JsonToken.AsValue().AsCode();
            if not Customer.get(AccountNo) then
                exit('Account No. is not available in BC.');
            GenJnlLine.Validate("Account No.", AccountNo);
        end else
            exit('Account No. must have value.');
        if JsonObject.Get('amount', JsonToken) then begin
            GenJnlLine.Validate(Amount, JsonToken.AsValue().AsDecimal());
            Amount := JsonToken.AsValue().AsDecimal()//SRBC -412
        end else
            exit('Amount must have value');
        if JsonObject.Get('sr_description', JsonToken) then begin
            GenJnlLine.Validate(Sr_Description, JsonToken.AsValue().AsText());
        end;
        if JsonObject.Get('balaccountType', JsonToken) then begin
            BalanceAccountType := JsonToken.AsValue().AsText();
            if BalanceAccountType <> '' then
                Evaluate(GenJnlLine."Bal. Account Type", BalanceAccountType);
        end else
            exit('Bal Account Type must have value.');
        if JsonObject.Get('balaccountNo', JsonToken) then begin
            GenJnlLine.Validate("Bal. Account No.", JsonToken.AsValue().AsCode());
            BalanceAccountNo := JsonToken.AsValue().AsCode(); // Store in variable//SRBC -412
        end else
            exit('Balance Account No. must have value.');
        if JsonObject.Get('chargePaymentType', JsonToken) then begin//SRBC-412
            GenJnlLine.Validate("Charge Payment Type", JsonToken.AsValue().AsCode());
            ChargePaymentType := JsonToken.AsValue().AsCode();//SRBC-412
        end;//SRBC-412
        if JsonObject.Get('accountledgerID', JsonToken) then begin
            AccountLedgerID := JsonToken.AsValue().AsText();
            if AccountLedgerID <> '' then
                GenJnlLine.Validate("Account Ledger GUID CRM", AccountLedgerID)
        end else
            exit('Account Ledger GUID Must have value.');
        if JsonObject.Get('appliesEntries', JsonToken) then begin
            //SRBC-544 Start
            if JsonToken.IsValue() then begin
                if not JsonToken.AsValue().IsNull then begin
                    ApplyEntryNo_Txt := JsonToken.AsValue().AsText();
                    ApplyEntryNo_Txt := DelChr(ApplyEntryNo_Txt, '=', '"');
                    if ApplyEntryNo_Txt <> '' then
                        Evaluate(ApplyEntryNo, ApplyEntryNo_Txt);
                end;
            end;
            //SRBC-544 End
        end;
        if JsonObject.Get('fromPowerFlow', JsonToken) then begin
            GenJnlLine.Validate(FromPowerFlow, JsonToken.AsValue().AsBoolean());
            FromPowerFlow_lBol := JsonToken.AsValue().AsBoolean();//SRBC-412
        end;
        if ApplyEntryNo <> 0 then begin
            CustLedEntry.Reset();
            if CustLedEntry.Get(ApplyEntryNo) then begin
                GenJnlLine.Validate("Applies-to Doc. Type", CustLedEntry."Document Type");
                GenJnlLine.Validate("Applies-to Doc. No.", CustLedEntry."Document No.");
            end;
        end;
        GenJnlLine.Validate("Line No.", LineNo);
        GenJnlBatch.Get(SalOnRepublicSetup."New Charge Template", SalOnRepublicSetup."New Charge Batch");
        NextDocNo := NoSeries_lCdu.GetNextNo(GenJnlBatch."No. Series", Today);
        GenJnlLine.Validate("Document No.", NextDocNo);
        GenJnlLine.Insert();
        JournalCreated := true;//SRBC -412
        Commit();
        if SalOnRepublicSetup."Auto Post New Charge" then begin
            ClearLastError();//SRBC-534
            if GenJnlBatch."Skip Error lines" then begin
                _CashRcptGenJnlPost := _CustomGenJnlBatchPost.GenJnlPostProcess(GenJnlLine, false, GenJnlPostBatch);
                if Evaluate(_CashRcptGenJnlPost_bool, _CashRcptGenJnlPost.Get(1)) then
                    if _CashRcptGenJnlPost_bool then begin
                        JournalPosted := false;//SRBC -412
                        JournalPostingError := _CashRcptGenJnlPost.Get(2);//SRBC-534
                    end else begin
                        JournalPosted := true;//SRBC -412
                                              //SRBC -412 START Find the Cust. Ledger Entry after successful posting
                        CustLedEntry.Reset();
                        CustLedEntry.Ascending(false);
                        // CustLedEntry.SetRange("Document No.", NextDocNo);
                        CustLedEntry.SetRange("Posting Date", PostingDate);
                        CustLedEntry.SetRange(FromPowerFlow, FromPowerFlow_lBol);
                        CustLedEntry.SetRange("Charge/Payment Type", ChargePaymentType);
                        CustLedEntry.SetRange("Customer No.", AccountNo);
                        if CustLedEntry.FindFirst() then begin
                            CustLedEntry.CalcFields(Amount);
                            if CustLedEntry.Amount = Amount then
                                PostedEntryNo := CustLedEntry."Entry No.";
                        end;
                        if PostedEntryNo <> 0 then
                            ReturnValue := ReturnValue + '|BC EntryNo:' + Format(PostedEntryNo);
                        //SRBC-412 END
                    end;
            end else begin
                if not GenJnlPostBatch.RUN(GenJnlLine) then begin
                    JournalPosted := false;//SRBC- 412

                    // ReturnValue := GetLastErrorText();//SRBC-534
                    JournalPostingError := GetLastErrorText();//SRBC-534
                end else begin
                    //Boolean := false;
                    JournalPosted := true;//SRBC-412
                    ReturnValue := 'Posted-Successfully';
                    //Boolean = TRUE
                    // SRBC-412 START Find the Cust. Ledger Entry after successful posting
                    // CustLedEntry.Reset();
                    // CustLedEntry.SetRange("Document No.", NextDocNo);
                    // CustLedEntry.SetRange("Customer No.", AccountNo);
                    // if CustLedEntry.FindFirst() then
                    CustLedEntry.Reset();
                    CustLedEntry.Ascending(false);
                    // CustLedEntry.SetRange("Document No.", NextDocNo);
                    CustLedEntry.SetRange("Posting Date", PostingDate);
                    CustLedEntry.SetRange(FromPowerFlow, FromPowerFlow_lBol);
                    CustLedEntry.SetRange("Charge/Payment Type", ChargePaymentType);
                    CustLedEntry.SetRange("Customer No.", AccountNo);
                    if CustLedEntry.FindFirst() then
                        CustLedEntry.CalcFields(Amount);
                    if CustLedEntry.Amount = Amount then
                        PostedEntryNo := CustLedEntry."Entry No.";
                    PostedEntryNo := CustLedEntry."Entry No.";
                    if PostedEntryNo <> 0 then
                        ReturnValue := ReturnValue + '|BC EntryNo:' + Format(PostedEntryNo);
                end;//SRBC-412 END
            end;
            //SRBC-534 Start 
        end else
            AutoPostErrorMsg := 'Auto Post New Charge is disabled. Journal line will be deleted.';
        //SRBC-534 End
        // Set status codes based on journal creation and posting
        //SRBC - 412 START
        //SRBC-544 Start
        //did changes in retrun value because we are insreting same retrun value in API log that has limited lenght 
        if JournalCreated and JournalPosted then begin
            // ResponseJson.Add('Status Code', '200, Journal Created and Posted Successfully' + ReturnValue);
            StatusCodeTxt := '200, Journal Created and Posted Successfully';
            ReturnValue := BuildReturnResponse(AccountNo, PostingDate, StatusCodeTxt);
            LogResponseTxt := StatusCodeTxt + '|BC EntryNo:' + Format(PostedEntryNo);
        end else begin
            if JournalCreated and not JournalPosted then begin
                ResponseJson.Add('Status Code', '201, Journal Created Successfully but Not Posted');
                ResponseJson.Add('Error Message', GetLastErrorText);
                //SRBC-497 Start
                //if SalOnRepublicSetup."Auto Post New Charge" then //SRBC-534
                DeletePaymentJournal(AccountLedgerID, SalOnRepublicSetup."New Charge Template", SalOnRepublicSetup."New Charge Batch");
                //SRBC-497 End
            end else
                if not JournalCreated and not JournalPosted then begin
                    ResponseJson.Add('Status Code', '400, Journal Creation Failed');
                    ResponseJson.Add('Error Message', GetLastErrorText);
                end;
            ResponseJson.WriteTo(ReturnValue);
            LogResponseTxt := ReturnValue;
        end;
        //SRBC-544 End
        //SRBC-412 Start AM 04062026 
        // APILogmanagement.InsertLogs(jsonPayload, 'CreateNewChargeJournal', ReturnValue, PostedEntryNo);//SRBC-412 END
        // APILogmanagement.UpdateAPILog('CreateNewChargeJournal', ReturnValue, PostedEntryNo);//SRBC-535
        // APILogmanagement.UpdateAPILog('CreateNewChargeJournal', ReturnValue, PostedEntryNo, LogEntryNo); //SRBC-535
        APILogmanagement.UpdateAPILog('CreateNewChargeJournal', LogResponseTxt, PostedEntryNo, LogEntryNo); //SRBC-544

        //SRBC-412 End AM 04062026 
        //SRBC-534 Start
        if AutoPostErrorMsg <> '' then begin
            APILogmanagement.UpdateAPILogErrorMsg('CreateNewChargeJournal', AutoPostErrorMsg, LogEntryNo); //SRBC-534
            Commit();
            Error(AutoPostErrorMsg);
        end;
        if JournalPostingError <> '' then begin
            APILogmanagement.UpdateAPILogErrorMsg('CreateNewChargeJournal', JournalPostingError, LogEntryNo); //SRBC-534
            Commit();
            Error(JournalPostingError);
        end;
        //SRBC-534 End
    end;
    //SRBC-376 End
    //SRBC-436 Start
    procedure CreateDiscountJournal(jsonPayload: Text) ReturnValue: Text;
    var
        JsonObject: JsonObject;
        JsonToken: JsonToken;
        DocumentType: Text;
        GenJnlLine: Record "Gen. Journal Line";
        GenJnlLine1: Record "Gen. Journal Line";
        AccountType: Text;
        BalanceAccountType: Text;
        SalOnRepublicSetup: Record "Salon Republic Setup";
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        NoSeries: Codeunit "No. Series";
        NextDocNo: Code[50];
        GenJnlBatch: Record "Gen. Journal Batch";
        LineNo: Integer;
        ApplyEntryNo: Integer;
        ApplyEntryNo_Txt: Text;
        CustLedEntry: Record "Cust. Ledger Entry";
        AccountNo: Code[50];
        Customer: Record Customer;
        _CashRcptGenJnlPost: Dictionary of [Integer, Text];
        _CashRcptGenJnlPost_bool: Boolean;
        _CustomGenJnlBatchPost: Codeunit "Gen Batch Post Error Handling";
        AccountLedgerID: Text;
        AccountLedgerGUID: Guid;
        APILogmanagement: Codeunit "API Log Management";//SRBC - 412 START
        NullGuid: Guid;
        PostedEntryNo: Integer;
        JournalCreated: Boolean;
        JournalPosted: Boolean;
        ResponseJson: JsonObject;
        ReturnValue2: Text;
        GenJournalLine: Record "Gen. Journal Line";
        LogEntryNo: Integer;//SRBC-535
        JournalPostingError: Text;//SRBC-534
        AutoPostErrorText: Text;//SRBC-534
        PostingDate: Date;//SRBC-544
        LicenseeID: Text; //SRBC-534
    begin
        // APILogmanagement.InsertLogs(jsonPayload, 'CreateDiscountJournal', '', 0); //SRBC-412 AM 04062026//SRBC-535
        APILogmanagement.InsertLogs(jsonPayload, 'CreateDiscountJournal', '', 0, LogEntryNo); //SRBC-535
        JournalCreated := false;
        JournalPosted := false;
        ApplyEntryNo_Txt := '';
        AccountLedgerID := '';
        AccountNo := '';
        ReturnValue2 := '';
        Clear(AccountLedgerGUID);
        Clear(GenJournalLine);
        Clear(Customer);
        Clear(ResponseJson);
        if not JsonObject.ReadFrom(jsonPayload) then
            Error('Invalid JSON format.');
        SalOnRepublicSetup.Get();
        SalOnRepublicSetup.TestField("New Discount Batch");
        SalOnRepublicSetup.TestField("New Discount Template");
        GenJnlLine1.Reset();
        GenJnlLine1.SetRange("Journal Template Name", SalOnRepublicSetup."New Discount Template");
        GenJnlLine1.SetRange("Journal Batch Name", SalOnRepublicSetup."New Discount Batch");
        if GenJnlLine1.FindLast() then
            LineNo := GenJnlLine1."Line No." + 10000
        else
            LineNo := 10000;
        GenJnlLine.Init();
        GenJnlLine.Validate("Journal Template Name", SalOnRepublicSetup."New Discount Template");
        GenJnlLine.Validate("Journal Batch Name", SalOnRepublicSetup."New Discount Batch");
        if JsonObject.Get('postingDate', JsonToken) then begin
            GenJnlLine.Validate("Posting Date", JsonToken.AsValue().AsDate());
            PostingDate := JsonToken.AsValue().AsDate()//SRBC-544
        end else
            Error('Posting Date must have value.');
        if JsonObject.Get('documentType', JsonToken) then begin
            DocumentType := JsonToken.AsValue().AsText();
            if DocumentType <> '' then
                Evaluate(GenJnlLine."Document Type", DocumentType)
            else
                Error('Document Type must have value.');
        end else
            Error('Document Type must have value.');
        if JsonObject.Get('externalDocumentNo', JsonToken) then begin
            GenJnlLine.Validate("External Document No.", JsonToken.AsValue().AsCode());
        end;
        if JsonObject.Get('accountType', JsonToken) then begin
            AccountType := JsonToken.AsValue().AsText();
            if AccountType <> '' then
                Evaluate(GenJnlLine."Account Type", AccountType)
            else
                Error('Account Type must have value.');
        end else
            Error('Account Type must have value.');
        if JsonObject.Get('accountNo', JsonToken) then begin
            AccountNo := JsonToken.AsValue().AsCode();
            if Customer.get(AccountNo) then
                GenJnlLine.Validate("Account No.", AccountNo)
            else
                Error('Account No. is not available in BC.');
        end else
            Error('Account No. must have value.');
        if JsonObject.Get('amount', JsonToken) then
            GenJnlLine.Validate(Amount, JsonToken.AsValue().AsDecimal())
        else
            Error('Amount must have value');
        if JsonObject.Get('sr_description', JsonToken) then
            GenJnlLine.Validate(Sr_Description, JsonToken.AsValue().AsText());
        if JsonObject.Get('balaccountType', JsonToken) then begin
            BalanceAccountType := JsonToken.AsValue().AsText();
            if BalanceAccountType <> '' then
                Evaluate(GenJnlLine."Bal. Account Type", BalanceAccountType)
            else
                Error('Bal Account Type must have value.');
        end else
            Error('Bal Account Type must have value.');
        if JsonObject.Get('balaccountNo', JsonToken) then
            GenJnlLine.Validate("Bal. Account No.", JsonToken.AsValue().AsCode())
        else
            Error('Balance Account No. must have value.');
        if JsonObject.Get('chargePaymentType', JsonToken) then
            GenJnlLine.Validate("Charge Payment Type", JsonToken.AsValue().AsCode());
        if JsonObject.Get('accountledgerID', JsonToken) then begin
            if not JsonToken.AsValue().IsNull then begin
                AccountLedgerID := JsonToken.AsValue().AsText();
                AccountLedgerGUID := AccountLedgerID;
                if not IsNullGuid(AccountLedgerGUID) then
                    GenJnlLine.Validate("Account Ledger GUID CRM", AccountLedgerID)
                else
                    Error('Account Ledger GUID Must have value.');
            end else
                Error('Account Ledger GUID Must have value.');
        end else
            Error('Account Ledger GUID Must have value.');
        if JsonObject.Get('appliesEntries', JsonToken) then begin
            ApplyEntryNo_Txt := JsonToken.AsValue().AsText();
            ApplyEntryNo_Txt := DelChr(ApplyEntryNo_Txt, '=', '"');
            if ApplyEntryNo_Txt <> '' then
                Evaluate(ApplyEntryNo, ApplyEntryNo_Txt);
        end;
        if JsonObject.Get('fromPowerFlow', JsonToken) then begin
            GenJnlLine.Validate(FromPowerFlow, JsonToken.AsValue().AsBoolean());
        end;
        //SRBC-497 Start 25082026
        if JsonObject.Get('licenseeID', JsonToken) then
            //SRBC-535 Start 17112026
            if not JsonToken.AsValue().IsNull then begin
                LicenseeID := DelChr(JsonToken.AsValue().AsText(), '<>', ' ');
                if LicenseeID <> '' then
                    GenJnlLine.Validate(License, JsonToken.AsValue().AsText());
            end;
        //SRBC-535 End 17112026
        //SRBC-497 End 25082026
        if ApplyEntryNo <> 0 then begin
            CustLedEntry.Reset();
            if CustLedEntry.Get(ApplyEntryNo) then begin
                GenJnlLine.Validate("Applies-to Doc. Type", CustLedEntry."Document Type");
                GenJnlLine.Validate("Applies-to Doc. No.", CustLedEntry."Document No.");
            end;
        end;
        GenJnlLine.Validate("Line No.", LineNo);
        GenJnlBatch.Get(SalOnRepublicSetup."New Discount Template", SalOnRepublicSetup."New Discount Batch");
        NextDocNo := NoSeries.PeekNextNo(GenJnlBatch."No. Series", Today);
        GenJnlLine.Validate("Document No.", NextDocNo);
        if GenJnlLine.Insert() then
            JournalCreated := true;
        Commit();
        if JournalCreated then
            if SalOnRepublicSetup."Auto Post New Discount" then begin
                ClearLastError();//SRBC-534
                if GenJnlBatch."Skip Error lines" then begin
                    _CashRcptGenJnlPost := _CustomGenJnlBatchPost.GenJnlPostProcess(GenJnlLine, false, GenJnlPostBatch);
                    JournalPostingError := _CashRcptGenJnlPost.Get(2);//SRBC-534
                    CustLedEntry.Reset();
                    CustLedEntry.SetRange("CRM AccountLedger ID", AccountLedgerID);
                    if CustLedEntry.FindFirst() then begin
                        PostedEntryNo := CustLedEntry."Entry No.";
                        JournalPosted := true;
                    end else
                        JournalPosted := false;
                end else begin
                    if not GenJnlPostBatch.RUN(GenJnlLine) then begin
                        JournalPosted := false;
                        // ReturnValue := GetLastErrorText();//SRBC-534
                        JournalPostingError := GetLastErrorText();//SRBC-534
                    end else begin
                        JournalPosted := true;
                        CustLedEntry.Reset();
                        CustLedEntry.SetRange("CRM AccountLedger ID", AccountLedgerID);
                        if CustLedEntry.FindFirst() then begin
                            PostedEntryNo := CustLedEntry."Entry No.";
                        end;
                    end;
                end;
                //SRBC-534 Start
            end else
                AutoPostErrorText := 'Journal was created successfully but not posted because Auto Post New Discount is disabled.';
        // Set status codes based on journal creation and posting
        if JournalCreated and JournalPosted then
            // ReturnValue := 'Status Code, 200, Journal Created and Posted Successfully, BC Entry No. ' + Format(PostedEntryNo);//SRBC-544
            ReturnValue := BuildReturnResponse(AccountNo, PostingDate, '200, Journal Created and Posted Successfully')//SRBC-544
        else
            if JournalCreated and not JournalPosted then begin
                GenJournalLine.Reset();
                GenJournalLine.SetRange("Journal Template Name", SalOnRepublicSetup."New Discount Template");
                GenJournalLine.SetRange("Journal Batch Name", SalOnRepublicSetup."New Discount Batch");
                GenJournalLine.SetRange("Account Ledger GUID CRM", AccountLedgerID);
                if GenJournalLine.FindFirst() then
                    ReturnValue := 'Status Code, 201, Journal Created Successfully but Not Posted, Error - ' + GenJournalLine."Error Message"
                else
                    ReturnValue := 'Status Code, 201, Journal Created Successfully but Not Posted';
            end else
                if not JournalCreated then begin
                    ReturnValue := 'Status Code, 400, Journal Creation Failed';
                end;
        if JournalCreated and JournalPosted then
            ResponseJson.Add('Status Code', '200, Journal Created and Posted Successfully, BC Entry No. ' + Format(PostedEntryNo))
        else
            if JournalCreated and not JournalPosted then begin
                ResponseJson.Add('Status Code', '201, Journal Created Successfully but Not Posted');
                ResponseJson.Add('Error Message', GenJournalLine."Error Message");
                //SRBC-497 Start
                // if SalOnRepublicSetup."Auto Post New Discount" then //SRBC-534
                DeletePaymentJournal(AccountLedgerID, SalOnRepublicSetup."New Discount Template", SalOnRepublicSetup."New Discount Batch");
                //SRBC-497 End
            end else
                if not JournalCreated then begin
                    ResponseJson.Add('Status Code', '400, Journal Creation Failed');
                    ResponseJson.Add('Error Message', GetLastErrorText);
                end;
        ResponseJson.WriteTo(ReturnValue2);
        //SRBC-412 Start AM 04062026 
        // APILogmanagement.InsertLogs(jsonPayload, 'CreateDiscountJournal', ReturnValue2, 0);
        // APILogmanagement.UpdateAPILog('CreateDiscountJournal', ReturnValue2, 0);//SRBC-535
        APILogmanagement.UpdateAPILog('CreateDiscountJournal', ReturnValue2, 0, LogEntryNo);//SRBC-535
                                                                                            //SRBC-412 End AM 04062026 
                                                                                            //SRBC-534 Start
        if AutoPostErrorText <> '' then begin
            APILogmanagement.UpdateAPILogErrorMsg(
                'CreateDiscountJournal', AutoPostErrorText, LogEntryNo);
            Commit();
            Error(AutoPostErrorText);
        end;
        if JournalPostingError <> '' then begin
            APILogmanagement.UpdateAPILogErrorMsg('CreateDiscountJournal', JournalPostingError, LogEntryNo);
            Commit();
            Error(JournalPostingError);
        end;
        //SRBC-534 End
    end;
    //SRBC-436 END

    //SRBC-497 Start
    // local procedure HandleFailedNewPayment(PaymentLedgerGUID: Guid; ConvLedgerGUID: Guid; PaymentJournalCreated: Boolean; PaymentPosted: Boolean; ConvJournalCreated: Boolean; ConvPosted: Boolean; ConvFee: Decimal; CLEEntryNo: Integer; ConvFeeEntryNo: Integer; PostingAttempted: Boolean)//SRBC-534
    local procedure HandleFailedNewPayment(PaymentLedgerGUID: Guid; ConvLedgerGUID: Guid; PaymentJournalCreated: Boolean; PaymentPosted: Boolean; ConvJournalCreated: Boolean; ConvPosted: Boolean; ConvFee: Decimal; CLEEntryNo: Integer; ConvFeeEntryNo: Integer)//SRBC-534
    var
        SalonSetup: Record "Salon Republic Setup";
    begin
        If not SalonSetup.Get() then
            exit;
        // if not PostingAttempted then   //SRBC-534
        //     exit;

        if ConvFee = 0 then begin
            if PaymentPosted then
                exit;
            if PaymentJournalCreated then
                DeletePaymentJournal(PaymentLedgerGUID, SalonSetup."New Payment Template", SalonSetup."New Payment Batch");
            exit;
        end;
        if ConvPosted and PaymentPosted then
            exit;
        if ConvPosted and (not PaymentPosted) then begin
            if PaymentJournalCreated then
                DeletePaymentJournal(PaymentLedgerGUID, SalonSetup."New Payment Template", SalonSetup."New Payment Batch");
            DeletePostedCustLedgerEntry(ConvFeeEntryNo);
            exit;
        end;
        if (not ConvPosted) and PaymentPosted then begin
            if ConvJournalCreated then
                DeletePaymentJournal(ConvLedgerGUID, SalonSetup."Epay Conv. Fee Template", SalonSetup."Epay Conv. Fee Batch");
            DeletePostedCustLedgerEntry(CLEEntryNo);
            exit;
        end;
        if (not ConvPosted) and (not PaymentPosted) then begin
            if PaymentJournalCreated then
                DeletePaymentJournal(PaymentLedgerGUID, SalonSetup."New Payment Template", SalonSetup."New Payment Batch");
            if ConvJournalCreated then
                DeletePaymentJournal(ConvLedgerGUID, SalonSetup."Epay Conv. Fee Template", SalonSetup."Epay Conv. Fee Batch");
            exit;
        end;
    end;

    local procedure DeletePaymentJournal(PaymentLedgerGUID: Guid; TemplateName: Code[10]; BatchName: code[10])
    var
        GenJournalLine: Record "Gen. Journal Line";
    begin
        if IsNullGuid(PaymentLedgerGUID) then
            exit;
        //SRBC-534 Start
        if GetSalonSetup() then
            if not SalonSetup_gVar."Delete Unposted Journal" then
                exit;
        //SRBC-534 End
        GenJournalLine.Reset();
        GenJournalLine.SetRange("Journal Template Name", TemplateName);
        GenJournalLine.SetRange("Journal Batch Name", BatchName);
        GenJournalLine.SetRange("Account Ledger GUID CRM", PaymentLedgerGUID);
        if GenJournalLine.FindFirst() then
            GenJournalLine.Delete(true);
    end;


    local procedure DeletePostedCustLedgerEntry(CLEEntryNo: Integer)
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
        UnApplyDeleteTransactions: Codeunit "UnApply Entries";
    begin
        if CLEEntryNo = 0 then
            exit;
        //SRBC-534 Start
        if GetSalonSetup() then
            if not SalonSetup_gVar."Delete Unposted Journal" then
                exit;
        //SRBC-534 End
        if CustLedgerEntry.Get(CLEEntryNo) then
            UnApplyDeleteTransactions.DeleteTransactions(CustLedgerEntry);
    end;
    //SRBC-497 End
    //SRBC-534 Start
    local procedure DeleteCreatedJournalLines(var TempGJLine: Record "Gen. Journal Line" temporary)
    var
        GJLineToDelete: Record "Gen. Journal Line";
    begin
        //SRBC-534 Start Code optimization 
        if GetSalonSetup() then
            if not SalonSetup_gVar."Delete Unposted Journal" then
                exit;
        //SRBC-534 End Code optimization 
        if TempGJLine.FindSet() then
            repeat
                if GJLineToDelete.Get(TempGJLine."Journal Template Name", TempGJLine."Journal Batch Name", TempGJLine."Line No.") then
                    if GJLineToDelete."Document No." = TempGJLine."Document No." then
                        GJLineToDelete.Delete(true);
            until TempGJLine.Next() = 0;
    end;
    //SRBC-534 End
    //SRBC-539 Start
    local procedure MarkSecurityDepositEntriesAsMoveOutTerminate(CustomerNo: Code[20]; AgreementID: Guid)
    var
        CustomerLedgerEntry: Record "Cust. Ledger Entry";
    begin
        CustomerLedgerEntry.Reset();
        CustomerLedgerEntry.SetRange("Customer No.", CustomerNo);
        CustomerLedgerEntry.SetRange("Agreement ID", AgreementID);
        CustomerLedgerEntry.SetRange("Charge Category", CustomerLedgerEntry."Charge Category"::"Security Deposit");
        CustomerLedgerEntry.SetRange("Transaction Type", CustomerLedgerEntry."Transaction Type"::"Credit Memo");
        CustomerLedgerEntry.SetRange(Reversed, false);
        CustomerLedgerEntry.SetRange(MoveOutTerminate, false);
        CustomerLedgerEntry.ModifyAll(MoveOutTerminate, true);
    end;
    //SRBC-539 End
    //SRBC-544 Start
    local procedure BuildReturnResponse(CustomerNo: Code[20]; FromPostingDate: Date; StatusCodeTxt: Text): Text
    var
        ResultObj: JsonObject;
        ResponseTxt: Text;
    begin
        ResultObj.Add('Status', 'Success');
        if StatusCodeTxt <> '' then
            ResultObj.Add('StatusCode', StatusCodeTxt);
        ResultObj.Add('PostedAt', Format(CurrentDateTime(), 0, 9));
        ResultObj.Add('ledgerEntries', BuildCLERunningBalanceEntriesArr(CustomerNo, FromPostingDate));
        ResultObj.Add('customer', BuildCustomerBalanceObj(CustomerNo));
        ResultObj.WriteTo(ResponseTxt);
        exit(ResponseTxt);
    end;

    local procedure BuildCLERunningBalanceEntriesArr(CustomerNo: Code[20]; FromPostingDate: Date) EntriesArr: JsonArray
    var
        CLE: Record "Cust. Ledger Entry";
    begin
        CLE.SetCurrentKey("Customer No.", "Posting Date");
        CLE.SetRange("Customer No.", CustomerNo);
        CLE.SetFilter("Posting Date", '>=%1', FromPostingDate);
        CLE.SetAutoCalcFields(Amount, RunningBalance);
        if CLE.FindSet() then
            repeat
                EntriesArr.Add(BuildLedgerObj(CLE));
            until CLE.Next() = 0;
    end;

    local procedure BuildCustomerBalanceObj(CustomerNo: Code[20]) CustObj: JsonObject
    var
        Customer: Record Customer;
    begin
        Customer.Get(CustomerNo);
        Customer.CalcFields(Balance);
        CustObj.Add('No', Customer."No.");
        CustObj.Add('Balance', Customer.Balance);
        CustObj.Add('Salon_Balance', Customer."Salon Balance");
        CustObj.Add('sr_securitydepositamount', Customer.sr_securitydepositamount);
        CustObj.Add('sr_petdepositamount', Customer.sr_petdepositamount);
        CustObj.Add('sr_constrmoddepositamount', Customer.sr_constrmoddepositamount);
        CustObj.Add('sr_paintwallpaperdepositamount', Customer.sr_paintwallpaperdepositamount);
        CustObj.Add('sr_stylingchairdepositamount', Customer.sr_stylingchairdepositamount);
    end;

    local procedure BuildLedgerObj(var CLE: Record "Cust. Ledger Entry") LedgerObj: JsonObject
    begin
        LedgerObj.Add('AccLedgerGUID', CLE."CRM AccountLedger ID");//NU 13112026
        LedgerObj.Add('BCEntryNo', CLE."Entry No.");
        LedgerObj.Add('AgreementID', Format(CLE."Agreement ID"));
        LedgerObj.Add('TransactionType', Format(CLE."Transaction Type"));
        LedgerObj.Add('documentNo', CLE."Document No.");
        LedgerObj.Add('CustomerNo', CLE."Customer No.");
        LedgerObj.Add('License', CLE.License);
        LedgerObj.Add('ExternalDocNo', CLE."External Document No.");
        LedgerObj.Add('PaymentStatus', Format(CLE."Payment Status"));
        LedgerObj.Add('PostingDate', Format(CLE."Posting Date", 0, 9));
        LedgerObj.Add('chargePaymentType', CLE."Charge/Payment Type");
        LedgerObj.Add('SrDescription', CLE.Sr_Description);
        LedgerObj.Add('Amount', CLE.Amount);
        LedgerObj.Add('CRMAutochargeTypeGUID', Format(CLE."CRM Account Charge Type GUID"));
        LedgerObj.Add('Open', CLE.Open);
        //LedgerObj.Add('Runningbalance', Format(CLE.RunningBalance));
        //LedgerObj.Add('Reversed', Format(CLE.Reversed));
        //NU 13112026
        LedgerObj.Add('Runningbalance', CLE.RunningBalance);
        LedgerObj.Add('Reversed', CLE.Reversed);
        //NU 13112026
    end;

    local procedure BuildStudioTransferReturn(FromCustomerNo: Code[20]; ToCustomerNo: Code[20]; FromPostingDate: Date; StatusCodeTxt: Text): Text
    var
        ResultObj: JsonObject;
        LedgerEntriesArr: JsonArray;
        CustomerArr: JsonArray;
        ResponseTxt: Text;
    begin
        // ledger entries of both customers in one array
        AddCLEEntriesToArr(LedgerEntriesArr, FromCustomerNo, FromPostingDate);
        AddCLEEntriesToArr(LedgerEntriesArr, ToCustomerNo, FromPostingDate);

        // customer balances of both customers in one array
        CustomerArr.Add(BuildCustomerBalanceObj(ToCustomerNo));
        CustomerArr.Add(BuildCustomerBalanceObj(FromCustomerNo));

        ResultObj.Add('Status', 'Success');
        ResultObj.Add('StatusCode', StatusCodeTxt);
        ResultObj.Add('PostedAt', Format(CurrentDateTime(), 0, 9));
        ResultObj.Add('ledgerEntries', LedgerEntriesArr);
        ResultObj.Add('customer', CustomerArr);
        ResultObj.WriteTo(ResponseTxt);
        exit(ResponseTxt);
    end;

    local procedure AddCLEEntriesToArr(var EntriesArr: JsonArray; CustomerNo: Code[20]; FromPostingDate: Date)
    var
        CLE: Record "Cust. Ledger Entry";
    begin
        CLE.SetCurrentKey("Customer No.", "Posting Date");
        CLE.SetRange("Customer No.", CustomerNo);
        CLE.SetFilter("Posting Date", '>=%1', FromPostingDate);
        CLE.SetAutoCalcFields(Amount, RunningBalance);
        if CLE.FindSet() then
            repeat
                EntriesArr.Add(BuildLedgerObj(CLE));
            until CLE.Next() = 0;
    end;
    //SRBC-544 End
    //SRBC-534 Start code optimization
    local procedure MarkCLEAsDeposited(EntryNoList: List of [Integer]; DepositDate: Date; DepositNo: Code[20])
    var
        CLE: Record "Cust. Ledger Entry";
        EntryNo: Integer;
    begin
        foreach EntryNo in EntryNoList do
            if CLE.Get(EntryNo) then begin
                CLE.Validate(sr_Deposited, true);
                //SRBC-346
                if CLE."Document Type" = CLE."Document Type"::Payment then begin
                    CLE.Validate("Payment Status", CLE."Payment Status"::Deposited);
                    CLE.Validate("Processing Status", CLE."Processing Status"::Processed);
                    CLE.Validate(Status, CLE.Status::Processed);
                end;
                //SRBC-366
                CLE."Deposit date" := DepositDate;
                CLE."Deposit No." := DepositNo;
                CLE.Modify();
            end;
    end;

    local procedure GetSalonSetup(): Boolean
    begin
        if not SalonSetup_gVar.Get() then
            exit(false);

        exit(true);
    end;
    //SRBC-534 End code optimization
    var
        AmtLbl: Label 'Amount';
        TempApplyingCustLedgEntry: Record "Cust. Ledger Entry" temporary;
        GenJnlLine: Record "Gen. Journal Line";
        CustLedgEntry: Record "Cust. Ledger Entry";
        GenJnlApply: Codeunit "Gen. Jnl.-Apply";
        CustEntrySetApplID: Codeunit "Cust. Entry-SetAppl.ID";
        CalcType: Enum "Customer Apply Calculation Type";
        ApplnCurrencyCode: Code[10];
        EarlierPostingDateErr: Label 'You cannot apply and post an entry to an entry with an earlier posting date.\\Instead, post the document of type %1 with the number %2 and then apply it to the document of type %3 with the number %4.', Comment = '%1 - document type, %2 - document number,%3 - document type,%4 - document number';
        RefundCLEntry: Record "Cust. Ledger Entry";
        TempCLE: Record "Cust. Ledger Entry" temporary;
        LastAppliedCLEEntryNo: Integer;
        SalonSetup_gVar: Record "Salon Republic Setup"; //SRBC-534 Code optimization 

}
