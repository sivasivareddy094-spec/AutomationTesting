//SRBC-188 - 20241126 - Duplicate/Multiple Payment method Creation for the same bank account.
//                    - Added new fields ID 50104 to 50109
//                    - Added duplicate fields with name "ID2" to validate with orignial field.
pageextension 50014 CustBankAccCard extends "Customer Bank Account Card"
{
    layout
    {
        addafter("Transit No.")
        {
            field("Bank Account Number"; Rec."Bank Account Number")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Bank Account Number field.', Comment = '%';
            }
            field("Transit Number"; Rec."Transit Number") { ApplicationArea = all; }

            field("Account Type"; Rec."Account Type")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Specifies the value of the Account Type field.';
            }
            field("License ID"; Rec."License ID")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Specifies the value of the LicenseID field.';
            }
            field("Agreement ID"; Rec."Agreement ID")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Specifies the value of the Agreement ID field.';
            }
            field("Bank Account Info"; Rec."Bank Account Info")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Specifies the value of the Bank Account Info field.';
            }
            field(IsCRM; Rec.IsCRM)
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Specifies the value of the IsCRM field.';
                //Editable = false;
            }
            field("Cancel Setup Intent"; Rec."Cancel Setup Intent")
            {
                ApplicationArea = All;
                //Editable = false;
                ToolTip = 'Specifies the value of the Cancel Setup Intent field.', Comment = '%';
            }
            field("Stripe Customer ID2"; Rec."Stripe Customer ID2")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Payment Method ID2"; Rec."Payment Method ID2")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Setup Intent ID2"; Rec."Setup Intent ID2")
            {
                ApplicationArea = Basic, Suite;
            }
            field("Card URL2"; Rec."Card URL2")
            {
                ApplicationArea = Basic, Suite;
            }
        }
    }
}
