//Created By HT_14072025
page 88106 "EmployeeVirtualApiPage"
{
    APIGroup = 'Himanshi';
    APIPublisher = 'GtrTek';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'EmployeeVirtualAPILists';
    DelayedInsert = true;
    EntityCaption = 'EmployeeVirtualTable';
    EntitySetCaption = 'EmployeeVirtualTables';
    EntityName = 'employeeVirtualTableList';
    EntitySetName = 'employeeVirtualTableLists';
    PageType = API;
    SourceTable = "Employee Virtual Table";
    ODataKeyFields = SystemId;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(SystemId; Rec.SystemId)
                {
                    Caption = 'fieldCaption';

                }
                field(Id; Rec.Id)
                {
                    Caption = 'Id';

                }
                field(Name; Rec.Name)
                {
                    Caption = 'Name';

                }
                field(Address; Rec.Address)
                {
                    Caption = 'Address';

                }
                field(Contact; Rec.Contact)
                {
                    Caption = 'Contact';

                }

            }
        }
    }
}