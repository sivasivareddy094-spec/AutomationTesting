page 50011 "Auto Charge Type - Dataverse"
{
    ApplicationArea = All;
    Caption = 'Auto Transaction/Charge Type - Dataverse';
    PageType = List;
    SourceTable = "CDS sr_autochargetype";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(sr_TransactionType; Rec.sr_TransactionType)
                {
                    ToolTip = 'Specifies the value of the Transaction Type Code field.';
                }
                field(sr_autochargecode; Rec.sr_autochargecode)
                {
                    ToolTip = 'Specifies the value of the Auto Charge Code field.';
                }
                field(sr_autochargetypeId; Rec.sr_autochargetypeId)
                {
                    ToolTip = 'Specifies the value of the Auto Charge Type field.';
                }

                field(sr_description; Rec.sr_description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field(sr_LinkedGLAccount; Rec.sr_LinkedGLAccount)
                {
                    ToolTip = 'Specifies the value of the sr_LinkedGLAccount field.';
                }
                field(sr_ChargesCategory; Rec.sr_ChargesCategory)
                {
                    ToolTip = 'Specifies the value of the sr_ChargesCategory field.';
                }
                field(statecode; Rec.statecode)
                {
                    ToolTip = 'Specifies the value of the Status field.';
                }
                field(statuscode; Rec.statuscode)
                {
                    ToolTip = 'Specifies the value of the Status Reason field.';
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
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(CreateInBusinessCentral)
            {
                ApplicationArea = all;
                Caption = 'Create In Business Central';
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Generate the table from the AL Proxy Table';
                trigger OnAction()
                var
                    CdsAutochargeType: Record "CDS sr_autochargetype";
                    CRMIntegrationManagement: Codeunit "CRM Integration Management";
                begin
                    CurrPage.SetSelectionFilter(CdsAutochargeType);
                    CRMIntegrationManagement.CreateNewRecordsFromCRM(CdsAutochargeType);
                end;
            }
        }
    }
    trigger OnInit()
    begin
        Codeunit.Run(Codeunit::"CRM Integration Management");
        Commit(); //MSFT
    end;

    procedure SetCurrentlyCoupledCDSAutoChargeType(CdsAutoChargeType: Record "CDS sr_autochargetype")
    begin
        CurrentlyCoupledCDSPayment := CdsAutoChargeType;
    end;

    var
        CurrentlyCoupledCDSPayment: Record "CDS sr_autochargetype";
}
