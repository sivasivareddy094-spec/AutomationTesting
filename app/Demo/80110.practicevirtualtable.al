//created by ST14072025

table 80110 "Practice Virtual Table"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "S.No"; Integer)
        {
            DataClassification = ToBeClassified;

        }
        field(2; Name; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; Contact; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(4; Address; Code[30])
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "S.No")
        {
            Clustered = true;
        }
    }



}