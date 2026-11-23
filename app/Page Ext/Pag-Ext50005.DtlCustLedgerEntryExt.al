pageextension 50005 DtlCustLedgerEntryExt extends "Detailed Cust. Ledg. Entries"
{
    layout
    {

        addafter("Source Code")
        {
            field("Charge/Payment Type"; rec."Charge/Payment Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Charge/Payment Type field.';
            }
            field("Charge Category"; Rec."Charge Category")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Charge Category field.';
            }
        }
    }
}
