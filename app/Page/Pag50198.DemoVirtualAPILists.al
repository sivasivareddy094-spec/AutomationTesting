page 50198 DemoVirtualAPILists
{
    APIGroup = 'automate';
    APIPublisher = 'GtrTek';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'demoVirtualAPILists';
    DelayedInsert = true;
    EntityCaption = 'Demo VirtualTables';
    EntitySetCaption = 'Demo VirtualTables';
    EntityName = 'demoVirtualTableList';
    EntitySetName = 'demoVirtualTableLists';
    PageType = API;
    SourceTable = DemoVirtualTable;
    ODataKeyFields = SystemId;

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(System_Id; Rec.SystemId)
                {
                    Caption = 'SystemID';
                }
                field(EntryNo; Rec."Entry No.")
                {
                    Caption = 'EntryNo';
                }
                field(Code; Rec.Code)
                {
                    Caption = 'Code';
                }
                field(Description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(Amount; Rec.Amount)
                {
                    Caption = 'Amount';
                }
                field(WeeklyFee; Rec."Weekly Fee")
                {
                    Caption = 'WeeklyFee';
                }
                field(StartDate; Rec."Start Date")
                {
                    Caption = 'StartDate';
                }
                field(EndDate; Rec."End Date")
                {
                    Caption = 'EndDate';
                }
            }
        }
    }
}
