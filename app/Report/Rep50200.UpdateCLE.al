report 50200 "Update CLE"
{
    //ApplicationArea = all;
    Caption = 'Update CLE';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    UseRequestPage = false;
    dataset
    {
        dataitem(CLE; "Cust. Ledger Entry")
        {
            DataItemTableView = sorting("Entry No.");

            trigger OnPreDataItem()
            var
                myInt: Integer;
            begin
                CLE.SetFilter(ModifiedDate, '%1..%2', Today - 1, Today);
            end;

            trigger OnAfterGetRecord()
            var
                cust: Record Customer;
                MODAgreements: Record Agreements;
            begin
                CLE.Validate("Sync Number", 0);
                CLE.Validate("Sync Number", 1);
                CLE.Validate("Modified On", CurrentDateTime);
                CLE.Modify(true);

                //if CLE."Agreement ID" <> '' then begin
                //MODAgreements.Reset();
                // if MODAgreements.Get(CLE."Agreement ID") then begin
                //     ModAgreements.Validate("Security Deposit Amount", 0);
                //     ModAgreements.Validate("Security Deposit Amount", 1);
                //     ModAgreements.Validate("Modified On", CurrentDateTime);
                //     ModAgreements.Modify(true);
                // end;
                //end;
            end;

        }
    }
}
