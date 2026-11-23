//SRBC-438 AM - 27102025 created table extension to add new fields
tableextension 50009 Vendor extends Vendor
{
    fields
    {
        //didn't start with 50000 because while creating vend from contact it will give error due to transferfields function
        field(50101; "License ID"; Guid)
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