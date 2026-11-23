/// <summary>
/// Page Licensee Agreement - Dataverse (ID 50016).
/// </summary>
page 50016 "Licensee Agreement - Dataverse"
{
    ApplicationArea = All;
    Caption = 'Licensee Agreement - Dataverse';
    PageType = List;
    SourceTable = "CDS sr_licenseeagreement";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(sr_licenseeagreementId; Rec.sr_licenseeagreementId)
                {
                    ToolTip = 'Specifies the value of the Licensee Agreement field.';
                }
                field(sr_agreementid; Rec.sr_agreementid)
                {
                    ToolTip = 'Specifies the value of the Agreement field.';
                }
                field(sr_docusignrolename; Rec.sr_docusignrolename)
                {
                    ToolTip = 'Specifies the value of the Docusign Role Name field.';
                }
                field(sr_licenseeid; Rec.sr_licenseeid)
                {
                    ToolTip = 'Specifies the value of the Licensee field.';
                }
                field(sr_name; Rec.sr_name)
                {
                    ToolTip = 'Specifies the value of the Name field.';
                }
                field(CreatedBy; Rec.CreatedBy)
                {
                    ToolTip = 'Specifies the value of the Created By field.';
                }
                field(CreatedOn; Rec.CreatedOn)
                {
                    ToolTip = 'Specifies the value of the Created On field.';
                }
                field(ModifiedBy; Rec.ModifiedBy)
                {
                    ToolTip = 'Specifies the value of the Modified By field.';
                }
                field(ModifiedOn; Rec.ModifiedOn)
                {
                    ToolTip = 'Specifies the value of the Modified On field.';
                }
                field(statecode; Rec.statecode)
                {
                    ToolTip = 'Specifies the value of the Status field.';
                }
                field(statuscode; Rec.statuscode)
                {
                    ToolTip = 'Specifies the value of the Status Reason field.';
                }
            }
        }
    }
}
