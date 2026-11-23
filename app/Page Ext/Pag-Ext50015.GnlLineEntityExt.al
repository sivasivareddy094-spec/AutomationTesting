//SRBC-210 - Added New Field Sr_Description.
//         - Flow Sr_Description same as Standard Description field.  
pageextension 50015 GnlLineEntityExt extends "Gen. Journal Line Entity"
{
    layout
    {
        addafter(journalBatchId)
        {
            field(Sr_Description; Rec.Sr_Description)
            {
                ApplicationArea = All;
                Caption = 'Sr_Description', Locked = true;
            }
            field(License; Rec.License)
            {
                ApplicationArea = All;
                Caption = 'License', Locked = true;
            }
            field("Charge Payment Type"; Rec."Charge Payment Type")
            {
                ApplicationArea = All;
                Caption = 'Charge Payment Type', Locked = true;
            }
            field("Agreement ID"; Rec."Agreement ID")
            {
                ApplicationArea = All;
                Caption = 'Agreement ID', Locked = true;
            }
            field("CRM AccountLedger ID"; Rec."CRM AccountLedger ID")
            {
                ApplicationArea = All;
                Caption = 'CRM AccountLedger ID', Locked = true;
            }
            field(IsCheckDeposit; Rec.IsCheckDeposit)
            {
                ApplicationArea = All;
                Caption = 'IsCheckDeposit', Locked = true;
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
        }
    }
}
