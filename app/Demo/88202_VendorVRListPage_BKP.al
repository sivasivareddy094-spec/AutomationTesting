//SR_BKP - Practice VR ListPage - 15072025
page 88202 "Vendor VR ListPage"
{
    Caption = 'Vendor VR ListPage';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Vendor VR Table";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field("Entry No."; Rec."EntryNo")
                {
                    Caption = 'Entry No.';
                }
                field("Vendor No."; Rec."VendorNo")
                {
                    Caption = 'Vendor No.';
                }
                field("Vendoe Name"; Rec."VendorName")
                {
                    Caption = 'Vendor Name';
                }
                field(Description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(Contact; Rec.Contact)
                {
                    Caption = 'Contact';
                }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(BKP_CheckAPIPage)
            {
                trigger OnAction()
                begin

                end;
            }
        }
    }

    var
        myInt: Integer;
}