//Create an API page by AA- 15-07-2025
page 88304 "Test Agreement API"
{
    PageType = API;
    SourceTable = "Test Agreement VR Table";
    APIPublisher = 'GtrTek';
    APIGroup = 'demo';
    APIVersion = 'v2.0';
    EntityName = 'testAgreement';
    EntitySetName = 'testAgreements';
    ODataKeyFields = SystemId;
    DelayedInsert = true;
    Caption = 'Test Agreement API';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field(SystemId; Rec.SystemId) { }
                field(CustomerNo; Rec."Customer No.") { }
                field(PlanCode; Rec."Plan Code") { }
                field(StartDate; Rec."Start Date") { }
                field(EndDate; Rec."End Date") { }
                field(Amount; Rec."Amount") { }
            }
        }
    }
}