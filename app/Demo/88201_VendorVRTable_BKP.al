//SR_BKP - Practice VR Table - 15072025
table 88201 "Vendor VR Table"
{
    DataClassification = ToBeClassified;
    Caption = 'Vendor VR Table';

    fields
    {
        field(1; "EntryNo"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(2; "VendorNo"; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(3; "VendorName"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Description"; Text[100])
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Contact"; Integer)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(PK; "EntryNo")
        {
            Clustered = true;
        }
    }
}