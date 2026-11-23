//SRBC-548 - NU - 29102026 - GL vs Customer Reconciliation Report (Created a new table)
table 50121 "AR Recon Buffer"
{
    // Temporary working table for report 50121 "AR GL vs Customer Recon".
    // Never holds data in the database. Change the object ID to one in your extension's range.
    Caption = 'AR Recon Buffer';
    TableType = Temporary;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
        }
        field(2; "Month End"; Date)
        {
            Caption = 'Month End';
        }
        field(3; "G/L Account No."; Code[20])
        {
            Caption = 'G/L Account No.';
        }
        field(4; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
        }
        field(5; "Document No."; Code[20])
        {
            Caption = 'Document No.';
        }
        field(6; "Source Code"; Code[10])
        {
            Caption = 'Source Code';
        }
        field(7; Description; Text[100])
        {
            Caption = 'Description';
        }
        field(8; "G/L Amount"; Decimal)
        {
            Caption = 'G/L Amount';
        }
        field(9; "Customer Amount"; Decimal)
        {
            Caption = 'Customer Ledger Amount';
        }
        field(10; Difference; Decimal)
        {
            Caption = 'Difference';
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
        key(Sort; "Month End", "G/L Account No.", "Posting Date", "Document No.")
        {
        }
    }
}
