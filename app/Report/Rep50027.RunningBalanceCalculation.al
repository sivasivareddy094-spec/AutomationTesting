//SRBC-378 NOTE - After deploy this report we have to enable booelan Running balance Calculation in Edit delete transaction for that running balance calculated
report 50027 "Running Balance Calculation"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    dataset
    {
        dataitem(Integer; Integer)
        {
            DataItemTableView = sorting(Number) where(Number = filter(1));
            trigger OnAfterGetRecord()
            var
                EditDeleteTransactionQueue: Record "Edit Delete Transactions Queue";
                CustomCustLedgerEntry: Codeunit CustomCustLedgerEntry;
                CustLedgEntry: Record "Cust. Ledger Entry";
                RunningBalanceCal_Bool: Boolean;
            begin
                EditDeleteTransactionQueue.Reset();
                EditDeleteTransactionQueue.SetRange("Entry Type", EditDeleteTransactionQueue."Entry Type"::" ");
                EditDeleteTransactionQueue.SetRange("Running Balance Calculation", false);
                EditDeleteTransactionQueue.SetRange(Unapplied, true);
                EditDeleteTransactionQueue.SetRange(Reverse, true);
                EditDeleteTransactionQueue.SetRange(Exclude, true);
                if EditDeleteTransactionQueue.FindSet() then
                    repeat
                        CustLedgEntry.Reset();
                        if CustLedgEntry.Get(EditDeleteTransactionQueue."CLE Entry No.") then begin
                            //RunningBalanceCal_Bool := CustomCustLedgerEntry.RunningBalanceCustomerWise(CustLedgEntry."Customer No.");
                            RunningBalanceCal_Bool := CustomCustLedgerEntry.RunningBalancePostingDateWise(CustLedgEntry);
                            if RunningBalanceCal_Bool then begin
                                EditDeleteTransactionQueue."Running Balance Calculation" := true;
                                EditDeleteTransactionQueue.Modify();
                            end;
                        end;
                    until EditDeleteTransactionQueue.Next() = 0;
            end;

        }
    }

    var
        myInt: Integer;
}