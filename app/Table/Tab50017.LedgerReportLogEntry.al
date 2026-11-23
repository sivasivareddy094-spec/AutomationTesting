table 50017 "Ledger Report Log Entry"
{
    DataClassification = ToBeClassified;
    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(2; Status; option)
        {
            OptionMembers = Success,Error;
            DataClassification = ToBeClassified;
        }
        field(3; UserID; Code[20]) { DataClassification = ToBeClassified; }
        field(4; Description; Text[100]) { DataClassification = ToBeClassified; }
        field(5; "Object ID"; Integer) { DataClassification = ToBeClassified; }
        field(6; Error; Text[100]) { DataClassification = ToBeClassified; }
        field(7; "Report Name"; Text[100]) { DataClassification = ToBeClassified; }
        field(8; "Agreement ID"; Guid) { DataClassification = ToBeClassified; }
    }

    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin

    end;

    trigger OnModify()
    begin

    end;

    trigger OnDelete()
    begin

    end;

    trigger OnRename()
    begin

    end;

}