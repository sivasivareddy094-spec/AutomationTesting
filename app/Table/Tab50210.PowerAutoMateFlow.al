table 50210 "Power Auto Mate Flow"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(2; Name; Text[100]) { DataClassification = ToBeClassified; }
        field(3; Address; Text[100]) { DataClassification = ToBeClassified; }
        field(4; "Customer ID"; Text[50]) { DataClassification = ToBeClassified; }
        field(5; "Email ID"; Text[80]) { DataClassification = ToBeClassified; }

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