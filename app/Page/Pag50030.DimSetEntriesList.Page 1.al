page 50030 "Dim Set Entries Temp"
{
    //ApplicationArea = All;
    Caption = 'Dim Set Entries Temp';
    PageType = List;
    SourceTable = "Dimension Set Entry";
    UsageCategory = History;
    //DeleteAllowed = true;
    Permissions = TableData "Dimension Set Entry" = rimd;
    layout
    {
        area(content)
        {
            repeater(General)
            {
                // field("Dimension Set ID"; Rec."Dimension Set ID")
                // {
                //     ToolTip = 'Specifies the value of the Dimension Set ID field.';
                // }
                // field("Dimension Code"; Rec."Dimension Code")
                // {
                //     ToolTip = 'Specifies the dimension.';
                // }
                // field("Dimension Value Code"; Rec."Dimension Value Code")
                // {
                //     ToolTip = 'Specifies the dimension value.';
                // }
                // field("Dimension Value ID"; Rec."Dimension Value ID")
                // {
                //     ToolTip = 'Specifies the value of the Dimension Value ID field.';
                // }
                // field("Dimension Name"; Rec."Dimension Name")
                // {
                //     ToolTip = 'Specifies the descriptive name of the Dimension Code field.';
                // }
                // field("Dimension Value Name"; Rec."Dimension Value Name")
                // {
                //     ToolTip = 'Specifies the descriptive name of the Dimension Value Code field.';
                // }
                // field("Global Dimension No."; Rec."Global Dimension No.")
                // {
                //     ToolTip = 'Specifies the value of the Shortcut Dimension No. field.';
                // }
            }
        }
    }
}
