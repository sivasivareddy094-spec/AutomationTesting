tableextension 50003 DtlCusLedgerEntryExt extends "Detailed Cust. Ledg. Entry"
{
    fields
    {
        field(50000; "Charge/Payment Type"; Code[50])
        {
            Caption = 'Charge/Payment Type';
            Editable = false;
            DataClassification = ToBeClassified;
        }
        field(50006; "Charge Category"; Enum "Charges Category")
        {
            //DataClassification = ToBeClassified;
            Editable = false;
            Caption = 'Charge Category';
            CalcFormula = lookup("Auto Charge"."Charge Category" where(Code = field("Charge/Payment Type")));
            FieldClass = FlowField;
        }
    }
}
