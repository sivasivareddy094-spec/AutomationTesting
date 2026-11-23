page 80180 "customersetailslist"
{
    PageType = List;
    Editable = true;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = customerdetails;
    //CardPageId = "API Employee card";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(Id; Rec.Id)
                {
                    ApplicationArea = all;
                }
                field(customer_name; Rec.customer_name)
                {
                    ApplicationArea = all;
                }
                field(customer_Amount; Rec.customer_Amount)
                {
                    ApplicationArea = all;
                }
                field(customer_age; Rec.customer_age)
                {
                    ApplicationArea = all;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {

        }

    }

    var
        myInt: Integer;
}