pageextension 50013 CustBankAccListExt extends "Customer Bank Account List"
{
    layout
    {
        addafter(Contact)
        {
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
        }
    }

}
