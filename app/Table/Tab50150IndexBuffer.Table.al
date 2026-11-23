//SRBC-182 - 20241210 - SP - Refund Process change in BC - CRM
table 50150 "Index Buffer"
{
    Caption = 'Index Buffer';
    DataClassification = CustomerContent;

    fields
    {
        field(1; Index; Integer)
        {
            Caption = 'Index';
            DataClassification = CustomerContent;
        }
        field(21; "Cust. Ledger Entry No."; Integer)
        {
            Caption = 'Cust. Ledger Entry No.';
            DataClassification = CustomerContent;
        }
        field(22; "Dtd. Cust. Led. Entry No."; Integer)
        {
            Caption = 'Dtd. Cust. Led. Entry No.';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; Index)
        {
            Clustered = true;
        }
    }
}