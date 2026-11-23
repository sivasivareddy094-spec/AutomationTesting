//SRBC-210 - Added New Field Sr_Description.
//         - Flow Sr_Description same as Standard Description field.  
//SRBC-479 - SY - 20022026 Added field "Queue Table Entry No." & Varialbe for "Customer Name" in this page
//SRBC-352 - AM - 28042026 - Added a new field Late fee frequency
pageextension 50011 CashRcptExt extends "Cash Receipt Journal"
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
        //SRBC-479 Start
        addafter("Account No.")
        {
            field("Customer Name"; AccName)
            {
                Visible = true;
                ApplicationArea = all;
            }
        }
        //SRBC-479 End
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
            field("Charge Payment Type"; Rec."Charge Payment Type")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Charge Payment Type field.';
            }
            field("Payment Method Code1"; Rec."Payment Method Code")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Payment Method Code field.';
            }
            field("Recipient Bank Account"; Rec."Recipient Bank Account")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Recipient Bank Account field.';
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
            field("Banking Account Info"; Rec."Banking Account Info")
            {
                ApplicationArea = All;
                Caption = 'Banking Account Info', Locked = true;
            }
            field("Epayment Schedule"; Rec."Epayment Schedule")
            {
                ApplicationArea = All;
                Caption = 'Epayment Schedule', Locked = true;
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
        addafter("Apply Entries")
        {
            action("Auto Apply Entries")
            {
                ApplicationArea = All;

                trigger OnAction()
                var
                    AutoApplyEnties: Codeunit "Auto Apply Entries";
                begin
                    //AutoApplyEnties.ApplyEntryForNewPaymentTEST(Rec);
                end;
            }
        }
    }
    //SRBC-479 Start
    trigger OnAfterGetRecord()
    begin
        if Rec."Account No." = '' then
            AccName := '';
    end;
    //SRBC-479 End
}
