//SRBC-210 - Added New Field Sr_Description.
//         - Flow Sr_Description same as Standard Description field.  
pageextension 50012 PaymentJnlExt extends "Payment Journal"
{
    layout
    {
        addbefore(Description)
        {
            field(Sr_Description; Rec.Sr_Description)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Sr_Description field.';
            }
        }
        addafter("Shortcut Dimension 2 Code")
        {
            field(License; Rec.License)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the LicenseID field.';
            }
            field("Agreement ID"; Rec."Agreement ID")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Agreement ID field.';
            }
            field("Error Message"; Rec."Error Message")
            {
                ApplicationArea = All;
                Caption = 'Error Message', Locked = true;
            }
        }
    }
}
