//SRBC-481-SY-10042026 Created this table for insert JsonPayload in Blob datatype field 
table 50212 "Charge Payment Payload"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Entry No."; Integer) { DataClassification = ToBeClassified; AutoIncrement = true; }
        field(2; "Json Payload"; Blob) { DataClassification = ToBeClassified; Subtype = Memo; }
        field(3; "Procedure Name"; Text[100]) { DataClassification = ToBeClassified; }
        field(4; "Created DateTime"; DateTime) { DataClassification = ToBeClassified; }
        field(5; "Queue Inserted"; Boolean) { DataClassification = ToBeClassified; }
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