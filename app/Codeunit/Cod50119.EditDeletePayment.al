//SRBC-378 - AM - 25062025 - Created this CU to call the Procedure and update the value in table "Edit Delete Transactions Queue" from json payload
//         - SY - 07082025 - Did changes on procedure - EditDeleteTransaction for run Job Que 50027
//         - SY - 18082025 - Did changes in procedure - CreateJournal for create & post Gen Jnl
//SRBC-346 - AM - 07072025 - Done changes in Procedure ReverseCustomerLedgerEntries and ModifyReversalEntry to update Status and Processing status field
//SRBC-384 - AA - 16072025 - Added a new Procedure InsertPaymentEntriesFromJson to create payment entry in  Edit Delete Transactions Queue table
//SRBC-384 - AM - 17072025 - Added a new filter on edit trans queue table in EditDeleteTransaction procedure 
//SRBC-389 - SY - 24072025 - Did changes in procedure - EditDeleteTransaction for remove Stripe Payment Request List.
//SRBC-394 - SY - 18082025 - Added procedure - RemoveCLEEntryFromStripePaymentRequestList
//SRBC-428 - SY - 19092025 - Did changes in procedure - UnapplyCustomerLedgerEntries, ModifyReversalEntry for validate Transaction Type
//SRBC-439 - SY - 15102025 - Did changes in procedure - EditDeleteTransaction for update customer ledger entries
//         - SY - 18112025 - Added event - OnAfterModifyEvent of table - Edit Delete Transactions Queue for update CLE
//SRBC-446 - SY - 05112025 - Did changes in procedure - ModifyReversalEntry for skip modify Reversed CLE if posting date is in future date
//SRBC-446 - AM - 11112025 - Did changes in procedure - CreateJournal to update posting date while journal creation
//SRBC-459 - AM - 15122025 - Added a new procedure - CheckEpayStatus and did changes in procedure - EditDeleteTransaction 
//SRBC-464 - NT - 18122025 - Payment Method Code and Payment Status not updating - Did changes in CreateJournal procedure, Moved the Payment Method Code field assignment after other fields to prevent it being reset to BANK during Bal. Account validation.
//SRBC-467 - JSG - 08012026 -Did changes in procedures - UnapplyCustomerLedgerEntries to update Delete/Edit Payment Boolean in CLE for document type Refund.
//SRBC-455 - LB&NT - 16012025 - Did changes in procedure - InsertInEditDeletTransTable - Added the filter for refundtransaction boolean = false.
//SRBC-479 - JSG - 12022025 - Added trigger OnRun to call the EditDeleteTransaction procedure and done changes to Send Response immendiatly to BC API Calls before processing joural creation.
//SRBC-479 - SY - 19022026 - Did changes on procedure-InsertScheduledPaymentAndChargeInQueueTable for run procedure-CreateChargeAndPaymentJournals for create Journal on basis of boolean-"Create Charge/Payemnt Journal" of "Salon Setup"
//SRBC-479 - SY - 19022026 - Did changes on procedure-CreatePaymentJournal, CreateChargeJournal for update posting date
//SRBC-481 - SY - 25022026 - Did changes on procedure-InsertScheduledPaymentAndChargeInQueueTable for IsLastBatch boolean
//SRBC-480 - AM - 09032026 - Did changes in the procedure EditDeleteTransaction to update the fields of CLE while getting error in reversal
//SRBC-480 - SY - 31032026 - Did changes on procedure-EditDeleteTransaction called procedure-UnapplyCustomerLedgerEntries for unapply CLE, Did changes on procedure-UnapplyCustomerLedgerEntries, ModifyReversalEntry and ReverseCustomerLedgerEntries commented code of update CLE.
//SRBC-481 - AM - 26032026 - Did changes in the procedure CreateChargeAndPaymentJournals to use counter variable to avioid deadlock issues
//SRBC-481 - NT - 09042026 - Created InsertScheduledPaymentAndChargeInQueueTable_new and ProcessPayloadRecordIntoEditDelete procedures to process and store jsonpayload in blob field.
//SRBC-488 - SY - 13042026 - Did changes on procedure-InsertScheduledPaymentAndChargeInQueueTable added CopyStr function for field Sr_Description
//SRBC-481 - NT - 23042026 - Create ScheduleJobQueue procedure to insert data in edit delete table as per islastrow boolean.
//SRBC-352 - AM - 28042026 - Create a new procedure FlowFrequencyInEditDeleteQueue and did changes in the procedure CreateJournal, InsertScheduledPaymentAndChargeInQueueTable,ProcessPayloadRecordIntoEditDelete and in procedure while creating journal to flow frequency
//SRBC-352 - SY - 19052026 - Did changes on procedure-InsertScheduledPaymentAndChargeInQueueTable, based on salon setup's boolean it will insert data in Edit Delete Que List & Charge Payment Payload List
//SRBC-412 - AM - 04062026 - Did changes in the procedure InsertInEditDeletTransTable to insert the API log details
//SRBC-535 - SY - 04092026 - Did changes in the procedure InsertInEditDeletTransTable to update the log details table
//SRBC-534 - NU - 27102026 - Created a new procedure ValidateAndInsert To insert the record in edit and get respone and did changes in the procedure InsertInEditDeletTransTable
codeunit 50119 EditDeleteTransaction
{
    //SRBC-479 JSG 12022026 Start
    trigger OnRun()
    begin
        CreateChargeAndPaymentJournals();
    end;
    //SRBC-479 JSG 12022026 End
    procedure InsertInEditDeletTransTable(JsonPayload: Text) ReturnValue: text
    var
        CleEntryNo: Integer;
        EditTransaction_lBol: Boolean;
        DeleteTransaction_lBol: Boolean;
        JsonObject: JsonObject;
        JsonToken: JsonToken;
        EditDeleteTransQue_lRec: Record "Edit Delete Transactions Queue";
        CustLedEntry_lRec: Record "Cust. Ledger Entry";
        EditAmount_lDec: Decimal;
        PostingDate: Date;
        Reference_lTxt: Text;
        Notes_lTxt: Text;
        APILogmanagement: codeunit "API Log Management";//SRBC-412
        LogEntryNo: Integer; //SRBC-535 
        ErrorText: Text;//SRBC-534
    begin
        // APILogmanagement.InsertLogs(JsonPayload, 'InsertInEditDeletTransTable', '', 0); //SRBC-412 AM 04062026
        APILogmanagement.InsertLogs(JsonPayload, 'InsertInEditDeletTransTable', '', 0, LogEntryNo); //SRBC-535 

        //SRBC-534 Start
        // Clear(CleEntryNo);
        // Clear(EditTransaction_lBol);
        // Clear(DeleteTransaction_lBol);
        // Clear(EditAmount_lDec);
        // Clear(EditDeleteTransQue_lRec);
        // Clear(CustLedEntry_lRec);
        // Clear(JsonObject);
        // Clear(JsonToken);
        // PostingDate := 0D;
        // Notes_lTxt := '';
        // Reference_lTxt := '';

        // if not JsonObject.ReadFrom(JsonPayload) then
        //     exit('Invalid JSON format.');
        // if JsonObject.Get('cleEntryNo', JsonToken) then begin
        //     if not CustLedEntry_lRec.Get(JsonToken.AsValue().AsInteger()) then begin
        //         exit('There is no customer ledger entry for this entry no.')
        //     end else begin
        //         if CustLedEntry_lRec.Reversed then
        //             exit('Entry No. - ' + Format(CustLedEntry_lRec."Entry No.") + ' is already Edited/Deleted');
        //         CustLedEntry_lRec.CalcFields(Amount);
        //     end;
        // end;
        // if JsonObject.Get('reference', JsonToken) then
        //     if not JsonToken.AsValue().IsNull then
        //         Reference_lTxt := JsonToken.AsValue().AsText();
        // if JsonObject.Get('notes', JsonToken) then
        //     if not JsonToken.AsValue().IsNull then
        //         Notes_lTxt := JsonToken.AsValue().AsText();
        // if JsonObject.Get('editTransaction', JsonToken) then
        //     EditTransaction_lBol := JsonToken.AsValue().AsBoolean();
        // if JsonObject.Get('deleteTransaction', JsonToken) then
        //     DeleteTransaction_lBol := JsonToken.AsValue().AsBoolean();
        // if JsonObject.Get('postingDate', JsonToken) then
        //     PostingDate := JsonToken.AsValue().AsDate()
        // else
        //     exit('Posting date must have value.');
        // if (EditTransaction_lBol and DeleteTransaction_lBol) then
        //     exit('Both Edit and Delete transactions cannot be TRUE ');
        // if NOT (EditTransaction_lBol) and NOT (DeleteTransaction_lBol) then
        //     exit('Both Edit and Delete transactions cannot be FALSE ');
        // if JsonObject.Get('editedAmount', JsonToken) then
        //     EditAmount_lDec := JsonToken.AsValue().AsDecimal();
        // if (CustLedEntry_lRec."Document Type" = CustLedEntry_lRec."Document Type"::"Credit Memo") or (CustLedEntry_lRec."Document Type" = CustLedEntry_lRec."Document Type"::Payment) then
        //     EditAmount_lDec := -EditAmount_lDec;
        // if EditTransaction_lBol and (EditAmount_lDec = 0) then
        //     exit('Edit Amount must have value.');
        // if EditTransaction_lBol and (EditAmount_lDec <> 0) and (EditAmount_lDec = CustLedEntry_lRec.Amount) then
        //     exit('Edit Amount must be not equal to Customer Ledger Entries amount.');
        // EditDeleteTransQue_lRec.Init();
        // EditDeleteTransQue_lRec.Validate("CLE Entry No.", CustLedEntry_lRec."Entry No.");
        // EditDeleteTransQue_lRec.Validate("Edit Transaction", EditTransaction_lBol);
        // EditDeleteTransQue_lRec.Validate("Delete Transaction", DeleteTransaction_lBol);
        // EditDeleteTransQue_lRec.Validate("Edited Amount", EditAmount_lDec);
        // EditDeleteTransQue_lRec.Validate("Posting Date", PostingDate);
        // if Notes_lTxt <> '' then
        //     EditDeleteTransQue_lRec.Validate(Notes, Notes_lTxt);
        // if Reference_lTxt <> '' then
        //     EditDeleteTransQue_lRec.Validate(Reference, Reference_lTxt);
        // EditDeleteTransQue_lRec.Insert();
        // ReturnValue := 'Created-Successfully';
        // //SRBC-412 Start AM 04062026 
        // // APILogmanagement.InsertLogs(JsonPayload, 'InsertInEditDeletTransTable', ReturnValue, custLedEntry_lRec."Entry No."); //SRBC-412 NT 27052026
        // // APILogmanagement.UpdateAPILog('InsertInEditDeletTransTable', ReturnValue, custLedEntry_lRec."Entry No.");//SRBC-535 
        // APILogmanagement.UpdateAPILog('InsertInEditDeletTransTable', ReturnValue, custLedEntry_lRec."Entry No.", LogEntryNo);//SRBC-535
        //SRBC-412 End AM 04062026
        ErrorText := ValidateAndInsert(JsonPayload, CleEntryNo);
        if ErrorText <> '' then begin
            APILogmanagement.UpdateAPILogErrorMsg('InsertInEditDeletTransTable', ErrorText, LogEntryNo);
            Commit(); // keep the error result in the log
            Error(ErrorText); // returns HTTP 400 in Postman
        end;
        ReturnValue := 'Created-Successfully';
        APILogmanagement.UpdateAPILog('InsertInEditDeletTransTable', ReturnValue, CleEntryNo, LogEntryNo);
        //SRBC-534 End
    end;
    //SRBC-534 Start
    local procedure ValidateAndInsert(JsonPayload: Text; var CleEntryNo: Integer): Text
    var
        JsonObject: JsonObject;
        JsonToken: JsonToken;
        EditDeleteTransQue_lRec: Record "Edit Delete Transactions Queue";
        CustLedEntry_lRec: Record "Cust. Ledger Entry";
        EditTransaction_lBol: Boolean;
        DeleteTransaction_lBol: Boolean;
        EditAmount_lDec: Decimal;
        PostingDate: Date;
        Reference_lTxt: Text;
        Notes_lTxt: Text;
    begin
        CleEntryNo := 0;

        if not JsonObject.ReadFrom(JsonPayload) then
            exit('Invalid JSON format.');

        // Customer ledger entry
        if not JsonObject.Get('cleEntryNo', JsonToken) then
            exit('cleEntryNo is required.');
        if not CustLedEntry_lRec.Get(JsonToken.AsValue().AsInteger()) then
            exit('There is no customer ledger entry for this entry no.');
        CleEntryNo := CustLedEntry_lRec."Entry No.";
        if CustLedEntry_lRec.Reversed then
            exit('Entry No. - ' + Format(CustLedEntry_lRec."Entry No.") + ' is already Edited/Deleted');
        CustLedEntry_lRec.CalcFields(Amount);

        // Optional text fields
        if JsonObject.Get('reference', JsonToken) then
            if not JsonToken.AsValue().IsNull then
                Reference_lTxt := JsonToken.AsValue().AsText();
        if JsonObject.Get('notes', JsonToken) then
            if not JsonToken.AsValue().IsNull then
                Notes_lTxt := JsonToken.AsValue().AsText();

        // Flags
        if JsonObject.Get('editTransaction', JsonToken) then
            EditTransaction_lBol := JsonToken.AsValue().AsBoolean();
        if JsonObject.Get('deleteTransaction', JsonToken) then
            DeleteTransaction_lBol := JsonToken.AsValue().AsBoolean();

        // Posting date
        if not JsonObject.Get('postingDate', JsonToken) then
            exit('Posting date must have value.');
        PostingDate := JsonToken.AsValue().AsDate();

        if EditTransaction_lBol and DeleteTransaction_lBol then
            exit('Both Edit and Delete transactions cannot be TRUE.');
        if (not EditTransaction_lBol) and (not DeleteTransaction_lBol) then
            exit('Both Edit and Delete transactions cannot be FALSE.');

        // Amount
        if JsonObject.Get('editedAmount', JsonToken) then
            EditAmount_lDec := JsonToken.AsValue().AsDecimal();
        if CustLedEntry_lRec."Document Type" in [CustLedEntry_lRec."Document Type"::"Credit Memo",
                                                  CustLedEntry_lRec."Document Type"::Payment] then
            EditAmount_lDec := -EditAmount_lDec;

        if EditTransaction_lBol and (EditAmount_lDec = 0) then
            exit('Edit Amount must have value.');
        if EditTransaction_lBol and (EditAmount_lDec <> 0) and (EditAmount_lDec = CustLedEntry_lRec.Amount) then
            exit('Edit Amount must be not equal to Customer Ledger Entries amount.');

        // Insert into queue
        EditDeleteTransQue_lRec.Init();
        EditDeleteTransQue_lRec.Validate("CLE Entry No.", CustLedEntry_lRec."Entry No.");
        EditDeleteTransQue_lRec.Validate("Edit Transaction", EditTransaction_lBol);
        EditDeleteTransQue_lRec.Validate("Delete Transaction", DeleteTransaction_lBol);
        EditDeleteTransQue_lRec.Validate("Edited Amount", EditAmount_lDec);
        EditDeleteTransQue_lRec.Validate("Posting Date", PostingDate);
        if Notes_lTxt <> '' then
            EditDeleteTransQue_lRec.Validate(Notes, Notes_lTxt);
        if Reference_lTxt <> '' then
            EditDeleteTransQue_lRec.Validate(Reference, Reference_lTxt);
        EditDeleteTransQue_lRec.Insert();

        exit(''); // success
    end;
    //SRBC-534 End
    procedure EditDeleteTransaction() ReturnValue: Text
    var
        EditDeleteTransQue_lRec: Record "Edit Delete Transactions Queue";
        APIMgmt_lCu: Codeunit "API Management";
        CustLedgerEntry_lRec: Record "Cust. Ledger Entry";
        CustLedgerEntry1_lRec: Record "Cust. Ledger Entry";
        CustLedgerEntry2_lRec: Record "Cust. Ledger Entry";
        CustLedgerEntry3_lRec: Record "Cust. Ledger Entry";
        SalonSetup: Record "Salon Republic Setup";
        CustLedEntry: Record "Cust. Ledger Entry";//SRBC-439
        ErorLbl: Label 'Payment Status updated to %1. Failed to process Edit/Delete request.';//SRBC-459
    begin
        Clear(CustLedEntry);//SRBC-439
        Clear(CustLedgerEntry_lRec);
        Clear(CustLedgerEntry1_lRec);
        SalonSetup.Get();
        EditDeleteTransQue_lRec.Reset();
        EditDeleteTransQue_lRec.SetRange(Exclude, false);
        EditDeleteTransQue_lRec.SetFilter("No. of attempts", '<%1', SalonSetup."No. of attempts");
        EditDeleteTransQue_lRec.SetRange("Entry Type", EditDeleteTransQue_lRec."Entry Type"::" ");//SRBC-384 - AM
        EditDeleteTransQue_lRec.SetRange("Refund Transactions", false);//SRBC-455 - NT
        if EditDeleteTransQue_lRec.FindSet() then begin
            SICU.SkipCLEPostingDate(true);
            repeat
                CheckEditDeleteFailureCLE(EditDeleteTransQue_lRec);//SRBC-439
                RemoveStripePaymentRequestEntry(EditDeleteTransQue_lRec);//SRBC-389
                CustLedgerEntry_lRec.Reset();
                if CustLedgerEntry_lRec.get(EditDeleteTransQue_lRec."CLE Entry No.") then;
                if CheckEpayStatus(CustLedgerEntry_lRec) then begin //SRBC-459
                    if not EditDeleteTransQue_lRec.Unapplied then
                        EditDeleteTransQue_lRec.Unapplied := UnapplyCustomerLedgerEntries(CustLedgerEntry_lRec, EditDeleteTransQue_lRec);
                    if not EditDeleteTransQue_lRec.Unapplied then
                        EditDeleteTransQue_lRec.Validate("Error Message", GetLastErrorText);
                    CustLedgerEntry1_lRec.Reset();
                    if CustLedgerEntry1_lRec.Get(EditDeleteTransQue_lRec."CLE Entry No.") then;
                    if (EditDeleteTransQue_lRec.Unapplied) and (not EditDeleteTransQue_lRec.Reverse) then begin
                        EditDeleteTransQue_lRec.Reverse := ReverseCustomerLedgerEntries(CustLedgerEntry1_lRec, EditDeleteTransQue_lRec);
                        if not EditDeleteTransQue_lRec.Reverse then
                            EditDeleteTransQue_lRec.Validate("Error Message", GetLastErrorText);
                        if EditDeleteTransQue_lRec.Reverse then
                            if CustLedgerEntry3_lRec.Get(CustLedgerEntry1_lRec."Entry No.") then
                                ModifyReversalEntry(CustLedgerEntry3_lRec, EditDeleteTransQue_lRec);
                    end;
                    // Added the procedure to create journal and post it for edit amount
                    CustLedgerEntry2_lRec.Reset();
                    if CustLedgerEntry2_lRec.Get(EditDeleteTransQue_lRec."CLE Entry No.") then;
                    CustLedgerEntry2_lRec.CalcFields(Amount);
                    if (EditDeleteTransQue_lRec.Unapplied) and (EditDeleteTransQue_lRec.Reverse) then begin
                        if (EditDeleteTransQue_lRec."Edit Transaction") and (EditDeleteTransQue_lRec."Edited Amount" <> 0) and (EditDeleteTransQue_lRec."Edited Amount" <> CustLedgerEntry2_lRec.Amount) then begin
                            EditDeleteTransQue_lRec."Gnl. Creation" := CreateJournal(CustLedgerEntry2_lRec, EditDeleteTransQue_lRec);
                            if not EditDeleteTransQue_lRec."Gnl. Creation" then
                                EditDeleteTransQue_lRec.Validate("Error Message", GetLastErrorText);
                            EditDeleteTransQue_lRec."Template Name" := CustLedgerEntry2_lRec."Journal Templ. Name";
                            EditDeleteTransQue_lRec."Batch Name" := CustLedgerEntry2_lRec."Journal Batch Name";
                            EditDeleteTransQue_lRec."Document No." := CustLedgerEntry2_lRec."Document No.";
                        end;
                    end;
                    if EditDeleteTransQue_lRec."Edit Transaction" then begin
                        if SalonSetup."Post Edit Delete Transaction" then
                            EditDeleteTransQue_lRec.Exclude := (EditDeleteTransQue_lRec.Unapplied) and (EditDeleteTransQue_lRec.Reverse) and (EditDeleteTransQue_lRec."Gnl. Creation") and (EditDeleteTransQue_lRec."Gnl. Posted")
                        else
                            EditDeleteTransQue_lRec.Exclude := (EditDeleteTransQue_lRec.Unapplied) and (EditDeleteTransQue_lRec.Reverse) and (EditDeleteTransQue_lRec."Gnl. Creation");
                        if EditDeleteTransQue_lRec.Exclude then begin
                            if EditDeleteTransQue_lRec."Error Message" <> '' then
                                EditDeleteTransQue_lRec."Error Message" := '';
                        end;
                    end;
                    if EditDeleteTransQue_lRec."Delete Transaction" then begin
                        EditDeleteTransQue_lRec.Exclude := (EditDeleteTransQue_lRec.Unapplied) and (EditDeleteTransQue_lRec.Reverse);
                        if EditDeleteTransQue_lRec.Exclude then begin
                            if EditDeleteTransQue_lRec."Error Message" <> '' then
                                EditDeleteTransQue_lRec."Error Message" := '';
                        end;
                    end;
                    if not EditDeleteTransQue_lRec.Exclude then
                        EditDeleteTransQue_lRec."No. of attempts" += 1;
                    //SRBC-439 Start
                    if EditDeleteTransQue_lRec."No. of attempts" = SalonSetup."No. of attempts" then begin
                        EditDeleteTransQue_lRec.Exclude := true;
                        CustLedEntry.Reset();
                        if CustLedEntry.Get(EditDeleteTransQue_lRec."CLE Entry No.") then begin
                            CustLedEntry.Validate("Edit Delete Failed", true);
                            CustLedEntry.Validate("Edit Delete Failure Reason", EditDeleteTransQue_lRec."Error Message");
                            CustLedEntry.Modify();
                        end;
                        EditDeleteTransQue_lRec.Validate("Edit Delete Failed", true);
                    end;
                    //SRBC-439 End
                    EditDeleteTransQue_lRec.Modify();
                    Commit();
                    //SRBC-459 Start
                end else begin
                    EditDeleteTransQue_lRec.validate(Exclude, true);
                    EditDeleteTransQue_lRec.Validate("Error Message", StrSubstNo(ErorLbl, CustLedgerEntry_lRec."Payment Status"));
                    EditDeleteTransQue_lRec.Validate("Edit Delete Failed", true);
                    EditDeleteTransQue_lRec.Modify();
                    CustLedgerEntry_lRec.Validate("Edit Delete Failed", true);
                    CustLedgerEntry_lRec.Validate("Edit Delete Failure Reason", EditDeleteTransQue_lRec."Error Message");
                    CustLedgerEntry_lRec.Modify();
                end;
            //SRBC-459 End
            until EditDeleteTransQue_lRec.Next() = 0;
            SICU.SkipCLEPostingDate(false);//SRBC-301
        end;
    end;

    [TryFunction]
    local procedure UnapplyCustomerLedgerEntries(CLE: Record "Cust. Ledger Entry"; EditDeleteTransactionQueue: Record "Edit Delete Transactions Queue")
    var
        ApplicationEntryNo: Integer;
        CustEntryApplyPostedEntries: Codeunit "CustEntry-Apply Posted Entries";
        IsApplied_gBln: Boolean;
        UnapplyEntries: Codeunit "UnApply Entries";
        SingleInstanceMgt: Codeunit "Single Instance Mgt.";
        ModOriginalCLE: Record "Cust. Ledger Entry";
    begin
        //Unapply CLE
        ApplicationEntryNo := CustEntryApplyPostedEntries.FindLastApplEntry(CLE."Entry No.");
        if ApplicationEntryNo <> 0 then
            IsApplied_gBln := true;
        if IsApplied_gBln then
            UnapplyEntries.OnBeforeUnApplyValidation(CLE."Entry No.", false);
        SingleInstanceMgt.MultipleUnApply(false);
        SingleInstanceMgt.ClearAppliedEntryNo();
        //SRBC-480 Start
        //Updating CLE Boolean before Reversal.
        // ModOriginalCLE.Reset();
        // ModOriginalCLE.GET(CLE."Entry No.");
        // if ModOriginalCLE."Document Type" = ModOriginalCLE."Document Type"::"Credit Memo" then begin
        //     if EditDeleteTransactionQueue."Edit Transaction" then
        //         ModOriginalCLE."Edit Discount" := true;
        //     if EditDeleteTransactionQueue."Delete Transaction" then
        //         ModOriginalCLE."Delete Discount" := true;
        // end;
        // if ModOriginalCLE."Document Type" = ModOriginalCLE."Document Type"::Payment then begin
        //     if EditDeleteTransactionQueue."Edit Transaction" then
        //         ModOriginalCLE."Edit Payment" := true;
        //     if EditDeleteTransactionQueue."Delete Transaction" then
        //         ModOriginalCLE."Delete Payment" := true;
        // end;
        // if ModOriginalCLE."Document Type" = ModOriginalCLE."Document Type"::Invoice then begin
        //     if EditDeleteTransactionQueue."Edit Transaction" then
        //         ModOriginalCLE."Edit Charge" := true;
        //     if EditDeleteTransactionQueue."Delete Transaction" then
        //         ModOriginalCLE."Delete Charge" := true;
        // end;
        // //SRBC-467 JSG 08012026 Start
        // if ModOriginalCLE."Document Type" = ModOriginalCLE."Document Type"::Refund then begin
        //     if EditDeleteTransactionQueue."Edit Transaction" then
        //         ModOriginalCLE."Edit Payment" := true;
        //     if EditDeleteTransactionQueue."Delete Transaction" then
        //         ModOriginalCLE."Delete Payment" := true;
        // end;
        // //SRBC-467 JSG 08012026 End
        // ModOriginalCLE.Validate("Transaction Type", ModOriginalCLE."Transaction Type"::Adjustment);//SRBC-428
        // ModOriginalCLE."Payment Status" := ModOriginalCLE."Payment Status"::Adjustment;
        // ModOriginalCLE.Modify();
        //SRBC-480 End
    end;

    [TryFunction]
    local procedure ReverseCustomerLedgerEntries(var CLE: Record "Cust. Ledger Entry"; EditDeleteTransactionQueue: Record "Edit Delete Transactions Queue") //ReturnBol: Boolean  //Am - 25062025 added  return value 
    var
        ReversePaymentRecJournal: Codeunit "Reverse Payment Rec. Journal";
        ReversalEntry: Record "Reversal Entry";
        CustomCustomerLedgerEntry: Record "Custom CustLed Entry";
        ModOriginalCLE: Record "Cust. Ledger Entry";
        CalcRunningCustBalance: Codeunit "Calc. Running Cust. Balance";
        SICU: Codeunit "Single Instance Mgt.";//SRBC-480 
    begin
        SICU.UpdateOriginalOrReversalCLE(true);//SRBC-480 
        ReversePaymentRecJournal.ErrorIfEntryIsNotReversable(CLE);
        ReversalEntry.SetHideWarningDialogs;
        ReversalEntry.ReverseTransaction(CLE."Transaction No.");
        Clear(CalcRunningCustBalance);
        SICU.UpdateOriginalOrReversalCLE(false);//SRBC-480 
        CustomCustomerLedgerEntry.Reset();
        if CustomCustomerLedgerEntry.Get(CLE."Entry No.") then begin
            CustomCustomerLedgerEntry."Running Balance" := 0;
            CustomCustomerLedgerEntry.Modify(true);
        end;
        //SRBC-480 Start
        // ModOriginalCLE.Reset();
        // if ModOriginalCLE.get(CLE."Entry No.") then begin
        //     //SRBC-480 Start
        //     if ModOriginalCLE."Document Type" = ModOriginalCLE."Document Type"::"Credit Memo" then begin
        //         if EditDeleteTransactionQueue."Edit Transaction" then
        //             ModOriginalCLE."Edit Discount" := true;
        //         if EditDeleteTransactionQueue."Delete Transaction" then
        //             ModOriginalCLE."Delete Discount" := true;
        //     end;
        //     if ModOriginalCLE."Document Type" = ModOriginalCLE."Document Type"::Payment then begin
        //         if EditDeleteTransactionQueue."Edit Transaction" then
        //             ModOriginalCLE."Edit Payment" := true;
        //         if EditDeleteTransactionQueue."Delete Transaction" then
        //             ModOriginalCLE."Delete Payment" := true;
        //     end;
        //     if ModOriginalCLE."Document Type" = ModOriginalCLE."Document Type"::Invoice then begin
        //         if EditDeleteTransactionQueue."Edit Transaction" then
        //             ModOriginalCLE."Edit Charge" := true;
        //         if EditDeleteTransactionQueue."Delete Transaction" then
        //             ModOriginalCLE."Delete Charge" := true;
        //     end;
        //     if ModOriginalCLE."Document Type" = ModOriginalCLE."Document Type"::Refund then begin
        //         if EditDeleteTransactionQueue."Edit Transaction" then
        //             ModOriginalCLE."Edit Payment" := true;
        //         if EditDeleteTransactionQueue."Delete Transaction" then
        //             ModOriginalCLE."Delete Payment" := true;
        //     end;

        //     ModOriginalCLE.Validate("Transaction Type", ModOriginalCLE."Transaction Type"::Adjustment);
        //     //SRBC-480 End
        //     ModOriginalCLE.Validate("Payment Status", ModOriginalCLE."Payment Status"::Adjustment);
        //     //SRBC-346 - AM - Start
        //     ModOriginalCLE.Validate(Status, ModOriginalCLE.Status::Processed);
        //     ModOriginalCLE.Validate("Processing Status", ModOriginalCLE."Processing Status"::Processed);
        //     //SRBC-346 - AM - End
        //     ModOriginalCLE.Modify;
        // end;
        //SRBC-480 End
    end;

    procedure ModifyReversalEntry(CLE: Record "Cust. Ledger Entry"; EditDeleteTransactionQueue: Record "Edit Delete Transactions Queue") //returnvalue: text
    var
        ModReverseCLE: Record "Cust. Ledger Entry";
        ReverseCustomCLE: Record "Custom CustLed Entry";
    begin
        //SRBC-480 Start
        // Clear(ModReverseCLE);
        // Clear(ReverseCustomCLE);
        // ModReverseCLE.Reset();
        // ModReverseCLE.SetRange("Reversed Entry No.", CLE."Entry No.");
        // if ModReverseCLE.FindFirst() then begin //AM
        //     if ModReverseCLE."Document Type" = ModReverseCLE."Document Type"::"Credit Memo" then begin
        //         if EditDeleteTransactionQueue."Edit Transaction" then
        //             ModReverseCLE."Edit Discount" := true;
        //         if EditDeleteTransactionQueue."Delete Transaction" then
        //             ModReverseCLE."Delete Discount" := true;
        //     end;
        //     if ModReverseCLE."Document Type" = ModReverseCLE."Document Type"::Payment then begin
        //         if EditDeleteTransactionQueue."Edit Transaction" then
        //             ModReverseCLE."Edit Payment" := true;
        //         if EditDeleteTransactionQueue."Delete Transaction" then
        //             ModReverseCLE."Delete Payment" := true;
        //     end;
        //     if ModReverseCLE."Document Type" = ModReverseCLE."Document Type"::Invoice then begin
        //         if EditDeleteTransactionQueue."Edit Transaction" then
        //             ModReverseCLE."Edit Charge" := true;
        //         if EditDeleteTransactionQueue."Delete Transaction" then
        //             ModReverseCLE."Delete Charge" := true;
        //     end;
        //     ModReverseCLE.Validate("Transaction Type", ModReverseCLE."Transaction Type"::Adjustment);//SRBC-428
        //     ModReverseCLE."Payment Status" := ModReverseCLE."Payment Status"::Adjustment;
        //     //SRBC-346 - AM - Start
        //     ModReverseCLE.Validate(Status, ModReverseCLE.Status::Processed);
        //     ModReverseCLE.Validate("Processing Status", ModReverseCLE."Processing Status"::Processed);
        //     //SRBC-346 - AM - End
        //     ModReverseCLE.Modify();
        //SRBC-480 End
        if CLE."Posting Date" <= WorkDate() then//SRBC-446
            APIManagement_gCU.UpdateFindEntries(ModReverseCLE);
        // end;

        if ReverseCustomCLE.Get(ModReverseCLE."Entry No.") then begin
            ReverseCustomCLE."Running Balance" := 0;
            ReverseCustomCLE.Modify(true);
        end;
        // returnvalue := 'ModifyReversalEntry';
    end;

    [TryFunction]
    procedure CreateJournal(CLE_vRec: Record "Cust. Ledger Entry"; var EditDeleteTrans: Record "Edit Delete Transactions Queue")
    var
        GenJnlLine_lRec: Record "Gen. Journal Line";
        GenJnlLine1: Record "Gen. Journal Line";
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        LineNo: Integer;
        NoSeriesMgt: Codeunit "No. Series";
        NextDocNo: Code[50];
        GenJnlBatch: Record "Gen. Journal Batch";
        _SalesGenJnlPost: Dictionary of [Integer, Text];
        _CashRcptGenJnlPost: Dictionary of [Integer, Text];
        _SalesGenJnlPost_bool: Boolean;
        _CashRcptGenJnlPost_bool: Boolean;
        _CustomGenJnlBatchPost: Codeunit "Gen Batch Post Error Handling";
        SalonSetup: Record "Salon Republic Setup";
        SalesJournal_Dict: Dictionary of [Integer, Text];
    begin
        Clear(LineNo);
        Clear(GenJnlLine_lRec);
        Clear(GenJnlBatch);
        NextDocNo := '';
        LineNo := 0;

        if not EditDeleteTrans."Gnl. Creation" then begin
            GenJnlLine1.Reset();
            GenJnlLine1.SetRange("Journal Template Name", CLE_vRec."Journal Templ. Name");
            GenJnlLine1.SetRange("Journal Batch Name", CLE_vRec."Journal Batch Name");
            if GenJnlLine1.FindLast() then
                LineNo := GenJnlLine1."Line No." + 10000
            else
                LineNo := 10000;
            GenJnlBatch.Get(CLE_vRec."Journal Templ. Name", CLE_vRec."Journal Batch Name");
            NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);
            GenJnlLine_lRec.Init();
            GenJnlLine_lRec.Validate("Journal Template Name", CLE_vRec."Journal Templ. Name");
            GenJnlLine_lRec.Validate("Journal Batch Name", CLE_vRec."Journal Batch Name");
            GenJnlLine_lRec.validate("Line No.", LineNo);
            GenJnlLine_lRec.validate("Document Type", CLE_vRec."Document Type");
            //SRBC-446 Start
            // GenJnlLine_lRec.Validate("Posting Date", EditDeleteTrans."Posting Date");
            if CLE_vRec."Posting Date" < WorkDate() then
                GenJnlLine_lRec.Validate("Posting Date", EditDeleteTrans."Posting Date")
            else
                GenJnlLine_lRec.Validate("Posting Date", CLE_vRec."Posting Date");
            //SRBC-446 End
            // GenJnlLine_lRec.Validate("Payment Method Code", CLE_vRec."Payment Method Code");//SRBC-464 - 18122025
            GenJnlLine_lRec.Validate("Charge Payment Type", CLE_vRec."Charge/Payment Type");
            GenJnlLine_lRec.Validate("Account Type", GenJnlLine_lRec."Account Type"::Customer);
            GenJnlLine_lRec.Validate("Account No.", CLE_vRec."Customer No.");
            GenJnlLine_lRec.Validate(Amount, EditDeleteTrans."Edited Amount");
            GenJnlLine_lRec.Validate("Bal. Account Type", CLE_vRec."Bal. Account Type");
            GenJnlLine_lRec.Validate("Bal. Account No.", CLE_vRec."Bal. Account No.");
            GenJnlLine_lRec.Validate("Payment Method Code", CLE_vRec."Payment Method Code");//SRBC-464 - 18122025
            GenJnlLine_lRec.Validate(License, CLE_vRec.License);
            GenJnlLine_lRec.Validate("Banking Account Info", CLE_vRec."Banking Account Info");
            GenJnlLine_lRec.Validate("Queue Table Entry No.", EditDeleteTrans."Entry No.");//SRBC-378 - 18082025
            if EditDeleteTrans.Reference <> '' then
                GenJnlLine_lRec.Validate("External Document No.", EditDeleteTrans.Reference)
            else
                GenJnlLine_lRec.Validate("External Document No.", CLE_vRec."External Document No.");
            if EditDeleteTrans.Notes <> '' then
                GenJnlLine_lRec.Validate(Sr_Description, EditDeleteTrans.Notes)
            else
                GenJnlLine_lRec.Validate(Sr_Description, CLE_vRec.Sr_Description);
            GenJnlLine_lRec.Validate("Document No.", NextDocNo);
            GenJnlLine_lRec.Validate(Frequency, CLE_vRec.Frequency);//SRBC-352 29042026
            GenJnlLine_lRec.Insert();
            Commit();
        end;
        if not EditDeleteTrans."Gnl. Posted" then begin
            if EditDeleteTrans."Gnl. Creation" then begin
                GenJnlBatch.Get(CLE_vRec."Journal Templ. Name", CLE_vRec."Journal Batch Name");
                GenJnlLine_lRec.Reset();
                GenJnlLine_lRec.SetRange("Journal Template Name", CLE_vRec."Journal Templ. Name");
                GenJnlLine_lRec.SetRange("Journal Batch Name", CLE_vRec."Journal Batch Name");
                GenJnlLine_lRec.SetRange("Queue Table Entry No.", EditDeleteTrans."Entry No.");//SRBC-378 - 18082025
                if not GenJnlLine_lRec.FindFirst() then begin//SRBC-378 - 18082025
                    EditDeleteTrans."Gnl. Posted" := true;
                    exit;//SRBC-378 - 18082025
                end;//SRBC-378 - 18082025
            end;
            SalonSetup.Get();
            if SalonSetup."Post Edit Delete Transaction" then begin
                if GenJnlBatch."Skip Error lines" then begin
                    _SalesGenJnlPost := _CustomGenJnlBatchPost.GenJnlPostProcess(GenJnlLine_lRec, false, GenJnlPostBatch);
                    if Evaluate(_SalesGenJnlPost_bool, _SalesGenJnlPost.Get(1)) then
                        if _SalesGenJnlPost_bool then begin
                            //SRBC-378 - Start 18082025
                            GenJnlLine_lRec.Reset();
                            GenJnlLine_lRec.SetRange("Journal Template Name", CLE_vRec."Journal Templ. Name");
                            GenJnlLine_lRec.SetRange("Journal Batch Name", CLE_vRec."Journal Batch Name");
                            GenJnlLine_lRec.SetRange("Queue Table Entry No.", EditDeleteTrans."Entry No.");
                            if GenJnlLine_lRec.FindFirst() then
                                EditDeleteTrans.Validate("Error Message", _SalesGenJnlPost.Get(2))
                            else
                                EditDeleteTrans."Gnl. Posted" := true;
                            //SRBC-378 - End 18082025
                        end else
                            EditDeleteTrans."Gnl. Posted" := true;
                end else
                    if not GenJnlPostBatch.RUN(GenJnlLine_lRec) then
                        EditDeleteTrans.Validate("Error Message", GetLastErrorText)
                    else
                        EditDeleteTrans."Gnl. Posted" := true;
            end;
        end;
    end;
    //SRBC-384 Start

    //SRBC-481 Start NT22042026
    //SRBC-352 Start
    procedure InsertScheduledPaymentAndChargeInQueueTable(JsonPayload: Text): text
    var
        SalonSetup: Record "Salon Republic Setup";
    begin
        SalonSetup.Get();
        if SalonSetup."Charge Payment Payload" then
            exit(InsertScheduledPaymentAndChargeInChargePaymentPayloadList(JsonPayload))
        else
            exit(InsertScheduledPaymentAndChargeInEditDeleteQueueList(JsonPayload));
    end;
    //SRBC-352 End

    // procedure InsertScheduledPaymentAndChargeInQueueTable(JsonPayload: Text) ReturnValue: text //SRBC-352 19052026
    procedure InsertScheduledPaymentAndChargeInEditDeleteQueueList(JsonPayload: Text) ReturnValue: text
    var
        JsonObject: JsonObject;
        JsonToken: JsonToken;
        JsonObject2: JsonObject;
        JsonToken2: JsonToken;
        EditDeleteTransQue_lRec: Record "Edit Delete Transactions Queue";
        JsonArray: JsonArray;
        JsonObject1: JsonObject;
        I: Integer;
        AccountType: Enum "Gen. Journal Account Type";
        AccountNo: Code[20];
        JournalTemplateName: Code[10];
        JournalBatchName: Code[10];
        DocumentType: Enum "Gen. Journal Document Type";
        SR_Description: Text;//SRBC-488
        FromPowerFlow: Boolean;
        BalAccountNo: Code[20];
        BalAccountType: Enum "Gen. Journal Account Type";
        License: Guid;
        License_lText: Text;
        PaymentMethodCode: Code[10];
        ChargePaymentType: Code[50];
        BankingAccountInfo: Guid;
        BankingAccountInfo_lText: Text;
        EpaymentSchedule: Boolean;
        PostingDate: Date;
        GJL: Record "Gen. Journal Line";
        Customer_lRec: Record Customer;
        Amount: Decimal;
        IsCharge: Boolean;
        IsPayment: Boolean;
        GenJournalLine: Record "Gen. Journal Line";
        Test_Text: Text[100];
        // Amount: Decimal;
        PostingDate_lText: Text;
        DocumentType_lText: Text;
        AccountType_lText: Text;
        BalAccType_lText: Text;
        BalAccNo_lText: Text;
        Amount_lText: Text;
        EpaymentSchedule_lText: Text;
        ConvFee: Decimal;
        SalonSetUp: Record "Salon Republic Setup";//SRBC-479
        IslastBatch: Boolean;//SRBC-481
        JobQueEntry: Record "Job Queue Entry";//SRBC-481
        IslastRow: Boolean;//SRBC-481
        Frequency: Text; //SRBC-352
    begin
        // GJL."Payment Method Code"
        Clear(JsonObject);
        Clear(JsonToken);
        Clear(JsonArray);
        Clear(JsonObject1);
        Clear(IsCharge);
        Clear(IsPayment);
        Clear(IslastBatch);//SRBC-481
        Clear(IslastRow);//SRBC-481
        Clear(Frequency);//SRBC-352
        if not JsonObject.ReadFrom(JsonPayload) then
            Error('Invalid JSON format.');
        if JsonObject.Get('isPayment', JsonToken2) then
            IsPayment := JsonToken2.AsValue().AsBoolean();
        if JsonObject.Get('isCharge', JsonToken2) then
            IsCharge := JsonToken2.AsValue().AsBoolean();
        if (IsCharge and IsPayment) then
            Error('Both boolan IsCharge or IsPayment can not be true');//SRBC-481
        if (not IsCharge and not IsPayment) then
            Error('Both boolan IsCharge or IsPayment can not be false');//SRBC-481
        if JsonObject.Get('bulkinsert', JsonToken) then begin
            JsonArray := JsonToken.AsArray();
            for I := 0 to (JsonArray.Count() - 1) do begin
                clear(AccountType);
                clear(AccountNo);
                clear(JournalTemplateName);
                clear(JournalBatchName);
                clear(DocumentType);
                clear(SR_Description);
                clear(FromPowerFlow);
                clear(BalAccountNo);
                clear(BalAccountType);
                clear(License);
                clear(PaymentMethodCode);
                clear(ChargePaymentType);
                clear(BankingAccountInfo);
                clear(EpaymentSchedule);
                clear(PostingDate);
                clear(Amount);
                Clear(PostingDate_lText);
                Clear(Customer_lRec);
                Clear(DocumentType_lText);
                Clear(AccountType_lText);
                Clear(BalAccType_lText);
                Clear(BalAccNo_lText);
                Clear(Amount_lText);
                Clear(BankingAccountInfo_lText);
                Clear(License_lText);
                Clear(EpaymentSchedule_lText);
                Clear(ConvFee);

                JsonArray.Get(I, JsonToken);
                JsonObject1 := JsonToken.AsObject();

                if JsonObject1.Get('accounttype', JsonToken) then begin
                    AccountType_lText := DelChr(JsonToken.AsValue().AsText(), '=', '"');
                    if AccountType_lText <> '' then
                        Evaluate(AccountType, JsonToken.AsValue().AsText());
                end else
                    Error('Account Type must have value.');

                if JsonObject1.Get('accountno', JsonToken) then begin
                    AccountNo := JsonToken.AsValue().AsText();
                    if not Customer_lRec.get(AccountNo) then
                        Error('Customer No. - %1  does not exist in BC', AccountNo)
                end else
                    Error('Account No must have value.');

                if JsonObject1.Get('postingdate', JsonToken) then begin
                    PostingDate_lText := JsonToken.AsValue().AsText();
                    PostingDate_lText := DelChr(PostingDate_lText, '=', '"');
                    if PostingDate_lText <> '' then
                        PostingDate := JsonToken.AsValue().AsDate();
                end else
                    Error('Posting Date must have value.');

                if JsonObject1.Get('documenttype', JsonToken) then begin
                    DocumentType_lText := DelChr(JsonToken.AsValue().AsText(), '=', '"');
                    if DocumentType_lText <> '' then
                        Evaluate(DocumentType, DocumentType_lText);
                end else
                    Error('Document Type must have value.');

                if JsonObject1.Get('Sr_Description', JsonToken) then
                    SR_Description := JsonToken.AsValue().AsText();

                if JsonObject1.Get('frompowerflow', JsonToken) then
                    FromPowerFlow := JsonToken.AsValue().AsBoolean();

                if JsonObject1.Get('balaccounttype', JsonToken) then begin
                    BalAccType_lText := DelChr(JsonToken.AsValue().AsText(), '=', '"');
                    if BalAccType_lText <> '' then
                        Evaluate(BalAccountType, JsonToken.AsValue().AsText());
                end else
                    Error('Balance Account Type must have value.');

                if JsonObject1.Get('balaccountno', JsonToken) then begin
                    BalAccNo_lText := DelChr(JsonToken.AsValue().AsText(), '=', '"');
                    if BalAccNo_lText <> '' then
                        BalAccountNo := JsonToken.AsValue().AsText();
                end else
                    Error('Balance Account No must have value.');

                if JsonObject1.Get('amount', JsonToken) then begin
                    Amount_lText := DelChr(JsonToken.AsValue().AsText(), '=', '"');
                    if Amount_lText <> '' then
                        Amount := JsonToken.AsValue().AsDecimal();
                end else
                    Error('Amount must have value.');

                if JsonObject1.Get('license', JsonToken) then begin
                    if not JsonToken.AsValue().IsNull then begin
                        License_lText := JsonToken.AsValue().AsText();
                        if License_lText <> '' then
                            License := JsonToken.AsValue().AsText();
                    end;
                end;
                if JsonObject1.Get('chargepaymenttype', JsonToken) then
                    ChargePaymentType := JsonToken.AsValue().AsText();

                if JsonObject1.Get('paymentmethodcode', JsonToken) then
                    PaymentMethodCode := JsonToken.AsValue().AsText();

                if JsonObject1.Get('bankingaccountinfo', JsonToken) then begin
                    if not JsonToken.AsValue().IsNull then begin
                        BankingAccountInfo_lText := JsonToken.AsValue().AsText();
                        if BankingAccountInfo_lText <> '' then
                            BankingAccountInfo := JsonToken.AsValue().AsText();
                    end;
                end;
                if JsonObject1.Get('epaymentschedule', JsonToken) then begin
                    EpaymentSchedule_lText := DelChr(JsonToken.AsValue().AsText(), '=', '"');
                    if EpaymentSchedule_lText <> '' then
                        EpaymentSchedule := JsonToken.AsValue().AsBoolean();
                end;
                if JsonObject1.Get('convenienceFeeAmount', JsonToken) then
                    ConvFee := JsonToken.AsValue().AsDecimal();
                //SRBC-352 Start 28042026
                if JsonObject1.Get('frequency', JsonToken) then begin
                    Frequency := JsonToken.AsValue().AsText();
                    if Frequency = '' then
                        Error('Frequency must have a value');
                end else
                    Error('In payload frequency key is missing.');
                //SRBC-352 End 28042026
                //SRBC-481 Start 
                if JsonObject1.Get('islastrow', JsonToken) then
                    IslastRow := JsonToken.AsValue().AsBoolean()
                else
                    exit('IslastRow is a boolean, it must be true or false');
                //SRBC-481 End

                Clear(EditDeleteTransQue_lRec);
                EditDeleteTransQue_lRec.Init();
                EditDeleteTransQue_lRec.Validate("Account Type", AccountType);
                EditDeleteTransQue_lRec.Validate("Account No.", AccountNo);
                EditDeleteTransQue_lRec.Validate("Template Name", JournalTemplateName);
                EditDeleteTransQue_lRec.Validate("Batch Name", JournalBatchName);
                EditDeleteTransQue_lRec.Validate("Posting Date", PostingDate);
                EditDeleteTransQue_lRec.Validate("Document Type", DocumentType);
                // EditDeleteTransQue_lRec.Validate(Sr_Description, SR_Description);//SRBC-488
                EditDeleteTransQue_lRec.Validate(Sr_Description, CopyStr(SR_Description, 1, 2048));//SRBC-488
                EditDeleteTransQue_lRec.Validate("From Power Flow", FromPowerFlow);
                EditDeleteTransQue_lRec.Validate("Bal. Account No.", BalAccountNo);
                EditDeleteTransQue_lRec.Validate(Bal_Account_Type, BalAccountType);
                EditDeleteTransQue_lRec.Validate(Amount, Amount);
                EditDeleteTransQue_lRec.Validate(License, License);
                EditDeleteTransQue_lRec.Validate("Charge Payment Type", ChargePaymentType);
                EditDeleteTransQue_lRec.Validate("Payment Method Code", PaymentMethodCode);
                EditDeleteTransQue_lRec.Validate("Banking Account Info", BankingAccountInfo);
                EditDeleteTransQue_lRec.Validate(Epayment_Schedule, EpaymentSchedule);
                if IsPayment then
                    EditDeleteTransQue_lRec.Validate("Entry Type", EditDeleteTransQue_lRec."Entry Type"::Payment)
                else
                    EditDeleteTransQue_lRec.Validate("Entry Type", EditDeleteTransQue_lRec."Entry Type"::Charge);
                EditDeleteTransQue_lRec.Validate("Schedule Charges And Payment", true);
                EditDeleteTransQue_lRec.Validate("Conv. Fee", ConvFee);
                FlowFrequencyInEditDeleteQueue(Frequency, EditDeleteTransQue_lRec);//SRBC-352
                EditDeleteTransQue_lRec.Insert(true);
            end;
            //SRBC-481 Start
            //SRBC-479 Start
            ReturnValue := 'Data inserted-Successfully in Transaction table';
            //if IslastBatch then begin
            if IslastRow then begin //SRBC-481
                SalonSetUp.Get();
                if SalonSetUp."Create Charge/Payemnt Journal" then begin
                    // CreateChargeAndPaymentJournals();
                    //SRBC-479 End
                    JobQueEntry.Reset();
                    JobQueEntry.SetRange("Object ID to Run", 50121);
                    JobQueEntry.SetRange("Object Type to Run", JobQueEntry."Object Type to Run"::Codeunit);
                    if JobQueEntry.FindFirst() then begin
                        //SRBC-481 Start
                        if JobQueEntry.Status = JobQueEntry.Status::"In Process" then begin
                            repeat
                                Sleep(SalonSetUp."Minute for RUN Charge/Payment" * 60 * 1000);
                            until JobQueEntry.Status <> JobQueEntry.Status::"In Process";
                        end;
                        if JobQueEntry.Status = JobQueEntry.Status::"On Hold" then
                            exit;
                        if (JobQueEntry.Status <> JobQueEntry.Status::"On Hold") or (JobQueEntry.Status <> JobQueEntry.Status::"In Process") then begin
                            JobQueEntry.Status := JobQueEntry.Status::"On Hold";
                            JobQueEntry.Modify();
                            if not JobQueEntry.Scheduled then
                                JobQueEntry.Scheduled := true;
                            if not JobQueEntry."Recurring Job" then
                                JobQueEntry."Recurring Job" := true;
                            JobQueEntry.Validate("Starting Time", 0T);
                            JobQueEntry.Validate("Earliest Start Date/Time", CurrentDateTime + (SalonSetUp."Minute for RUN Charge/Payment" * 60 * 1000));
                            JobQueEntry.Validate(Status, JobQueEntry.Status::Ready);
                            JobQueEntry.Modify(true);
                        end;//SRBC-481 End
                    end;
                end;
            end;
            //SRBC-481 End
        end else
            Error('Json tag is missing.');
    end;
    //SRBC-481 End NT22042026

    procedure CreateChargeAndPaymentJournals() ReturnValue: Text
    var
        EditDeleteTransQue_lRec: Record "Edit Delete Transactions Queue";
        SrSetUp_lRec: Record "Salon Republic Setup";
        CustLedgerEntry: Record "Cust. Ledger Entry";//SRBC-479 
    begin
        SrSetUp_lRec.Get();
        SrSetUp_lRec.TestField("Schedule Charge Batch");
        SrSetUp_lRec.TestField("Schedule Charge Template");
        SrSetUp_lRec.TestField("Schedule Payment Batch");
        SrSetUp_lRec.TestField("Schedule Payment Template");
        EditDeleteTransQue_lRec.Reset();
        EditDeleteTransQue_lRec.SetRange("Gnl. Creation", false);
        EditDeleteTransQue_lRec.SetRange("Schedule Charges And Payment", true);
        EditDeleteTransQue_lRec.SetRange(Exclude, false);
        EditDeleteTransQue_lRec.SetRange("Gnl. Posted", false);
        EditDeleteTransQue_lRec.SetFilter("Entry Type", '<>%1', EditDeleteTransQue_lRec."Entry Type"::" ");
        if EditDeleteTransQue_lRec.FindSet() then begin
            repeat
                //SRBC-479 Start
                CustLedgerEntry.Reset();
                CustLedgerEntry.SetRange("Queue Table Entry No.", EditDeleteTransQue_lRec."Entry No.");
                if not CustLedgerEntry.FindFirst() then begin
                    if (EditDeleteTransQue_lRec."Entry Type" = EditDeleteTransQue_lRec."Entry Type"::Payment) and (EditDeleteTransQue_lRec."Conv. Fee" > 0) then begin
                        EditDeleteTransQue_lRec."Conv. Fee Gnl. Creation" := CreateConvFeeJournal(EditDeleteTransQue_lRec);
                        EditDeleteTransQue_lRec."Gnl. Creation" := CreatePaymentJournal(EditDeleteTransQue_lRec);
                    end else
                        if (EditDeleteTransQue_lRec."Entry Type" = EditDeleteTransQue_lRec."Entry Type"::Payment) and (EditDeleteTransQue_lRec."Conv. Fee" <= 0) then
                            EditDeleteTransQue_lRec."Gnl. Creation" := CreatePaymentJournal(EditDeleteTransQue_lRec)
                        else if EditDeleteTransQue_lRec."Entry Type" = EditDeleteTransQue_lRec."Entry Type"::Charge then
                            EditDeleteTransQue_lRec."Gnl. Creation" := CreateChargeJournal(EditDeleteTransQue_lRec);
                    if (EditDeleteTransQue_lRec."Gnl. Creation") or (EditDeleteTransQue_lRec."Conv. Fee Gnl. Creation") then begin
                        EditDeleteTransQue_lRec.Modify();
                    end;
                end;//SRBC-479 End
            until EditDeleteTransQue_lRec.Next() = 0;
            if (EditDeleteTransQue_lRec."Gnl. Creation") or (EditDeleteTransQue_lRec."Conv. Fee Gnl. Creation") then//SRBC-479
                ReturnValue := 'General Journal Created successfully'
            else
                ReturnValue := GetLastErrorText();
        end;
    end;

    [TryFunction]
    procedure CreateChargeJournal(var EditDeleteTransQue_vRec: Record "Edit Delete Transactions Queue")
    var
        GenJournalLine: Record "Gen. Journal Line";
        LineNo: Integer;
        SalOnRepublicSetup: Record "Salon Republic Setup";
        GenJnlLine1: Record "Gen. Journal Line";
        GenJnlBatch: Record "Gen. Journal Batch";
        //START - BC26_NT_12092025 - Codeunit 'NoSeriesManagement' is marked for removal
        NoSeries_lcdu: Codeunit "No. Series";
        //NoSeriesMgt: Codeunit NoSeriesManagement;
        //END - BC26_NT_12092025
        NextDocNo: Code[50];
        NextDocNo2: Code[50];
        PaymentMethod_lRec: Record "Payment Method";
        BankingAccountInfo_lRec: Record "Banking Account Info";
    begin
        LineNo := 0;
        Clear(NextDocNo);
        Clear(GenJnlLine1);
        Clear(GenJournalLine);
        Clear(GenJnlBatch);
        PaymentMethod_lRec.Reset();
        BankingAccountInfo_lRec.Reset();
        SalOnRepublicSetup.Get();
        GenJnlLine1.Reset();
        GenJnlLine1.SetRange("Journal Template Name", SalOnRepublicSetup."Schedule Charge Template");
        GenJnlLine1.SetRange("Journal Batch Name", SalOnRepublicSetup."Schedule Charge Batch");
        if GenJnlLine1.FindLast() then begin
            LineNo := GenJnlLine1."Line No." + 10000;
            NextDocNo2 := IncStr(GenJnlLine1."Document No.");
        end else
            LineNo := 10000;
        GenJnlBatch.Get(SalOnRepublicSetup."Schedule Charge Template", SalOnRepublicSetup."Schedule Charge Batch");
        if NextDocNo2 = '' then begin
            if NextDocNo <> '' then
                //START - BC26_NT_12092025 - Method 'GetNextNo' is marked for removal
                //NextDocNo := NoSeriesMgt.GetNextNo(NextDocNo, Today, FALSE)
                NextDocNo := NoSeries_lcdu.GetNextNo(NextDocNo, Today)
            else
                //NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);
                NextDocNo := NoSeries_lcdu.GetNextNo(GenJnlBatch."No. Series", Today);
            //END - BC26_NT_12092025
        end else
            NextDocNo := NextDocNo2;
        Clear(GenJournalLine);
        GenJournalLine.Init();
        GenJournalLine.Validate("Journal Template Name", SalOnRepublicSetup."Schedule Charge Template");
        GenJournalLine.Validate("Journal Batch Name", SalOnRepublicSetup."Schedule Charge Batch");
        GenJournalLine.Validate("Line No.", LineNo);
        GenJournalLine.validate("Document Type", GenJournalLine."Document Type"::Invoice);
        GenJournalLine.Validate("Document No.", NextDocNo);
        GenJournalLine.Validate("Account Type", EditDeleteTransQue_vRec."Account Type"::Customer);
        GenJournalLine.Validate("Account No.", EditDeleteTransQue_vRec."Account No.");
        //SRBC-479 Start
        // GenJournalLine.Validate("Posting Date", EditDeleteTransQue_vRec."Posting Date");
        if EditDeleteTransQue_vRec."Posting Date" <> 0D then
            GenJournalLine.Validate("Posting Date", EditDeleteTransQue_vRec."Posting Date")
        else
            GenJournalLine.Validate("Posting Date", Today);
        //SRBC-479 End
        GenJournalLine.Validate(Sr_Description, EditDeleteTransQue_vRec.Sr_Description);
        GenJournalLine.Validate("Bal. Account Type", EditDeleteTransQue_vRec.Bal_Account_Type);
        GenJournalLine.Validate("Bal. Account No.", EditDeleteTransQue_vRec."Bal. Account No.");
        if EditDeleteTransQue_vRec.Amount < 0 then
            GenJournalLine.Validate(Amount, Abs(EditDeleteTransQue_vRec.Amount))
        else
            GenJournalLine.Validate(Amount, Abs(EditDeleteTransQue_vRec.Amount));
        GenJournalLine.Validate("Charge Payment Type", EditDeleteTransQue_vRec."Charge Payment Type");
        GenJournalLine.Validate(FromPowerFlow, EditDeleteTransQue_vRec."From Power Flow");
        GenJournalLine.Validate("Epayment Schedule", EditDeleteTransQue_vRec.Epayment_Schedule);
        GenJournalLine.Validate("Schedule Charges And Payment", true);
        GenJournalLine.validate("Queue Table Entry No.", EditDeleteTransQue_vRec."Entry No.");
        GenJournalLine.Validate(Frequency, EditDeleteTransQue_vRec.Frequency); //SRBC-352
        GenJournalLine.Insert();
        Commit();
    end;

    [TryFunction]
    procedure CreatePaymentJournal(var EditDeleteTrans: Record "Edit Delete Transactions Queue")
    var
        SrSetUp_lRec: Record "Salon Republic Setup";
        GenJnlLine1: Record "Gen. Journal Line";
        GenJnlLine_lRec: Record "Gen. Journal Line";
        GenJnlBatch: Record "Gen. Journal Batch";
        LineNo: Integer;
        //START - BC26_NT_12092025 - Codeunit 'NoSeriesManagement' is marked for removal
        NoSeries_lcdu: Codeunit "No. Series";
        //NoSeriesMgt: Codeunit NoSeriesManagement;
        //END - BC26_NT_12092025
        NextDocNo: Code[50];
        NextDocNo2: Code[50];
        PaymentMethod_lRec: Record "Payment Method";
        BankingAccountInfo_lRec: Record "Banking Account Info";
    begin
        Clear(LineNo);
        Clear(GenJnlLine_lRec);
        Clear(GenJnlBatch);
        // NextDocNo := '';
        LineNo := 0;
        PaymentMethod_lRec.Reset();
        BankingAccountInfo_lRec.Reset();
        SrSetUp_lRec.Get();
        GenJnlLine1.Reset();
        GenJnlLine1.SetRange("Journal Template Name", SrSetUp_lRec."Schedule Payment Template");
        GenJnlLine1.SetRange("Journal Batch Name", SrSetUp_lRec."Schedule Payment Batch");
        if GenJnlLine1.FindLast() then begin
            LineNo := GenJnlLine1."Line No." + 10000;
            NextDocNo2 := IncStr(GenJnlLine1."Document No.");
        end else
            LineNo := 10000;
        GenJnlBatch.Get(SrSetUp_lRec."Schedule Payment Template", SrSetUp_lRec."Schedule Payment Batch");
        if NextDocNo2 = '' then begin
            if NextDocNo <> '' then
                //START - BC26_NT_12092025 - Method 'GetNextNo' is marked for removal
                //NextDocNo := NoSeriesMgt.GetNextNo(NextDocNo, Today, FALSE)
                NextDocNo := NoSeries_lcdu.GetNextNo(NextDocNo, Today)
            else
                //NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);
                NextDocNo := NoSeries_lcdu.GetNextNo(GenJnlBatch."No. Series", Today);
            //END - BC26_NT_12092025
        end else
            NextDocNo := NextDocNo2;
        GenJnlLine_lRec.Init();
        GenJnlLine_lRec.Validate("Journal Template Name", SrSetUp_lRec."Schedule Payment Template");
        GenJnlLine_lRec.Validate("Journal Batch Name", SrSetUp_lRec."Schedule Payment Batch");
        GenJnlLine_lRec.validate("Line No.", LineNo);
        GenJnlLine_lRec.Validate("Document No.", NextDocNo);
        GenJnlLine_lRec.validate("Document Type", GenJnlLine_lRec."Document Type"::Payment);
        //SRBC-479 Start
        // GenJnlLine_lRec.Validate("Posting Date", EditDeleteTrans."Posting Date");
        if EditDeleteTrans."Posting Date" <> 0D then
            GenJnlLine_lRec.Validate("Posting Date", EditDeleteTrans."Posting Date")
        else
            GenJnlLine_lRec.Validate("Posting Date", Today);
        //SRBC-479 End
        // if PaymentMethod_lRec.Get(EditDeleteTrans."Payment Method Code") then
        //     GenJnlLine_lRec.Validate("Payment Method Code", EditDeleteTrans."Payment Method Code");
        // GenJnlLine_lRec.Validate("Charge Payment Type", EditDeleteTrans."Charge Payment Type");
        GenJnlLine_lRec.Validate("Account Type", EditDeleteTrans."Account Type"::Customer);
        GenJnlLine_lRec.Validate("Account No.", EditDeleteTrans."Account No.");
        if EditDeleteTrans.Amount > 0 then
            GenJnlLine_lRec.Validate(Amount, -EditDeleteTrans.Amount)
        else
            GenJnlLine_lRec.Validate(Amount, EditDeleteTrans.Amount);
        GenJnlLine_lRec.Validate("Bal. Account Type", EditDeleteTrans.Bal_Account_Type);
        GenJnlLine_lRec.Validate("Bal. Account No.", EditDeleteTrans."Bal. Account No.");
        GenJnlLine_lRec.Validate(License, EditDeleteTrans.License);
        if BankingAccountInfo_lRec.Get(EditDeleteTrans."Banking Account Info") then
            GenJnlLine_lRec.Validate("Banking Account Info", EditDeleteTrans."Banking Account Info");
        //11082025
        if PaymentMethod_lRec.Get(EditDeleteTrans."Payment Method Code") then
            GenJnlLine_lRec.Validate("Payment Method Code", EditDeleteTrans."Payment Method Code");
        GenJnlLine_lRec.Validate("Charge Payment Type", EditDeleteTrans."Charge Payment Type");
        //11082025
        GenJnlLine_lRec.Validate(Sr_Description, EditDeleteTrans.Sr_Description);
        GenJnlLine_lRec.Validate(FromPowerFlow, EditDeleteTrans."From Power Flow");
        GenJnlLine_lRec.Validate("Epayment Schedule", EditDeleteTrans.Epayment_Schedule);
        GenJnlLine_lRec.Validate("Schedule Charges And Payment", true);
        GenJnlLine_lRec.validate("Queue Table Entry No.", EditDeleteTrans."Entry No.");
        GenJnlLine_lRec.Validate(Frequency, EditDeleteTrans.Frequency);//SRBC-352
        GenJnlLine_lRec.Insert();
        Commit();
    end;

    [TryFunction]
    procedure CreateConvFeeJournal(EditDeleteTrans: Record "Edit Delete Transactions Queue")
    var
        SalonRepubliSetup: Record "Salon Republic Setup";
        InsertConvFeeGJLine: Record "Gen. Journal Line";
        NextDocNo: Code[20];
        NextDocNo2: Code[20];
        LineNo: Integer;
        GenJnlBatch: Record "Gen. Journal Batch";
        FindLastGJLine: Record "Gen. Journal Line";
        //START - BC26_NT_12092025 - Codeunit 'NoSeriesManagement' is marked for removal
        //NoSeriesMgt: Codeunit NoSeriesManagement;
        NoSeries_lcdu: Codeunit "No. Series";
        //END - BC26_NT_12092025
        PaymentMethod_lRec: Record "Payment Method";
        BankingAccountInfo_lRec: Record "Banking Account Info";
    begin
        SalonRepubliSetup.Get();
        SalonRepubliSetup.TestField("Epay Conv. Fee Template");
        SalonRepubliSetup.TestField("Epay Conv. Fee Batch");
        FindLastGJLine.RESET();
        FindLastGJLine.SETRANGE("Journal Template Name", SalonRepubliSetup."Epay Conv. Fee Template");
        FindLastGJLine.SETRANGE("Journal Batch Name", SalonRepubliSetup."Epay Conv. Fee Batch");
        if FindLastGJLine.FindLast() then begin
            LineNo := FindLastGJLine."Line No." + 10000;
            NextDocNo2 := IncStr(FindLastGJLine."Document No.");
        end else
            LineNo := 10000;
        GenJnlBatch.Get(SalonRepubliSetup."Epay Conv. Fee Template", SalonRepubliSetup."Epay Conv. Fee Batch");
        if NextDocNo2 = '' then begin
            if NextDocNo <> '' then
                //START - BC26_NT_12092025 - Method 'GetNextNo' is marked for removal
                //NextDocNo := NoSeriesMgt.GetNextNo(NextDocNo, Today, FALSE)
                NextDocNo := NoSeries_lcdu.GetNextNo(NextDocNo, Today)
            else
                //NextDocNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", Today, FALSE);
                NextDocNo := NoSeries_lcdu.GetNextNo(GenJnlBatch."No. Series", Today);
            //END - BC26_NT_12092025
        end else
            NextDocNo := NextDocNo2;
        InsertConvFeeGJLine.INIT();
        InsertConvFeeGJLine.VALIDATE("Journal Template Name", SalonRepubliSetup."Epay Conv. Fee Template");
        InsertConvFeeGJLine.VALIDATE("Journal Batch Name", SalonRepubliSetup."Epay Conv. Fee Batch");
        InsertConvFeeGJLine.VALIDATE("Line No.", Lineno);
        InsertConvFeeGJLine.Validate("Document Type", InsertConvFeeGJLine."Document Type"::Invoice);
        InsertConvFeeGJLine.Validate("Posting No. Series", GenJnlBatch."Posting No. Series");
        InsertConvFeeGJLine.VALIDATE("Document No.", NextDocNo);
        if EditDeleteTrans."Posting Date" <> 0D then
            InsertConvFeeGJLine.Validate("Posting Date", EditDeleteTrans."Posting Date")
        else
            InsertConvFeeGJLine.Validate("Posting Date", Today);
        InsertConvFeeGJLine.VALIDATE("Account Type", InsertConvFeeGJLine."Account Type"::Customer);
        InsertConvFeeGJLine.Validate("Account No.", EditDeleteTrans."Account No.");
        InsertConvFeeGJLine.Validate(Sr_Description, EditDeleteTrans.Sr_Description);
        InsertConvFeeGJLine.Validate("Bal. Account Type", GenJnlBatch."Bal. Account Type");
        InsertConvFeeGJLine.VALIDATE("Bal. Account No.", GenJnlBatch."Bal. Account No.");
        //InsertConvFeeGJLine.Validate("Banking Account Info", EditDeleteTrans."Banking Account Info");
        if BankingAccountInfo_lRec.Get(EditDeleteTrans."Banking Account Info") then
            InsertConvFeeGJLine.Validate("Banking Account Info", EditDeleteTrans."Banking Account Info");
        InsertConvFeeGJLine.Validate("Charge Payment Type", 'E-PAY FEE');
        InsertConvFeeGJLine.Validate("Payment Method Code", 'BANK');
        InsertConvFeeGJLine.License := EditDeleteTrans.License;
        InsertConvFeeGJLine."External Document No." := EditDeleteTrans."External Document No.";
        InsertConvFeeGJLine.Validate(Amount, Abs(EditDeleteTrans."Conv. Fee"));
        InsertConvFeeGJLine.Validate(FromPowerFlow, EditDeleteTrans."From Power Flow");//SRBC-479
        InsertConvFeeGJLine.validate("Schedule Charges And Payment", true);
        InsertConvFeeGJLine.validate("Queue Table Entry No.", EditDeleteTrans."Entry No.");
        InsertConvFeeGJLine.Validate(Frequency, EditDeleteTrans.Frequency);//SRBC-352
        InsertConvFeeGJLine.INSERT(true);
        Commit();
    end;

    procedure BatchPostingChargeAndPayment(var EditDeleteTransQueue: Record "Edit Delete Transactions Queue"; TemplateName: code[10]; BatchName: Code[10]) ReturnValue: Text
    var
        GenJounalLine: Record "Gen. Journal Line";
        SalonSetup: Record "Salon Republic Setup";
        GenJnlBatch: Record "Gen. Journal Batch";
        _SalesGenJnlPost: Dictionary of [Integer, Text];
        _CashRcptGenJnlPost: Dictionary of [Integer, Text];
        _SalesGenJnlPost_bool: Boolean;
        // _CustomGenJnlBatchPost: Codeunit "Gen Batch Post Error Handling";//SRBC-479 13022026
        _CustomGenJnlBatchPost: Codeunit "Auto Post Gen. Jnl.";//SRBC-479 13022026
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        CLE: Record "Cust. Ledger Entry";//SRBC-479 13022026
    begin
        GenJounalLine.Reset();
        SalonSetup.Get();
        GenJounalLine.SetRange("Journal Template Name", TemplateName);
        GenJounalLine.SetRange("Journal Batch Name", BatchName);
        // GenJounalLine.SetRange("Schedule Charges And Payment", true);//SRBC-479
        if GenJounalLine.FindFirst() then begin
            if SalonSetup."Post Edit Delete Transaction" then begin
                if GenJnlBatch.Get(TemplateName, BatchName) then;
                if GenJnlBatch."Skip Error lines" then begin
                    _SalesGenJnlPost := _CustomGenJnlBatchPost.GenJnlPostProcess(GenJounalLine, false, GenJnlPostBatch);
                    ReturnValue := 'Batch Posted Successfully';
                end else begin
                    if GenJnlPostBatch.RUN(GenJounalLine) then
                        ReturnValue := 'Batch Posted Successfully'
                    else
                        ReturnValue := GetLastErrorText()
                end;
            end else
                ReturnValue := 'Value for "Post Edit Delete Transaction" field is False in Salon Republic Setup';
        end else
            ReturnValue := 'There is nothing to post.';
        exit(ReturnValue);
    end;

    //SRBC-384 End

    //SRBC-389 Start
    procedure RemoveStripePaymentRequestEntry(EditDeleteTransactionQueueList: Record "Edit Delete Transactions Queue")
    var
        TempBuffer: Record "Temp Buffer";
    begin
        TempBuffer.Reset();
        TempBuffer.DeleteAll();
        TempBuffer.Init();
        TempBuffer."Document No." := 'SPR001';
        TempBuffer."Line No." += FindLastEntryInTempTable();
        TempBuffer."Entry No." := EditDeleteTransactionQueueList."CLE Entry No.";
        TempBuffer.Name := 'Delete Stripe Request list.';
        TempBuffer.Insert();
    end;

    procedure FindLastEntryInTempTable(): Integer
    var
        TempTable: Record "Temp Table";
    begin
        TempTable.Reset();
        TempTable.SetRange("Document No.", 'SPR001');
        if TempTable.FindLast() then
            exit(TempTable."Line No." + 10000)
        else
            exit(10000);
    end;
    //SRBC-389 End
    //SRBC-394 Start

    procedure RemoveCLEEntryFromStripePaymentRequestList(CustLedgerEntry: Record "Cust. Ledger Entry")
    var
        TempBuffer: Record "Temp Buffer";
    begin
        TempBuffer.Reset();
        TempBuffer.DeleteAll();
        TempBuffer.Init();
        TempBuffer."Document No." := 'SPR001';
        TempBuffer."Line No." += FindLastEntryInTempTable();
        TempBuffer."Entry No." := CustLedgerEntry."Entry No.";
        TempBuffer.Name := 'Delete Stripe Request list.';
        TempBuffer.Insert();
    end;
    //SRBC-394 End

    //SRBC-439 Start
    procedure CheckEditDeleteFailureCLE(Rec: Record "Edit Delete Transactions Queue")
    var
        CustLedgEnt: Record "Cust. Ledger Entry";
        EditDeleteTrans: Record "Edit Delete Transactions Queue";
        EditDeleteTransQue: Record "Edit Delete Transactions Queue";
        EditDeleteTransQue1: Record "Edit Delete Transactions Queue";
        NoOfEntries: Integer;
    begin
        if Rec."CLE Entry No." <> 0 then begin
            EditDeleteTrans.Reset();
            EditDeleteTrans.SetRange("CLE Entry No.", Rec."CLE Entry No.");
            if EditDeleteTrans.FindSet() then
                NoOfEntries := EditDeleteTrans.Count;
            if NoOfEntries > 1 then begin
                CustLedgEnt.Reset();
                if CustLedgEnt.Get(Rec."CLE Entry No.") or (CustLedgEnt."Edit Delete Failed") or
                (CustLedgEnt."Edit Delete Failure Reason" <> '') then begin
                    CustLedgEnt.Validate("Edit Delete Failed", false);
                    CustLedgEnt.Validate("Edit Delete Failure Reason", '');
                    CustLedgEnt.Modify();
                end;
            end;
        end;
    end;
    //SRBC-439 End
    //SRBC-459 Start
    procedure CheckEpayStatus(CustLedgerEntry: Record "Cust. Ledger Entry"): Boolean
    begin
        if (CustLedgerEntry."Document Type" = CustLedgerEntry."Document Type"::Payment) and (CustLedgerEntry."Charge/Payment Type" = 'E-PAYMENT') then begin
            if (CustLedgerEntry."Payment Method Code" = 'E-PAYMENT') and (CustLedgerEntry."Stripe Payment Status" = CustLedgerEntry."Stripe Payment Status"::" ") and
            ((CustLedgerEntry."Payment Status" = CustLedgerEntry."Payment Status"::" ") or (CustLedgerEntry."Payment Status" = CustLedgerEntry."Payment Status"::"Submission Pending")) then
                exit(true);
        end else if (CustLedgerEntry."Document Type" = CustLedgerEntry."Document Type"::Refund) and (CustLedgerEntry."Charge/Payment Type" = 'E-PAYMENT') then begin
            if (CustLedgerEntry."Payment Method Code" = 'E-PAYMENT') and (CustLedgerEntry."Stripe Refund Status" = '') and
            ((CustLedgerEntry."Payment Status" = CustLedgerEntry."Payment Status"::" ") or (CustLedgerEntry."Payment Status" = CustLedgerEntry."Payment Status"::"Submission Pending")) then
                exit(true);
        end else
            exit(true);
    end;
    //SRBC-459 End

    //SRBC-481 Start NT 09042026
    procedure InsertScheduledPaymentAndChargeInChargePaymentPayloadList(JsonPayload: Text) ReturnValue: text
    var
        JsonObject: JsonObject;
        JsonToken: JsonToken;
        JsonObject2: JsonObject;
        JsonToken2: JsonToken;
        EditDeleteTransQue_lRec: Record "Edit Delete Transactions Queue";
        JsonArray: JsonArray;
        JsonObject1: JsonObject;
        I: Integer;
        AccountType: Enum "Gen. Journal Account Type";
        AccountNo: Code[20];
        JournalTemplateName: Code[10];
        JournalBatchName: Code[10];
        DocumentType: Enum "Gen. Journal Document Type";
        SR_Description: Text;
        FromPowerFlow: Boolean;
        BalAccountNo: Code[20];
        BalAccountType: Enum "Gen. Journal Account Type";
        License: Guid;
        License_lText: Text;
        PaymentMethodCode: Code[10];
        ChargePaymentType: Code[50];
        BankingAccountInfo: Guid;
        BankingAccountInfo_lText: Text;
        EpaymentSchedule: Boolean;
        PostingDate: Date;
        GJL: Record "Gen. Journal Line";
        Customer_lRec: Record Customer;
        Amount: Decimal;
        IsCharge: Boolean;
        IsPayment: Boolean;
        GenJournalLine: Record "Gen. Journal Line";
        Test_Text: Text;
        // Amount: Decimal;
        PostingDate_lText: Text;
        DocumentType_lText: Text;
        AccountType_lText: Text;
        BalAccType_lText: Text;
        BalAccNo_lText: Text;
        Amount_lText: Text;
        EpaymentSchedule_lText: Text;
        ConvFee: Decimal;
        SalonSetUp: Record "Salon Republic Setup";
        IslastBatch: Boolean;
        JobQueEntry: Record "Job Queue Entry";
        IslastRow: Boolean;
        License_lGuid: Guid;
        BankingAccountInfo_lGuid: Guid;
        Frequency: Text; //SRBC-352
    begin
        Clear(JsonObject);
        Clear(JsonToken);
        Clear(JsonArray);
        Clear(JsonObject1);
        Clear(IsCharge);
        Clear(IsPayment);
        Clear(IslastBatch);
        Clear(IslastRow);
        if not JsonObject.ReadFrom(JsonPayload) then
            Error('Invalid JSON format.');
        if JsonObject.Get('isPayment', JsonToken2) then
            IsPayment := JsonToken2.AsValue().AsBoolean();
        if JsonObject.Get('isCharge', JsonToken2) then
            IsCharge := JsonToken2.AsValue().AsBoolean();
        if (IsCharge and IsPayment) then
            Error('Both boolan IsCharge or IsPayment can not be true');
        if (not IsCharge and not IsPayment) then
            Error('Both boolan IsCharge or IsPayment can not be false');
        if JsonObject.Get('bulkinsert', JsonToken) then begin
            JsonArray := JsonToken.AsArray();
            for I := 0 to (JsonArray.Count() - 1) do begin
                clear(AccountType);
                clear(AccountNo);
                clear(JournalTemplateName);
                clear(JournalBatchName);
                clear(DocumentType);
                clear(SR_Description);
                clear(FromPowerFlow);
                clear(BalAccountNo);
                clear(BalAccountType);
                clear(License);
                clear(PaymentMethodCode);
                clear(ChargePaymentType);
                clear(BankingAccountInfo);
                clear(EpaymentSchedule);
                clear(PostingDate);
                clear(Amount);
                Clear(PostingDate_lText);
                Clear(Customer_lRec);
                Clear(DocumentType_lText);
                Clear(AccountType_lText);
                Clear(BalAccType_lText);
                Clear(BalAccNo_lText);
                Clear(Amount_lText);
                Clear(BankingAccountInfo_lText);
                Clear(License_lText);
                Clear(EpaymentSchedule_lText);
                Clear(ConvFee);
                Clear(Frequency);//SRBC-352
                JsonArray.Get(I, JsonToken);
                JsonObject1 := JsonToken.AsObject();
                if JsonObject1.Get('accounttype', JsonToken) then begin
                    AccountType_lText := DelChr(JsonToken.AsValue().AsText(), '=', '"');
                    if AccountType_lText <> '' then
                        Evaluate(AccountType, JsonToken.AsValue().AsText());
                end else
                    Error('In payload accounttype key is missing.');

                if JsonObject1.Get('accountno', JsonToken) then begin
                    AccountNo := JsonToken.AsValue().AsText();
                    if not Customer_lRec.get(AccountNo) then
                        Error('Customer No. - %1  does not exist in BC', AccountNo)
                end else
                    Error('In payload accountno key is missing.');
                if JsonObject1.Get('postingdate', JsonToken) then begin
                    PostingDate_lText := JsonToken.AsValue().AsText();
                    PostingDate_lText := DelChr(PostingDate_lText, '=', '"');
                    if PostingDate_lText <> '' then
                        PostingDate := JsonToken.AsValue().AsDate();
                end else
                    Error('In payload postingdate key is missing.');
                if JsonObject1.Get('documenttype', JsonToken) then begin
                    DocumentType_lText := DelChr(JsonToken.AsValue().AsText(), '=', '"');
                    if DocumentType_lText <> '' then
                        Evaluate(DocumentType, DocumentType_lText);
                end else
                    Error('In payload documenttype key is missing.');
                if JsonObject1.Get('Sr_Description', JsonToken) then
                    SR_Description := JsonToken.AsValue().AsText();
                if JsonObject1.Get('frompowerflow', JsonToken) then
                    FromPowerFlow := JsonToken.AsValue().AsBoolean();
                if JsonObject1.Get('balaccounttype', JsonToken) then begin
                    BalAccType_lText := DelChr(JsonToken.AsValue().AsText(), '=', '"');
                    if BalAccType_lText <> '' then
                        Evaluate(BalAccountType, JsonToken.AsValue().AsText());
                end else
                    Error('In payload balaccounttype key is missing.');
                if JsonObject1.Get('balaccountno', JsonToken) then begin
                    BalAccNo_lText := DelChr(JsonToken.AsValue().AsText(), '=', '"');
                    if BalAccNo_lText <> '' then
                        BalAccountNo := JsonToken.AsValue().AsText();
                end else
                    Error('In payload balaccountno key is missing.');
                if JsonObject1.Get('amount', JsonToken) then begin
                    Amount_lText := DelChr(JsonToken.AsValue().AsText(), '=', '"');
                    if Amount_lText <> '' then
                        Amount := JsonToken.AsValue().AsDecimal();
                end else
                    Error('In payload amount key is missing.');
                if JsonObject1.Get('license', JsonToken) then begin
                    if not JsonToken.AsValue().IsNull then begin
                        License_lText := JsonToken.AsValue().AsText();
                        if License_lText <> '' then begin
                            if not Evaluate(License_lGuid, License_lText) then
                                Error('Invalid GUID format for License: %1', License_lText);
                            License := License_lGuid;
                        end;
                    end;
                end;
                if JsonObject1.Get('chargepaymenttype', JsonToken) then
                    ChargePaymentType := JsonToken.AsValue().AsText();
                if JsonObject1.Get('paymentmethodcode', JsonToken) then
                    PaymentMethodCode := JsonToken.AsValue().AsText();
                // if JsonObject1.Get('bankingaccountinfo', JsonToken) then begin
                //     if not JsonToken.AsValue().IsNull then begin
                //         BankingAccountInfo_lText := JsonToken.AsValue().AsText();
                //         if BankingAccountInfo_lText <> '' then
                //             BankingAccountInfo := JsonToken.AsValue().AsText();
                //     end;
                // end;
                if JsonObject1.Get('bankingaccountinfo', JsonToken) then begin
                    if not JsonToken.AsValue().IsNull then begin
                        BankingAccountInfo_lText := JsonToken.AsValue().AsText();//{00-00}
                        if BankingAccountInfo_lText <> '' then begin
                            if not Evaluate(BankingAccountInfo_lGuid, BankingAccountInfo_lText) then
                                Error('Invalid GUID format for BankingAccountInfo: %1', BankingAccountInfo_lText);
                            BankingAccountInfo := BankingAccountInfo_lGuid;
                        end;
                    end;
                end;
                if JsonObject1.Get('epaymentschedule', JsonToken) then begin
                    EpaymentSchedule_lText := DelChr(JsonToken.AsValue().AsText(), '=', '"');
                    if EpaymentSchedule_lText <> '' then
                        EpaymentSchedule := JsonToken.AsValue().AsBoolean()
                    else
                        Error('EpaymentSchedule is a boolean, it must be true/false');
                end else
                    Error('In payload EpaymentSchedule key is missing.');
                if JsonObject1.Get('convenienceFeeAmount', JsonToken) then
                    ConvFee := JsonToken.AsValue().AsDecimal();
                //SRBC-352 Start 28042026
                if JsonObject1.Get('frequency', JsonToken) then begin
                    Frequency := JsonToken.AsValue().AsText();
                    if Frequency = '' then
                        Error('Frequency must have a value');
                end else
                    Error('In payload frequency key is missing.');
                //SRBC-352 End 28042026
                if JsonObject1.Get('islastrow', JsonToken) then
                    IslastRow := JsonToken.AsValue().AsBoolean()
                else
                    Error('In payload islastrow key is missing.');
            end;
            InsertJsonInBlob(JsonPayload, 'InsertScheduledPaymentAndChargeInQueueTable');
            ReturnValue := 'Data Inserted-Successfully.';
            ScheduleJobQueue(JsonPayload);
        end else
            Error('Json tag is missing.');
    end;

    procedure InsertJsonInBlob(JsonPayload: Text; ProcedureName: Text)
    var
        OutStr: OutStream;
        ChargePaymentPayload: Record "Charge Payment Payload";
    begin
        ChargePaymentPayload.Init();
        ChargePaymentPayload."Procedure Name" := ProcedureName;
        ChargePaymentPayload."Created DateTime" := CurrentDateTime;
        ChargePaymentPayload."Json Payload".CreateOutStream(OutStr, TextEncoding::UTF8);
        OutStr.WriteText(JsonPayload);
        ChargePaymentPayload.Insert(true);
    end;

    procedure ScheduleJobQueue(JsonPayloadText: Text)
    var
        JobQueEntry: Record "Job Queue Entry";
        JsonObject: JsonObject;
        JsonToken: JsonToken;
        JsonArray: JsonArray;
        JsonObject1: JsonObject;
        IslastRow: Boolean;
        SalonSetUp: Record "Salon Republic Setup";
    begin
        // Check islastrow
        JsonObject.ReadFrom(JsonPayloadText);
        if JsonObject.Get('bulkinsert', JsonToken) then begin
            JsonArray := JsonToken.AsArray();
            if JsonArray.Count() > 0 then begin
                JsonArray.Get(JsonArray.Count() - 1, JsonToken);
                JsonObject1 := JsonToken.AsObject();
                if JsonObject1.Get('islastrow', JsonToken) then
                    IslastRow := JsonToken.AsValue().AsBoolean();
            end;
        end;
        if not IslastRow then
            exit;
        SalonSetUp.Get();
        JobQueEntry.Reset();
        JobQueEntry.SetRange("Object ID to Run", 50131);
        JobQueEntry.SetRange("Object Type to Run", JobQueEntry."Object Type to Run"::Codeunit);
        if JobQueEntry.FindFirst() then begin
            if not JobQueEntry.Scheduled then
                JobQueEntry.Scheduled := true;
            if not JobQueEntry."Recurring Job" then
                JobQueEntry."Recurring Job" := true;
            JobQueEntry.Validate("Starting Time", 0T);
            JobQueEntry.Validate("Earliest Start Date/Time", CurrentDateTime + (SalonSetUp."Minute for RUN Charge/Payment" * 60 * 1000));
            // JobQueEntry.Validate(Description, 'test');
            JobQueEntry.Validate(Status, JobQueEntry.Status::Ready);
            JobQueEntry.Modify(true);
        end;
    end;

    procedure ProcessPayloadRecordIntoEditDelete(PayloadRec: Record "Charge Payment Payload")
    var
        InStr: InStream;
        JsonText: Text;
        JsonObject: JsonObject;
        JsonToken: JsonToken;
        JsonToken2: JsonToken;
        JsonArray: JsonArray;
        JsonObject1: JsonObject;
        EditDeleteTransQue_Temp: Record "Edit Delete Transactions Queue" temporary;
        EditDeleteTransQue_lRec: Record "Edit Delete Transactions Queue";
        I: Integer;
        AccountType: Enum "Gen. Journal Account Type";
        AccountNo: Code[20];
        JournalTemplateName: Code[10];
        JournalBatchName: Code[10];
        DocumentType: Enum "Gen. Journal Document Type";
        SR_Description: Text;
        FromPowerFlow: Boolean;
        BalAccountNo: Code[20];
        BalAccountType: Enum "Gen. Journal Account Type";
        License: Guid;
        PaymentMethodCode: Code[10];
        ChargePaymentType: Code[50];
        BankingAccountInfo: Guid;
        EpaymentSchedule: Boolean;
        PostingDate: Date;
        Amount: Decimal;
        ConvFee: Decimal;
        IsCharge: Boolean;
        IsPayment: Boolean;
        SalonSetUp: Record "Salon Republic Setup";
        IslastBatch: Boolean;
        JobQueEntry: Record "Job Queue Entry";
        IslastRow: Boolean;
        EntryNo: Integer; // For temp record key
        Frequency: Text; //SRBC-352
    begin
        Clear(IslastBatch);
        //READ FROM BLOB
        EntryNo := 0;
        PayloadRec.CalcFields("Json Payload");
        PayloadRec."Json Payload".CreateInStream(InStr, TextEncoding::UTF8);
        InStr.ReadText(JsonText);
        if JsonText = '' then
            Error('JSON Payload is empty.');
        JsonObject.ReadFrom(JsonText);

        if JsonObject.Get('isPayment', JsonToken2) then
            IsPayment := JsonToken2.AsValue().AsBoolean();

        if JsonObject.Get('isCharge', JsonToken2) then
            IsCharge := JsonToken2.AsValue().AsBoolean();
        JsonObject.Get('bulkinsert', JsonToken);
        JsonArray := JsonToken.AsArray();
        for I := 0 to JsonArray.Count() - 1 do begin
            JsonArray.Get(I, JsonToken);
            JsonObject1 := JsonToken.AsObject();
            Clear(AccountType);
            Clear(AccountNo);
            Clear(JournalTemplateName);
            Clear(JournalBatchName);
            Clear(DocumentType);
            Clear(SR_Description);
            Clear(FromPowerFlow);
            Clear(BalAccountNo);
            Clear(BalAccountType);
            Clear(License);
            Clear(PaymentMethodCode);
            Clear(ChargePaymentType);
            Clear(BankingAccountInfo);
            Clear(EpaymentSchedule);
            Clear(PostingDate);
            Clear(Amount);
            Clear(ConvFee);
            Clear(Frequency);//SRBC-352
            if JsonObject1.Get('accounttype', JsonToken) then
                Evaluate(AccountType, JsonToken.AsValue().AsText());
            if JsonObject1.Get('accountno', JsonToken) then
                AccountNo := JsonToken.AsValue().AsText();
            if JsonObject1.Get('postingdate', JsonToken) then
                PostingDate := JsonToken.AsValue().AsDate();
            if JsonObject1.Get('documenttype', JsonToken) then
                Evaluate(DocumentType, JsonToken.AsValue().AsText());
            if JsonObject1.Get('Sr_Description', JsonToken) then
                SR_Description := JsonToken.AsValue().AsText();
            if JsonObject1.Get('frompowerflow', JsonToken) then
                FromPowerFlow := JsonToken.AsValue().AsBoolean();
            if JsonObject1.Get('balaccounttype', JsonToken) then
                Evaluate(BalAccountType, JsonToken.AsValue().AsText());
            if JsonObject1.Get('balaccountno', JsonToken) then
                BalAccountNo := JsonToken.AsValue().AsText();
            if JsonObject1.Get('amount', JsonToken) then
                Amount := JsonToken.AsValue().AsDecimal();
            if JsonObject1.Get('license', JsonToken) then
                if not JsonToken.AsValue().IsNull then
                    License := JsonToken.AsValue().AsText();
            if JsonObject1.Get('chargepaymenttype', JsonToken) then
                ChargePaymentType := JsonToken.AsValue().AsText();
            if JsonObject1.Get('paymentmethodcode', JsonToken) then
                PaymentMethodCode := JsonToken.AsValue().AsText();
            if JsonObject1.Get('bankingaccountinfo', JsonToken) then
                if not JsonToken.AsValue().IsNull then
                    BankingAccountInfo := JsonToken.AsValue().AsText();
            if JsonObject1.Get('epaymentschedule', JsonToken) then
                EpaymentSchedule := JsonToken.AsValue().AsBoolean();
            if JsonObject1.Get('convenienceFeeAmount', JsonToken) then
                ConvFee := JsonToken.AsValue().AsDecimal();
            if JsonObject1.Get('islastrow', JsonToken) then
                IslastRow := JsonToken.AsValue().AsBoolean();
            if JsonObject1.Get('frequency', JsonToken) then //SRBC-352
                Frequency := JsonToken.AsValue().AsText(); //SRBC-352
            //Clear(EditDeleteTransQue_lRec);
            EntryNo += 1;
            EditDeleteTransQue_Temp.Init();
            EditDeleteTransQue_Temp."Entry No." := EntryNo;
            EditDeleteTransQue_Temp.Validate("Account Type", AccountType);
            EditDeleteTransQue_Temp.Validate("Account No.", AccountNo);
            EditDeleteTransQue_Temp.Validate("Template Name", JournalTemplateName);
            EditDeleteTransQue_Temp.Validate("Batch Name", JournalBatchName);
            EditDeleteTransQue_Temp.Validate("Posting Date", PostingDate);
            EditDeleteTransQue_Temp.Validate("Document Type", DocumentType);
            EditDeleteTransQue_Temp.Validate(Sr_Description, CopyStr(SR_Description, 1, 2048));
            EditDeleteTransQue_Temp.Validate("From Power Flow", FromPowerFlow);
            EditDeleteTransQue_Temp.Validate("Bal. Account No.", BalAccountNo);
            EditDeleteTransQue_Temp.Validate("Bal_Account_Type", BalAccountType);
            EditDeleteTransQue_Temp.Validate(Amount, Amount);
            EditDeleteTransQue_Temp.Validate(License, License);
            EditDeleteTransQue_Temp.Validate("Charge Payment Type", ChargePaymentType);
            EditDeleteTransQue_Temp.Validate("Payment Method Code", PaymentMethodCode);
            EditDeleteTransQue_Temp.Validate("Banking Account Info", BankingAccountInfo);
            EditDeleteTransQue_Temp.Validate("Epayment_Schedule", EpaymentSchedule);
            if IsPayment then
                EditDeleteTransQue_Temp.Validate("Entry Type", EditDeleteTransQue_Temp."Entry Type"::Payment)
            else
                EditDeleteTransQue_Temp.Validate("Entry Type", EditDeleteTransQue_Temp."Entry Type"::Charge);
            EditDeleteTransQue_Temp.Validate("Schedule Charges And Payment", true);
            EditDeleteTransQue_Temp.Validate("Conv. Fee", ConvFee);
            FlowFrequencyInEditDeleteQueue(Frequency, EditDeleteTransQue_Temp);//SRBC-352
            EditDeleteTransQue_Temp.Insert();
        end;
        if EditDeleteTransQue_Temp.FindSet() then begin
            repeat
                Clear(EditDeleteTransQue_lRec);
                EditDeleteTransQue_lRec.Init();
                EditDeleteTransQue_lRec.TransferFields(EditDeleteTransQue_Temp, false);
                EditDeleteTransQue_lRec.Insert();
            until EditDeleteTransQue_Temp.Next() = 0;
            Commit();
        end;
        if IslastRow then begin
            SalonSetUp.Get();
            if SalonSetUp."Create Charge/Payemnt Journal" then begin
                JobQueEntry.Reset();
                JobQueEntry.SetRange("Object ID to Run", 50121);
                JobQueEntry.SetRange("Object Type to Run", JobQueEntry."Object Type to Run"::Codeunit);
                if JobQueEntry.FindFirst() then begin
                    if JobQueEntry.Status = JobQueEntry.Status::"In Process" then begin
                        repeat
                            Sleep(SalonSetUp."Minute for RUN Charge/Payment" * 60 * 1000);
                        until JobQueEntry.Status <> JobQueEntry.Status::"In Process";
                    end;
                    if not JobQueEntry.Scheduled then
                        JobQueEntry.Scheduled := true;
                    if not JobQueEntry."Recurring Job" then
                        JobQueEntry."Recurring Job" := true;
                    JobQueEntry.Validate("Starting Time", 0T);
                    JobQueEntry.Validate("Earliest Start Date/Time", CurrentDateTime + (SalonSetUp."Minute for RUN Charge/Payment" * 60 * 1000));
                    JobQueEntry.Validate(Status, JobQueEntry.Status::Ready);
                    JobQueEntry.Modify(true);
                end;
            end;
        end;

    end;
    //SRBC-481 End NT09042026
    //SRBC-352 Start 
    procedure FlowFrequencyInEditDeleteQueue(Frequency: Text; var EditDeleteQueue: Record "Edit Delete Transactions Queue")
    begin
        case Frequency of
            'Once':
                EditDeleteQueue.Validate(EditDeleteQueue.Frequency, EditDeleteQueue.Frequency::Once);
            'Daily':
                EditDeleteQueue.Validate(EditDeleteQueue.Frequency, EditDeleteQueue.Frequency::Daily);
            'Weekly':
                EditDeleteQueue.Validate(EditDeleteQueue.Frequency, EditDeleteQueue.Frequency::Weekly);
            'Monthly':
                EditDeleteQueue.Validate(EditDeleteQueue.Frequency, EditDeleteQueue.Frequency::Monthly);
            'Quarterly':
                EditDeleteQueue.Validate(EditDeleteQueue.Frequency, EditDeleteQueue.Frequency::Quarterly);
            'Yearly':
                EditDeleteQueue.Validate(EditDeleteQueue.Frequency, EditDeleteQueue.Frequency::Yearly);
        end;
    end;

    //SRBC-352 End

    var
        APIManagement_gCU: Codeunit "API Management";
        SICU: Codeunit "Single Instance Mgt.";
        NextDocNo_gCode: Code[20];

}