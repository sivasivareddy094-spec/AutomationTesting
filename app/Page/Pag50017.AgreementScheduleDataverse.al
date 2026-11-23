/// <summary>
/// Page Agreement Schedule-Dataverse (ID 50017).
/// </summary>
//SRBC-405 - 20082025 - SY - Added new field - sr_renewalLADocuSign
//SRBC-498 - 24062026 - SY - Added field-sr_SequenceNo
page 50017 "Agreement Schedule-Dataverse"
{
    ApplicationArea = All;
    Caption = 'Agreement Schedule-Dataverse';
    PageType = List;
    SourceTable = "CDS sr_agreementschedule";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(sr_agreementid; Rec.sr_agreementid)
                {
                    ToolTip = 'Specifies the value of the Agreement field.';
                }
                field(sr_agreementscheduleId; Rec.sr_agreementscheduleId)
                {
                    ToolTip = 'Specifies the value of the Agreement Schedule field.';
                }
                field(sr_feeduedate; Rec.sr_feeduedate)
                {
                    ToolTip = 'Specifies the value of the Fee Due Date field.';
                }
                field(sr_from; Rec.sr_from)
                {
                    ToolTip = 'Specifies the value of the From field.';
                }
                field(sr_to; Rec.sr_to)
                {
                    ToolTip = 'Specifies the value of the To field.';
                }
                field(sr_weeklylicensefee; Rec.sr_weeklylicensefee)
                {
                    ToolTip = 'Specifies the value of the Weekly License Fee field.';
                }
                field(sr_weeklylicensefee_Base; Rec.sr_weeklylicensefee_Base)
                {
                    ToolTip = 'Specifies the value of the Weekly License Fee (Base) field.';
                }
                field(sr_name; Rec.sr_name)
                {
                    ToolTip = 'Specifies the value of the Name field.';
                }
                field(new_abatementfee; Rec.sr_abatementfee)
                {
                    ToolTip = 'Specifies the value of the Abatment Fee field.';
                }
                field(new_abatementfee_Base; Rec.sr_abatementfee_Base)
                {
                    ToolTip = 'Specifies the value of the Abatment Fee Base field.';
                }
                field(sr_IsLastRow; Rec.sr_IsLastRow)
                {
                    ToolTip = 'Specifies the value of the sr_IsLastRow field.';
                }
                field(sr_renewedfromcrm; Rec.sr_renewedfromcrm)
                {
                    ToolTip = 'Specifies the value of the sr_renewedfromcrm field.';
                }
                //SRBC-405 Start
                field(sr_renewalLADocuSign; Rec.sr_renewalLADocuSign)
                {
                    ToolTip = 'Specifies the value of the Renewal LA DocuSign field.', Comment = '%';
                }
                //SRBC-405 End                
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
                //SRBC-498 Start
                field(sr_SequenceNo; Rec.sr_SequenceNo)
                {
                    ToolTip = 'Specifies the value of the Sequence No field.', Comment = '%';
                }
                //SRBC-498 End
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
                    Cdsagreementschedule: Record "CDS sr_agreementschedule";
                    CRMIntegrationManagement: Codeunit "CRM Integration Management";
                begin
                    CurrPage.SetSelectionFilter(Cdsagreementschedule);
                    CRMIntegrationManagement.CreateNewRecordsFromCRM(Cdsagreementschedule);
                end;
            }
        }
    }
    trigger OnInit()
    begin
        Codeunit.Run(Codeunit::"CRM Integration Management");
        Commit(); //MSFT
    end;

    procedure SetCurrentlyCoupledCDSAgreementSchedule(Cdsagreementschedule: Record "CDS sr_agreementschedule")
    begin
        CurrentlyCoupledCDSPayment := Cdsagreementschedule;
    end;

    var
        CurrentlyCoupledCDSPayment: Record "CDS sr_agreementschedule";
}
