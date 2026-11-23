//Created By ST14072025
page 80111 "Practice Virtual Page"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Practice Virtual Table";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {

                field("S.No"; Rec."S.No")
                {
                    ToolTip = 'Specifies the value of the S.No field.', Comment = '%';
                }
                field(Name; Rec.Name)
                {
                    ToolTip = 'Specifies the value of the Name field.', Comment = '%';
                }
                field(Contact; Rec.Contact)
                {
                    ToolTip = 'Specifies the value of the Contact field.', Comment = '%';
                }
                field(Address; Rec.Address)
                {
                    ToolTip = 'Specifies the value of the Address field.', Comment = '%';
                }
            }
        }
    }
}