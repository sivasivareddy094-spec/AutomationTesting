//SRBC-454 - SY - 25112025 - Create page for calculate running balance for particular customer
page 50041 "Calculate Balance"
{
    PageType = Worksheet;
    UsageCategory = Administration;
    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = '';
                field(CustomerNo; CustomerNo)
                {
                    Caption = 'Customer No.';
                    TableRelation = Customer;
                    ApplicationArea = all;
                }
            }
        }
    }
    var
        CustomerNo: Code[20];

    procedure RunningBalanceForCustomer(): Code[20]
    begin
        exit(CustomerNo);
    end;
}