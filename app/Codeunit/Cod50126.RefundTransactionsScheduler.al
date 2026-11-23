
//SRBC-455 - LB&NT - 23012026 - Created Job queue to run after data is inserted into Edit delete transaction queue list table where it finds the applied entries, unapplies, creates and apply refund and reapplies the unapplied entries provided in the payload.
//SRBC-455 - LB - 08042026 - Added code in ProcessSingleRefund procedure to populate No.of Attempts field in Editdeletetransactionqueuelist when the process fails
//SRBC-508 - SY - 06082026 - Did changes on procedure-ProcessRefundQueue Added Skip Posting Date validation
//                         - Did changes on procedure-ProcessSingleRefund for update failed status on CLE
codeunit 50126 "Refund Transactions Scheduler"
{
    trigger OnRun()
    begin
        ProcessRefundQueue();
    end;

    procedure ProcessRefundQueue()
    var
        EditDeleteQueue: Record "Edit Delete Transactions Queue";
        SalonSetup: Record "Salon Republic Setup";
        SICU: Codeunit "Single Instance Mgt.";//SRBC-508 06082026
    begin
        SalonSetup.Get();
        EditDeleteQueue.Reset();
        EditDeleteQueue.SetRange("Refund Transactions", true);
        EditDeleteQueue.SetRange("Gnl. Posted", false);
        EditDeleteQueue.SetFilter("CLE Entry No.", '<>%1', 0);
        EditDeleteQueue.SetRange(Exclude, false);
        EditDeleteQueue.SetFilter("No. of attempts", '<%1', SalonSetup."No. of attempts");
        // EditDeleteQueue.SetRange("Entry Type", EditDeleteQueue."Entry Type"::Refund); //AM not required
        if EditDeleteQueue.FindSet() then begin
            SICU.SkipCLEPostingDate(true);//SRBC-508 06082026
            repeat
                ProcessSingleRefund(EditDeleteQueue);
            until EditDeleteQueue.Next() = 0;
            SICU.SkipCLEPostingDate(false);//SRBC-508 06082026
        end;
    end;


    procedure ProcessSingleRefund(var EditDeleteQueue: Record "Edit Delete Transactions Queue")
    var
        CustLedEntry: Record "Cust. Ledger Entry";
        SalonSetup: Record "Salon Republic Setup";
    begin
        SalonSetup.Get();
        CustLedEntry.Get(EditDeleteQueue."CLE Entry No.");
        if not RefundAndApplyCU.FindApplnEntriesDtldtLedgEntry(CustLedEntry) then //To check the applied entries and store in log table
            EditDeleteQueue.Validate("Error Message", CopyStr(GetLastErrorText(), 1, 2000));
        // if not EditDeleteQueue.Unapplied then
        UnApplyRefunEntry(CustLedEntry, EditDeleteQueue, SalonSetup);//SRBC -455 START LB08042024
        if not (EditDeleteQueue."Gnl. Posted" and EditDeleteQueue."Re-Apply CLE") then begin
            EditDeleteQueue."No. of attempts" += 1;
            //SRBC-508 10082026 Start
            if EditDeleteQueue."No. of attempts" >= SalonSetup."No. of attempts" then begin
                EditDeleteQueue.Exclude := true;
                EditDeleteQueue.Validate("Edit Delete Failed", true);
                CustLedEntry.Validate("Edit Delete Failed", true);
                CustLedEntry.Validate("Edit Delete Failure Reason", EditDeleteQueue."Error Message");
                CustLedEntry.Modify();
            end;
            //SRBC-508 10082026 End
        end;//SRBC -455 END
        //AM 28012026
        // if not EditDeleteQueue.Exclude then
        //     EditDeleteQueue."No. of attempts" += 1;
        // if EditDeleteQueue."No. of attempts" = SalonSetup."No. of attempts" then
        //     EditDeleteQueue.Exclude := true;
        EditDeleteQueue.Modify();
    end;

    procedure UnApplyRefunEntry(CustLedEntry: Record "Cust. Ledger Entry"; var EditDeleteQueue: Record "Edit Delete Transactions Queue"; SalonSetup: Record "Salon Republic Setup")
    begin
        if not EditDeleteQueue.Unapplied then
            if not UnApplyEntriesCU.UnApplyCustLedEntries(CustLedEntry) then  //Unapply the applied entries on the Provide Cust ledger entry
                EditDeleteQueue.Validate("Error Message", CopyStr(GetLastErrorText(), 1, 2000))
            else begin
                EditDeleteQueue.Validate(Unapplied, true);
                // if not EditDeleteQueue."Gnl. Creation" then
                //     CreateRefundJournal(CustLedEntry, EditDeleteQueue, SalonSetup)
                // else
            end;
        if (not EditDeleteQueue."Gnl. Posted") and (EditDeleteQueue.Unapplied) then
            CreateRefundJournal(CustLedEntry, EditDeleteQueue, SalonSetup)
    end;

    procedure CreateRefundJournal(CustLedEntry: Record "Cust. Ledger Entry"; var EditDeleteQueue: Record "Edit Delete Transactions Queue"; SalonSetup: Record "Salon Republic Setup")
    begin
        if not RefundAndApplyCU.CreateAndApplyRefund(CustLedEntry, EditDeleteQueue) then  //Create and apply a refund for the same entry
            EditDeleteQueue.Validate("Error Message", CopyStr(GetLastErrorText(), 1, 2000))
        else begin
            // EditDeleteQueue.Validate("Gnl. Creation", true);
            if EditDeleteQueue."Gnl. Posted" then
                if not EditDeleteQueue."Re-Apply CLE" then
                    ReapplyCLE(CustLedEntry, EditDeleteQueue);
        end;
    end;

    procedure ReapplyCLE(CustLedEntry: Record "Cust. Ledger Entry"; var EditDeleteQueue: Record "Edit Delete Transactions Queue")
    begin
        if not RefundAndApplyCU.ReapplyUnappliedEntries(CustLedEntry."Entry No.") then  //Refund the unapplied entries for the same entry 
            EditDeleteQueue.Validate("Error Message", CopyStr(GetLastErrorText(), 1, 2000))
        else begin
            EditDeleteQueue.Validate("Re-Apply CLE", true);
            EditDeleteQueue.Validate(Exclude, true);
            EditDeleteQueue.Validate("Error Message", '');
        end;
    end;

    var
        UnApplyEntriesCU: Codeunit "UnApply Entries";
        RefundAndApplyCU: Codeunit "Refund Edit Delete Transaction";


}

