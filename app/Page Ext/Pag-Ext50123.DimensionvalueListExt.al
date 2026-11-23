//SRBC-352 - AG - 23042025 - Created page extension
pageextension 50123 "Dimension Value List Ext" extends "Dimension Value List"
{
    layout
    {
        addafter(Name)
        {
            field("Late Fee"; Rec."Late Fee")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Late Fee field.', Comment = '%';
            }
        }
    }
}