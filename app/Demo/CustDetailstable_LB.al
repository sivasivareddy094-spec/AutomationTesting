//created by LB for VT Demo
table 80157 "customerdetails"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "id"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(2; "customer_name"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "customer_Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(4; "customer_age"; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; id)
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



}