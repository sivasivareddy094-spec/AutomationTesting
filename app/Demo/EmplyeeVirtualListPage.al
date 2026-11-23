//Created By HT_14072025
page 88105 "EmployeeVirtualListPage"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Employee Virtual Table";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(Id; Rec.Id)
                {

                }
                field(Name; Rec.Name)
                {

                }
                field(Address; Rec.Address)
                {

                }
                field(Contact; Rec.Contact)
                {

                }
            }
        }
        area(Factboxes)
        {

        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }
        }
    }
}