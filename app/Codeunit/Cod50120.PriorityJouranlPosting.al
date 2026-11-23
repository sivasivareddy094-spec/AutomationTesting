//SRBC-384 - AM - 23072025 - Created this codeunit to run it via job queue and Post enties created from edit delete queue table 
//SRBC-378 - SY - Did changes for run Job que for Edit Delete Queue Table
//SRBC-431 - AA - BC Email Notification for Scheduled Recurring and Payment
//SRBC-479 - SY - 20022026 Did changes on procedure-PostJournal for Post Jouranl
//SRBC-479 - SY - 21042026 Did changes on procedure-PostJournal for update Edit Delete Queue List after post Journal for all batch
//SRBC-538 - NU - 05102026 - Did changes in the procedure PostJournal to run the CRM flow after batch posting
codeunit 50120 PriorityJournalPosting
{
    TableNo = "Job Queue Entry";//SRBC-378
    trigger OnRun()
    begin
        //SRBC-378 Start
        if Rec."Parameter String" = 'Edit/Delete' then
            RunJobQueForEditDeleteTransactions();
        if Rec."Parameter String" = 'Charge/Payment' then
            PostJournal();
        // if Rec."Parameter String" = 'CalculateRunningBalance' then
        //     CalculateRunningBalance();
        //SRBC-378 End
        //SRBC-431
        SendChargesPaymentsEmail();
    end;

    procedure PostJournal()
    var
        JourAutoPostingPriority: Record "Journal Auto Posting Priority";
        EditDeleteTranQueue: Record "Edit Delete Transactions Queue";
        GenJnlLine: Record "Gen. Journal Line";//SRBC-479
        SRSetup: Record "Salon Republic Setup"; //SRBC-538
        PowerAutomateFlow_lcu: Codeunit "Power Automate Flow";//SRBC-538
    begin
        JourAutoPostingPriority.Reset();
        JourAutoPostingPriority.SetCurrentKey("Date Post On priority");
        JourAutoPostingPriority.SetRange("Is Active", true);
        if JourAutoPostingPriority.FindSet() then begin
            repeat
                //SRBC-479 Start
                GenJnlLine.Reset();
                GenJnlLine.SetRange("Journal Template Name", JourAutoPostingPriority."Journal Template Name");
                GenJnlLine.SetRange("Journal Batch Name", JourAutoPostingPriority."Journal Batch Name");
                if GenJnlLine.FindFirst() then Begin
                    EditDeletePayment_gCU.BatchPostingChargeAndPayment(EditDeleteTranQueue, JourAutoPostingPriority."Journal Template Name", JourAutoPostingPriority."Journal Batch Name");
                    Commit();
                    //SRBC-431 AM_06102025 Bug fixing Start
                    // UpdateGenPostingBoolean(JourAutoPostingPriority."Journal Template Name", JourAutoPostingPriority."Journal Batch Name");
                    // if not UpdateAllGenPostedBoolean_gBool then //SRBC-479 21042026 SY
                    // UpdateAllGnlPosted(JourAutoPostingPriority."Journal Template Name", JourAutoPostingPriority."Journal Batch Name"); //SRBC-479 21042026 SY
                    // UpdateNonPostedGenBoolean(JourAutoPostingPriority."Journal Template Name", JourAutoPostingPriority."Journal Batch Name");
                    //SRBC-431 End bug fixing
                End;
            //SRBC-479 End
            until JourAutoPostingPriority.Next() = 0;
            UpdateAllGnlPosted(JourAutoPostingPriority."Journal Template Name", JourAutoPostingPriority."Journal Batch Name");//SRBC-479 21042026 SY

            //SRBC-538 Start
            SRSetup.Get();
            if SRSetup."Notify CRM After Bulk Posting" then begin
                Commit(); // UpdateAllGnlPosted modified records after the last Commit
                PowerAutomateFlow_lcu.CallPowerAutomateProcessAPI(true, CurrentDateTime);
            end;
            //SRBC-538 End
        end;
    end;

    //SRBC-479 21042026 SY Start
    // procedure UpdateGenPostingBoolean(TemplateName: Code[20]; BatchName: Code[20])
    // var
    //     GenJnlLine: Record "Gen. Journal Line";
    //     SrSetUp_lRec: Record "Salon Republic Setup";
    //     PaymentPosted_lBool: Boolean;
    //     ChargePosted_lBool: Boolean;
    //     ConvFee_lBool: Boolean;
    //     EditDeleteTransQueue: Record "Edit Delete Transactions Queue";
    // begin
    //     GenJnlLine.Reset();
    //     GenJnlLine.SetRange("Journal Template Name", TemplateName);
    //     GenJnlLine.SetRange("Journal Batch Name", BatchName);
    //     GenJnlLine.SetRange("Schedule Charges And Payment", true);
    //     if not GenJnlLine.FindFirst() then
    //         PaymentPosted_lBool := true;
    //     GenJnlLine.Reset();
    //     GenJnlLine.SetRange("Journal Template Name", TemplateName);
    //     GenJnlLine.SetRange("Journal Batch Name", BatchName);
    //     GenJnlLine.SetRange("Schedule Charges And Payment", true);
    //     if not GenJnlLine.FindFirst() then
    //         ChargePosted_lBool := true;
    //     GenJnlLine.Reset();
    //     GenJnlLine.SetRange("Journal Template Name", TemplateName);
    //     GenJnlLine.SetRange("Journal Batch Name", BatchName);
    //     GenJnlLine.SetRange("Schedule Charges And Payment", true);
    //     if not GenJnlLine.FindFirst() then
    //         ConvFee_lBool := true;

    //     if PaymentPosted_lBool and ChargePosted_lBool then begin
    //         EditDeleteTransQueue.Reset();
    //         EditDeleteTransQueue.SetRange("Gnl. Posted", false);
    //         // EditDeleteTransQueue.SetFilter("Entry Type", '<>%1', EditDeleteTransQueue."Entry Type"::" ");
    //         EditDeleteTransQueue.SetRange("Schedule Charges And Payment", true);
    //         EditDeleteTransQueue.SetRange("Gnl. Creation", true); //NU
    //         EditDeleteTransQueue.ModifyAll(Exclude, true);
    //         EditDeleteTransQueue.ModifyAll("Gnl. Posted", true);
    //     end else
    //         if PaymentPosted_lBool then begin
    //             EditDeleteTransQueue.Reset();
    //             EditDeleteTransQueue.SetRange("Gnl. Posted", false);
    //             EditDeleteTransQueue.SetRange("Schedule Charges And Payment", true);
    //             EditDeleteTransQueue.SetFilter("Entry Type", '%1', EditDeleteTransQueue."Entry Type"::Payment);
    //             EditDeleteTransQueue.SetRange("Gnl. Creation", true); //NU
    //             EditDeleteTransQueue.ModifyAll(Exclude, true);
    //             EditDeleteTransQueue.ModifyAll("Gnl. Posted", true);
    //         end else
    //             if ChargePosted_lBool then begin
    //                 EditDeleteTransQueue.Reset();
    //                 EditDeleteTransQueue.SetRange("Gnl. Posted", false);
    //                 EditDeleteTransQueue.SetRange("Schedule Charges And Payment", true);
    //                 EditDeleteTransQueue.SetFilter("Entry Type", '%1', EditDeleteTransQueue."Entry Type"::Charge);
    //                 EditDeleteTransQueue.SetRange("Gnl. Creation", true); //NU
    //                 EditDeleteTransQueue.ModifyAll(Exclude, true);
    //                 EditDeleteTransQueue.ModifyAll("Gnl. Posted", true);
    //             end;
    // end;
    //SRBC-479 21042026 SY End
    //SRBC-378 Start
    //SRBC-431 AM_06102025 Bug fixing Start
    procedure UpdateAllGnlPosted(TemplateName: Code[20]; BatchName: Code[20])
    var
        EditDeleteTransQueue: Record "Edit Delete Transactions Queue";
        IsHandled: Boolean;
        CLE: Record "Cust. Ledger Entry";//SRBC-479 13022026
        SRSetup: Record "Salon Republic Setup";//SRBC-479 13022026
    begin
        //Updating Genl posted boolean to true for all records
        SRSetup.Get();
        // Clear(UpdateAllGenPostedBoolean_gBool); //SRBC-479 21042026
        EditDeleteTransQueue.Reset();
        EditDeleteTransQueue.SetRange("Gnl. Posted", false);
        EditDeleteTransQueue.SetRange("Schedule Charges And Payment", true);
        EditDeleteTransQueue.SetFilter("Entry Type", '%1|%2', EditDeleteTransQueue."Entry Type"::Payment, EditDeleteTransQueue."Entry Type"::Charge);
        EditDeleteTransQueue.SetRange("Gnl. Creation", true); //NU
        //SRBC-479 Start
        if EditDeleteTransQueue.FindSet() then
            repeat
                CLE.Reset();
                CLE.SetRange("Queue Table Entry No.", EditDeleteTransQueue."Entry No.");
                if CLE.FindSet() then begin
                    repeat
                        IsHandled := false;
                        if not EditDeleteTransQueue.Exclude then begin
                            EditDeleteTransQueue.Validate(Exclude, true);
                            IsHandled := true;
                        end;
                        if CLE."Charge/Payment Type" = EditDeleteTransQueue."Charge Payment Type" then
                            if not EditDeleteTransQueue."Gnl. Posted" then begin
                                EditDeleteTransQueue.Validate("Gnl. Posted", true);
                                IsHandled := true;
                            end;
                        if CLE."Charge/Payment Type" = SRSetup."CONVENIENCE FEE TYPE" then
                            if not EditDeleteTransQueue."Conv. Fee Gnl. Posted" then begin
                                EditDeleteTransQueue.Validate("Conv. Fee Gnl. Posted", true);
                                IsHandled := true;
                            end;
                        if IsHandled then
                            EditDeleteTransQueue.Modify();
                    until CLE.Next() = 0;
                End;
            until EditDeleteTransQueue.Next() = 0;
        //SRBC-479 End
        // UpdateAllGenPostedBoolean_gBool := true;//SRBC-479 21042026
    end;

    //SRBC-479 21042026 SY Start
    // procedure UpdateNonPostedGenBoolean(TemplateName: Code[20]; BatchName: Code[20])
    // var
    //     GenJnlLine: Record "Gen. Journal Line";
    //     SrSetUp_lRec: Record "Salon Republic Setup";
    //     PaymentPosted_lBool: Boolean;
    //     ConvFeePosted_lBool: Boolean;
    //     ChargePosted_lBool: Boolean;
    //     ConvFee_lBool: Boolean;
    //     EditDeleteTransQueue: Record "Edit Delete Transactions Queue";
    // begin
    //     //Updating the genl posted for non posted journal
    //     GenJnlLine.Reset();
    //     GenJnlLine.SetRange("Journal Template Name", TemplateName);
    //     GenJnlLine.SetRange("Journal Batch Name", BatchName);
    //     GenJnlLine.SetRange("Schedule Charges And Payment", true);
    //     if GenJnlLine.FindSet() then
    //         repeat
    //             EditDeleteTransQueue.Reset();
    //             if EditDeleteTransQueue.Get(GenJnlLine."Queue Table Entry No.") then begin
    //                 EditDeleteTransQueue."Gnl. Posted" := false;
    //                 EditDeleteTransQueue.Exclude := false;
    //                 EditDeleteTransQueue.Modify();
    //             end;
    //         until GenJnlLine.next = 0;
    // end;
    //SRBC-479 21042026 SY End
    //SRBC-431 End Bug fixing

    procedure RunJobQueForEditDeleteTransactions()
    var
        EditDeleteTransaction: Codeunit EditDeleteTransaction;
    begin
        EditDeleteTransaction.EditDeleteTransaction();
    end;

    // procedure CalculateRunningBalance()
    // var
    //     EditDeleteTransactionQueue: Record "Edit Delete Transactions Queue";
    //     CustomCustLedgerEntry: Codeunit CustomCustLedgerEntry;
    //     CustLedgEntry: Record "Cust. Ledger Entry";
    //     RunningBalanceCal_Bool: Boolean;
    // begin
    //     EditDeleteTransactionQueue.Reset();
    //     EditDeleteTransactionQueue.SetRange("Entry Type", EditDeleteTransactionQueue."Entry Type"::" ");
    //     EditDeleteTransactionQueue.SetRange("Running Balance Calculation", false);
    //     EditDeleteTransactionQueue.SetRange(Unapplied, true);
    //     EditDeleteTransactionQueue.SetRange(Reverse, true);
    //     EditDeleteTransactionQueue.SetRange(Exclude, true);
    //     if EditDeleteTransactionQueue.FindSet() then
    //         repeat
    //             CustLedgEntry.Reset();
    //             if CustLedgEntry.Get(EditDeleteTransactionQueue."CLE Entry No.") then begin
    //                 RunningBalanceCal_Bool := CustomCustLedgerEntry.RunningBalancePostingDateWise(CustLedgEntry);
    //                 if RunningBalanceCal_Bool then begin
    //                     EditDeleteTransactionQueue."Running Balance Calculation" := true;
    //                     EditDeleteTransactionQueue.Modify();
    //                 end;
    //             end;
    //         until EditDeleteTransactionQueue.Next() = 0;
    // end;
    //SRBC-378 End

    //SRBC-431 Start
    procedure SendChargesPaymentsEmail()
    var
        EditDeleteQueue: Record "Edit Delete Transactions Queue";
        EmailMsg: Codeunit "Email Message";
        Email: Codeunit Email;
        ChargesCount: Integer;
        PaymentsCount: Integer;
        EpayFeeCount: Integer;
        BodyEmail: Text;
        EmailTemplateLbl: Label 'Hi All,%1Please find the count of charges and payments to be posted today.%1Charges: %2%1Payments: %3%1EpayFee:%4';
        SRSetup: Record "Salon Republic Setup";
    begin
        SRSetup.Get();
        // Count Charges
        EditDeleteQueue.Reset();
        EditDeleteQueue.SetRange("Gnl. Posted", true);
        EditDeleteQueue.SetRange("Gnl. Creation", true);
        EditDeleteQueue.SetRange("Schedule Charges And Payment", true);
        EditDeleteQueue.SetRange("Entry Type", EditDeleteQueue."Entry Type"::Charge);
        EditDeleteQueue.SetRange("Posting Date", Today);
        ChargesCount := EditDeleteQueue.Count;

        // Count Payments
        EditDeleteQueue.Reset();
        EditDeleteQueue.SetRange("Gnl. Posted", true);
        EditDeleteQueue.SetRange("Gnl. Creation", true);
        EditDeleteQueue.SetRange("Schedule Charges And Payment", true);
        EditDeleteQueue.SetRange("Entry Type", EditDeleteQueue."Entry Type"::Payment);
        EditDeleteQueue.SetRange("Posting Date", Today);
        PaymentsCount := EditDeleteQueue.Count;

        //Epay Fee Count
        EditDeleteQueue.Reset();
        EditDeleteQueue.SetRange("Gnl. Posted", true);
        EditDeleteQueue.SetRange("Gnl. Creation", true);
        EditDeleteQueue.SetRange("Schedule Charges And Payment", true);
        EditDeleteQueue.SetRange("Entry Type", EditDeleteQueue."Entry Type"::Payment);
        EditDeleteQueue.SetRange("Posting Date", Today);
        EpayFeeCount := EditDeleteQueue.Count;
        // For email 
        BodyEmail := StrSubstNo(EmailTemplateLbl, '<br>', ChargesCount, PaymentsCount, EpayFeeCount);
        // Email 

        EmailMsg.Create(SRSetup."Daily Posting Receipients", 'Daily Charge/Payment Posting Report', BodyEmail, true);
        Email.Send(EmailMsg, Enum::"Email Scenario"::Default);
    end;
    //SRBC-431 End

    var
        EditDeletePayment_gCU: Codeunit EditDeleteTransaction;
        UpdateAllGenPostedBoolean_gBool: Boolean;

}