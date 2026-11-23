//SRBC-455 - LB&NT -16012026 - Created this table for storing unapplied refund entries.
table 50211 "Unapplied CLE Buffer"
{
    Caption = 'Unapplied CLE Log';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }

        field(2; "Source CLE Entry No."; Integer)
        {
            Caption = 'Source CLE Entry No.';
            DataClassification = ToBeClassified;
        }

        field(3; "Unapplied CLE Entry No."; Integer)
        {
            Caption = 'Unapplied CLE Entry No.';
            DataClassification = ToBeClassified;
        }

        field(4; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            TableRelation = Customer;
            DataClassification = ToBeClassified;
        }

        field(5; "Document Type"; Enum "Gen. Journal Document Type")
        {
            Caption = 'Document Type';
            DataClassification = ToBeClassified;
        }

        field(6; "Document No."; Code[20])
        {
            Caption = 'Document No.';
            DataClassification = ToBeClassified;
        }

        field(7; "Posting Date"; Date)
        {
            Caption = 'Posting Date';
            DataClassification = ToBeClassified;
        }

        field(8; Amount; Decimal)
        {
            Caption = 'Amount';
            DataClassification = ToBeClassified;
        }

        field(9; "Unapplied Date-Time"; DateTime)
        {
            Caption = 'Unapplied Date-Time';
            DataClassification = ToBeClassified;
        }

        field(10; "Unapplied By User"; Code[50])
        {
            Caption = 'Unapplied By User';
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }

        // key(KeyBySourceCLE; "Source CLE Entry No.")
        // {
        // }

        // key(KeyByCustomer; "Customer No.", "Posting Date")
        // {
        // }
    }
}
