//Created By AR_14072025
page 88108 ApiPageName_schooltable
{
    PageType = API;
    Caption = 'Schootable';
    APIPublisher = 'Dataverse';
    APIGroup = 'VirtualTable';
    APIVersion = 'v2.0';
    EntityName = 'schooltable';
    EntitySetName = 'schooltable';
    SourceTable = schooltable;
    ODataKeyFields = SystemId;
    DelayedInsert = true;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {


                field(systemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(id; Rec.ID)
                {
                    Caption = 'ID';
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                }
                field(course; Rec.Course)
                {
                    Caption = 'Course';
                }
            }
        }
    }
}