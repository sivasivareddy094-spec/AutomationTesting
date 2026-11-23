page 50126 "License List Customer"
{
    ApplicationArea = All;
    Caption = 'Licensee List';
    PageType = List;
    SourceTable = "License List Customer Wise";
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

                field(sr_License_number; Rec.sr_License_number)
                {
                    ToolTip = 'Specifies the value of the CRM License Number field.';
                }
                field(sr_LicenseId; Rec.sr_LicenseId)
                {
                    ToolTip = 'Specifies the value of the CRM License GUID field.';
                }


            }
        }
    }


}
