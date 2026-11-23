//created by ST14072025
page 80112 "Practice Virtual Api"
{
    PageType = API;
    Caption = 'Practice Virtual Api';
    APIPublisher = 'Gtrtek';
    APIGroup = 'Saksham';
    APIVersion = 'v2.0';
    EntityName = 'practicevirtual';
    EntitySetName = 'practicevirtual';
    SourceTable = "Practice Virtual Table";
    DelayedInsert = true;
    ODataKeyFields = SystemId;
    ApplicationArea = all;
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
                field(sNo; Rec."S.No")
                {
                    Caption = 'S.No';
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                }
                field(contact; Rec.Contact)
                {
                    Caption = 'Contact';
                }
                field(address; Rec.Address)
                {
                    Caption = 'Address';
                }
            }
        }
    }
}