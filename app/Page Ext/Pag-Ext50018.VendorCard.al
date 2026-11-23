//SRBC-438 - SY - 30102025 - Added field License ID on page
pageextension 50018 "Vendor Card Ext" extends "Vendor Card"
{
    layout
    {
        addlast(General)
        {
            field("License ID"; Rec."License ID")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the License ID field.', Comment = '%';
            }
        }
    }
    actions { }
    var
        myInt: Integer;
}