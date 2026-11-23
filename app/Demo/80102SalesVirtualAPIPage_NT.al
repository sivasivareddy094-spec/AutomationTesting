//Created by NT-11072025
page 80102 "SalesVirtualTable API"
{
    PageType = API;
    Caption = 'SalesVirtualAPI';
    APIPublisher = 'GtrTek';
    APIGroup = 'Nancy';
    APIVersion = 'v2.0';
    EntityName = 'salesVirtualTableList';
    EntitySetName = 'salesVirtualTableLists';
    EntityCaption = 'SalesVirtualTable';
    EntitySetCaption = 'SalesVirtualTables';
    SourceTable = "SalesVirtualTable";
    ODataKeyFields = SystemId;
    DelayedInsert = true;
    ApplicationArea = All;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(SystemId; Rec.SystemId)
                {

                }
                field(EntryNo; Rec."Entry No.")
                {

                }
                field(No; Rec.No)
                {

                }
                field(Description; Rec.Description)
                {

                }
            }
        }
    }
}