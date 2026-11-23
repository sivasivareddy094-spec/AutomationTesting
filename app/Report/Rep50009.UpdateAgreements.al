report 50009 "Update Agreements"
{
    ApplicationArea = all;
    Caption = 'Update Agreements';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    UseRequestPage = false;
    dataset
    {
        dataitem(Agreements; Agreements)
        {
            DataItemTableView = sorting("Agreement ID");

            trigger OnPreDataItem()
            var
                myInt: Integer;
            begin
                Agreements.SetRange(ModifiedDate, Today);
            end;

            trigger OnAfterGetRecord()
            var
                cust: Record Customer;
                ModAgreements: Record Agreements;
            begin
                ModAgreements.Reset();
                ModAgreements.Get(Agreements."Agreement ID");
                // if Agreements."Customer Code" = '' then begin  //Update Customer Code
                //     cust.Reset();
                //     cust.SetRange("CRM Agreement ID", Agreements."Agreement ID");
                //     if cust.FindFirst() then
                //         Agreements.Validate("Customer Code", cust."No.");
                // end;
                // Agreements.Validate("Security Deposit Amount", 0);
                // Agreements.Validate("Security Deposit Amount", 1);
                // Agreements.Validate("Modified On", CurrentDateTime);

                if ModAgreements."Customer Code" = '' then begin  //Update Customer Code
                    cust.Reset();
                    cust.SetRange("CRM Agreement ID", ModAgreements."Agreement ID");
                    if cust.FindFirst() then
                        ModAgreements.Validate("Customer Code", cust."No.");
                end;
                ModAgreements.Validate("Security Deposit Amount", 0);
                ModAgreements.Validate("Security Deposit Amount", 1);
                ModAgreements.Validate("Modified On", CurrentDateTime);
                ModAgreements.Modify(true);
                //end;

            end;

        }
    }
}
