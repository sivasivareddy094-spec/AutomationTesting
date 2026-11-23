//SRBC-352 - 29042026 - AM - Created this table to store the frequency while creating jounral
table 50213 "Frequency Mapping Setup"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Template Name"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Template";
        }
        field(2; "Batch Name"; Code[20])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Batch".Name where("Journal Template Name" = field("Template Name"));
        }
        field(3; Frequency; Enum Frequency)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Template Name", "Batch Name")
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