/// <summary>
/// PageExtension GenJournalsExt (ID 50009) extends Record General Journal.
///SRBC-210 - Added New Field Sr_Description.
///         - Flow Sr_Description same as Standard Description field.  
/// </summary>
//SRBC-479 - SY - 20022026 Added field "Queue Table Entry No." on this page
//SRBC-352 - AM - 28042026 - Added a new field Late fee frequency
pageextension 50009 GenJournalsExt extends "General Journal"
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
                ToolTip = 'Specifies the value of the License field.';
            }
            field("Agreement ID"; Rec."Agreement ID")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Agreement ID field.';
            }
            field("Payment Method Code"; Rec."Payment Method Code")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Payment Method Code field.';
            }
            field("Charge Payment Type"; Rec."Charge Payment Type")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Charge Payment Type field.';
            }
            field("Transaction Type CRM"; Rec."Transaction Type CRM")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Transaction Type CRM field.';
            }
            field(FromPowerFlow; Rec.FromPowerFlow)
            {
                ApplicationArea = All;
                Caption = 'FromPowerFlow', Locked = true;
            }
            field(ReversedFromCRM; Rec.ReversedFromCRM)
            {
                ApplicationArea = All;
                Caption = 'ReversedFromCRM', Locked = true;
            }
            field("Edit Charge"; Rec."Edit Charge")
            {
                ApplicationArea = All;
                Caption = 'Edit Charge', Locked = true;
            }
            field("Delete Charge"; Rec."Delete Charge")
            {
                ApplicationArea = All;
                Caption = 'Delete Charge', Locked = true;
            }
            field("Edit Payment"; Rec."Edit Payment")
            {
                ApplicationArea = All;
                Caption = 'Edit Payment', Locked = true;
            }
            field("Delete Payment"; Rec."Delete Payment")
            {
                ApplicationArea = All;
                Caption = 'Delete Payment', Locked = true;
            }
            field("Edit Discount"; Rec."Edit Discount")
            {
                ApplicationArea = All;
                Caption = 'Edit Discount', Locked = true;
            }
            field("Delete Discount"; Rec."Delete Discount")
            {
                ApplicationArea = All;
                Caption = 'DeleteDiscount', Locked = true;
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
    actions
    {
        modify(ImportPayrollFile)
        {
            Visible = true;
        }
    }
}
