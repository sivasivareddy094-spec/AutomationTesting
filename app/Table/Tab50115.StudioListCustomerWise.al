table 50115 "Studio List Customer Wise"
{
    Caption = 'Studio List Customer';
    DataClassification = ToBeClassified;

    fields
    {
        field(1; sr_StudioId; GUID)
        {
            Description = 'Unique identifier for entity instances';
            Caption = 'Studio';
            Editable = false;
        }
        field(2; sr_studio_number; Integer)
        {
            Description = 'Studio Number';
            Caption = 'Studio Number';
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
        key(PK; sr_StudioId)
        {
            Clustered = true;
        }
    }
}
