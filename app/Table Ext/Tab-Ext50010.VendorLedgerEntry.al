//SRBC-438 AM - 27102025 created table extension to add new fields
tableextension 50010 VendorLedgerEntry extends "Vendor Ledger Entry"
{
    fields
    {
        field(50000; "CLE No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(50001; "License ID"; Guid)
        {
            DataClassification = ToBeClassified;
        }
        field(50002; "Agreement ID"; Guid)
        {
            DataClassification = ToBeClassified;
        }
        field(50003; "Updated CLE"; Boolean)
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