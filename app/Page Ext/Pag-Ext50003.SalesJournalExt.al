//SRBC-210 - Added New Field Sr_Description.
//         - Flow Sr_Description same as Standard Description field.  
//SRBC-479 - SY - 20022026 Added field "Queue Table Entry No." on this page
//SRBC-352 - AM - 14032026 - Added a new field Late fee frequency
pageextension 50003 SalesJournalExt extends "Sales Journal"
{
    layout
    {
        addafter("<Customer Name>")
        {
            field(Sr_Description; Rec.Sr_Description)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Sr_Description field.';
            }
        }
        addafter("Shortcut Dimension 2 Code")
        {
            field("Charge Payment Type"; Rec."Charge Payment Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Charge/Payment Type field.';
            }
            field("Charge Category"; Rec."Charge Category")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Charge Category field.';
            }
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
            //SRBC-479 Start
            field("Queue Table Entry No."; Rec."Queue Table Entry No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Queue Table Entry No. field.', Comment = '%';
            }
            //SRBC-479 End
            field("Account Ledger GUID CRM"; Rec."Account Ledger GUID CRM")
            {
                ApplicationArea = All;
                Caption = 'Account Ledger GUID CRM', Locked = true;
            }
            //SRBC-352 Start
            field(Frequency; Rec.Frequency)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Late Fee Frequency field.', Comment = '%';
            }
            //SRBC-352 End
        }
    }
}
