//SR_BKP - Practice VR ListPage - 15072025
page 88203 "Vendor VR API ListPage"
{
    Caption = 'Vendor VR API ListPage';
    APIGroup = 'SR_GtrTek';
    APIPublisher = 'BKP';
    APIVersion = 'v2.0';
    EntityName = 'vendorVRListPage';
    EntitySetName = 'vendorVRListPages';
    EntityCaption = 'vendorVRTable';
    EntitySetCaption = 'vendorVRTables';
    PageType = API;
    SourceTable = "Vendor VR Table";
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
                field(EntryNo; Rec."EntryNo")
                {
                    Caption = 'Entry No.';
                }
                field("VendorNo"; Rec."VendorNo")
                {
                    Caption = 'Vendor No.';
                }
                field("VendorName"; Rec."VendorName")
                {
                    Caption = 'Vendor Name';
                }
                field(Description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(Contact; Rec.Contact)
                {
                    Caption = 'Contact';
                }
            }
        }
    }
}