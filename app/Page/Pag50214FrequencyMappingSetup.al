//SRBC-352 AB Created this page
page 50214 "Frequency Mapping Setup"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Frequency Mapping Setup";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {

                field("Template Name"; Rec."Template Name")
                {
                    ToolTip = 'Specifies the value of the Template Name field.', Comment = '%';
                }
                field("Batch Name"; Rec."Batch Name")
                {
                    ToolTip = 'Specifies the value of the Batch Name field.', Comment = '%';
                }
                field(Frequency; Rec.Frequency)
                {
                    ToolTip = 'Specifies the value of the Frequency field.', Comment = '%';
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