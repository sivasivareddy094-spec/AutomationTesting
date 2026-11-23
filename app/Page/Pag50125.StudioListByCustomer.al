page 50125 "Studio List Customer"
{
    ApplicationArea = All;
    Caption = 'Studio List';
    PageType = List;
    SourceTable = "Studio List Customer Wise";
    RefreshOnActivate = true;
    Editable = false;
    DeleteAllowed = true;
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(sr_Name; Rec.sr_Name)
                {
                    ToolTip = 'Specifies the value of the Name field.';
                }

                field(sr_studio_number; Rec.sr_studio_number)
                {
                    ToolTip = 'Specifies the value of the CRM Studio Number field.';
                }
                field(sr_StudioId; Rec.sr_StudioId)
                {
                    ToolTip = 'Specifies the value of the CRM Studio GUID field.';
                }


            }
        }
    }


}
