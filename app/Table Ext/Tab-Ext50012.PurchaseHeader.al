//SRBC-467 - AM - 27102025 - Added field CLE No.,"Agreement ID" and License in Table extension
tableextension 50012 PurchaseHeader extends "Purchase Header"
{
    fields
    {
        // Add changes to table fields here
        field(50000; "CLE No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "Agreement ID"; Guid)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; License; Guid)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        // Add changes to keys here
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;
}