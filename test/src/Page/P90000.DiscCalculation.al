page 90000 "Discount Calculation Card"
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = "Discount Calculation";
    Caption = 'Discount Calculation';

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';

                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = All;
                }

                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }

                field("Original Amount"; Rec."Original Amount")
                {
                    ApplicationArea = All;
                }

                field("Discount %"; Rec."Discount %")
                {
                    ApplicationArea = All;
                }

                field("Discount Amount"; Rec."Discount Amount")
                {
                    ApplicationArea = All;
                }

                field("Final Amount"; Rec."Final Amount")
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(CalculateDiscount)
            {
                Caption = 'Calculate Discount';
                ApplicationArea = All;
                Image = Calculate;

                trigger OnAction()
                begin
                    Rec.CalculateDiscount();
                    Rec.Modify(true);
                    CurrPage.Update(false);
                end;
            }
        }
    }
}