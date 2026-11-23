//  Create a list page to view demo VR data by AA- 15-07-2025
page 88303 "Test Agreement VR List"
{
    PageType = List;
    SourceTable = "Test Agreement VR Table";
    ApplicationArea = All;
    UsageCategory = Lists;
    Caption = 'Test Agreement VR List';

    layout
    {
        area(Content)
        {
            repeater(Group)
            {
                field("Entry No."; Rec."Entry No.") { }
                field("Customer No."; Rec."Customer No.") { }
                field("Plan Code"; Rec."Plan Code") { }
                field("Start Date"; Rec."Start Date") { }
                field("End Date"; Rec."End Date") { }
                field("Amount"; Rec."Amount") { }
            }
        }
    }
}