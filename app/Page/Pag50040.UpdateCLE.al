//SRBC-374 - SY - 25112025 - Create page for update CLE
page 50040 "Update Cust Led Entry"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Cust. Ledger Entry";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Payment Status"; Rec."Payment Status")
                {
                    ToolTip = 'Specifies the value of the Payment Status field.';
                    ValuesAllowed = "Pending Settlement", Settled;
                    Editable = true;
                }
                field(Sr_Description; Rec.Sr_Description)
                {
                    Editable = true;
                    ToolTip = 'Specifies the value of the Sr_Description field.';
                }
            }
        }
        area(Factboxes)
        {

        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }
    procedure SetOnOpenFilter(CLEEntry: Integer)
    var
    begin
        CLE_No := CLEEntry;
    end;

    trigger OnOpenPage()
    begin
        Rec.SetFilter("Entry No.", '%1', CLE_No);
    end;

    var
        CLE_No: Integer;
}