//Created By AR_14072025
table 80104 "schooltable"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; ID; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(2; Name; Text[40])
        {
            InitValue = '';
            Editable = true;
            NotBlank = true;
            DataClassification = ToBeClassified;
        }
        field(3; Course; Option)
        {
            OptionMembers = python,css,java,sql,"full stack java";
        }
    }
    keys
    {
        key(PK; ID)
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