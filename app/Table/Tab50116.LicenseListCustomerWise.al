table 50116 "License List Customer Wise"
{
    Caption = 'Licensee List Customer';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; sr_LicenseId; GUID)
        {
            Description = 'Unique identifier for entity instances';
            Caption = 'Licensee';
            Editable = false;
        }
        field(2; sr_License_number; Code[50])
        {
            Description = 'Licensee Number';
            Caption = 'Licensee Number';
        }

        field(3; sr_Name; Text[500])
        {
            Description = 'Name of the Studio record';
            Caption = 'Name';
        }
        field(4; AgridID; GUID)
        {
            Description = 'Unique identifier for entity instances';
            Caption = 'Agrid ID';
            Editable = false;
        }

    }
    keys
    {
        key(PK; sr_LicenseId)
        {
            Clustered = true;
        }
    }
}
