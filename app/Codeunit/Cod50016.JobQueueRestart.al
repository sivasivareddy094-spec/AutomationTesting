codeunit 50016 "Job Queue Restart"
{
    TableNo = "Job Queue Entry";
    trigger OnRun()
    var
        CustomCustLedgerEntry: Codeunit CustomCustLedgerEntry;
    begin
        //CustomCustLedgerEntry.RunningBalanceCustomerWise(Rec."Parameter String");
    end;

    var
        myInt: Integer;
}