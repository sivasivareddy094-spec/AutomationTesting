//SRBC-266 - 10012025 - SY - Created page of "Agreement Payment Plan Dataverse"
//SRBC-409 - 20250826 - NU - Added a new field sr_typeofpaymentplan
//  
page 50032 "Payment Plan-Dataverse"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "CDS sr_AgreementPaymentPlan";
    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field(sr_AgreementPaymentPlanId; Rec.sr_AgreementPaymentPlanId)
                {
                    ToolTip = 'Specifies the value of the Agreement Payment Plan field.', Comment = '%';
                }
                //SRBC-409
                field(sr_typeofpaymentplan; Rec.sr_typeofpaymentplan)
                {
                    ToolTip = 'Specifies the value of the sr_typeofpaymentplan field.', Comment = '%';
                }
                //SRBC-409
                field(CreatedBy; Rec.CreatedBy)
                {
                    ToolTip = 'Specifies the value of the Created By field.', Comment = '%';
                }
                field(CreatedOn; Rec.CreatedOn)
                {
                    ToolTip = 'Specifies the value of the Created On field.', Comment = '%';
                }
                field(CreatedOnBehalfBy; Rec.CreatedOnBehalfBy)
                {
                    ToolTip = 'Specifies the value of the Created By (Delegate) field.', Comment = '%';
                }
                field(ExchangeRate; Rec.ExchangeRate)
                {
                    ToolTip = 'Specifies the value of the Exchange Rate field.', Comment = '%';
                }
                field(ImportSequenceNumber; Rec.ImportSequenceNumber)
                {
                    ToolTip = 'Specifies the value of the Import Sequence Number field.', Comment = '%';
                }
                field(ModifiedBy; Rec.ModifiedBy)
                {
                    ToolTip = 'Specifies the value of the Modified By field.', Comment = '%';
                }
                field(ModifiedOn; Rec.ModifiedOn)
                {
                    ToolTip = 'Specifies the value of the Modified On field.', Comment = '%';
                }
                field(ModifiedOnBehalfBy; Rec.ModifiedOnBehalfBy)
                {
                    ToolTip = 'Specifies the value of the Modified By (Delegate) field.', Comment = '%';
                }
                field(OverriddenCreatedOn; Rec.OverriddenCreatedOn)
                {
                    ToolTip = 'Specifies the value of the Record Created On field.', Comment = '%';
                }
                field(OwnerId; Rec.OwnerId)
                {
                    ToolTip = 'Specifies the value of the Owner field.', Comment = '%';
                }
                field(OwningBusinessUnit; Rec.OwningBusinessUnit)
                {
                    ToolTip = 'Specifies the value of the Owning Business Unit field.', Comment = '%';
                }
                field(OwningTeam; Rec.OwningTeam)
                {
                    ToolTip = 'Specifies the value of the Owning Team field.', Comment = '%';
                }
                field(OwningUser; Rec.OwningUser)
                {
                    ToolTip = 'Specifies the value of the Owning User field.', Comment = '%';
                }
                field(sr_Agreement; Rec.sr_Agreement)
                {
                    ToolTip = 'Specifies the value of the Agreement field.', Comment = '%';
                }
                field(sr_EnvelopID; Rec.sr_EnvelopID)
                {
                    ToolTip = 'Specifies the value of the EnvelopID field.', Comment = '%';
                }
                field(sr_EstimatedPlanCompletionDate; Rec.sr_EstimatedPlanCompletionDate)
                {
                    ToolTip = 'Specifies the value of the Estimated Plan Completion Date field.', Comment = '%';
                }
                field(sr_LicenseeThirdPartyEnteringPaymentPlan; Rec.sr_LicenseeThirdPartyEnteringPaymentPlan)
                {
                    ToolTip = 'Specifies the value of the Licensee / Third Party Entering Payment Plan field.', Comment = '%';
                }
                field(sr_PaymentPlanStatus; Rec.sr_PaymentPlanStatus)
                {
                    ToolTip = 'Specifies the value of the Payment Plan Status field.', Comment = '%';
                }
                field(sr_PlanStartDate; Rec.sr_PlanStartDate)
                {
                    ToolTip = 'Specifies the value of the Plan Start Date field.', Comment = '%';
                }
                field(sr_TotalWeeklyPaymentAmount; Rec.sr_TotalWeeklyPaymentAmount)
                {
                    ToolTip = 'Specifies the value of the Total Weekly Payment Amount field.', Comment = '%';
                }
                field(sr_totalweeklypaymentamount_Base; Rec.sr_totalweeklypaymentamount_Base)
                {
                    ToolTip = 'Specifies the value of the Total Weekly Payment Amount (Base) field.', Comment = '%';
                }
                field(sr_WeeklyAdditionalPaymentAmount; Rec.sr_WeeklyAdditionalPaymentAmount)
                {
                    ToolTip = 'Specifies the value of the Weekly Additional Payment Amount: field.', Comment = '%';
                }
                field(sr_weeklyadditionalpaymentamount_Base; Rec.sr_weeklyadditionalpaymentamount_Base)
                {
                    ToolTip = 'Specifies the value of the Weekly Additional Payment Amount: (Base) field.', Comment = '%';
                }
                field(statecode; Rec.statecode)
                {
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
                field(statuscode; Rec.statuscode)
                {
                    ToolTip = 'Specifies the value of the Status Reason field.', Comment = '%';
                }
                field(SystemId; Rec.SystemId)
                {
                    ToolTip = 'Specifies the value of the SystemId field.', Comment = '%';
                }
                field(TimeZoneRuleVersionNumber; Rec.TimeZoneRuleVersionNumber)
                {
                    ToolTip = 'Specifies the value of the Time Zone Rule Version Number field.', Comment = '%';
                }
                field(TransactionCurrencyId; Rec.TransactionCurrencyId)
                {
                    ToolTip = 'Specifies the value of the Currency field.', Comment = '%';
                }
                field(UTCConversionTimeZoneCode; Rec.UTCConversionTimeZoneCode)
                {
                    ToolTip = 'Specifies the value of the UTC Conversion Time Zone Code field.', Comment = '%';
                }
                field(VersionNumber; Rec.VersionNumber)
                {
                    ToolTip = 'Specifies the value of the Version Number field.', Comment = '%';
                }

            }
        }
        area(Factboxes)
        {

        }
    }

    actions
    {
        area(Processing)
        {
            //SRBC-266 Start - 13012025
            action(CreateInBusinessCentral)
            {
                ApplicationArea = all;
                Caption = 'Create In Business Central';
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Generate the table from the AL Proxy Table';
                trigger OnAction()
                var
                    CDSAgreementPaymentPlan: Record "CDS sr_AgreementPaymentPlan";
                    CRMIntegrationManagement: Codeunit "CRM Integration Management";
                begin
                    CurrPage.SetSelectionFilter(CDSAgreementPaymentPlan);
                    CRMIntegrationManagement.CreateNewRecordsFromCRM(CDSAgreementPaymentPlan);
                end;
            }
            //SRBC-266 End - 13012025
        }
    }
    trigger OnInit()
    begin
        Codeunit.Run(Codeunit::"CRM Integration Management");
        Commit(); //MSFT
    end;

    procedure SetCurrentlyCoupledCDSPaymentPlan(CdsPaymentPlan: Record "CDS sr_AgreementPaymentPlan")
    begin
        CurrentlyCoupledCDSPaymentPlan := CdsPaymentPlan;
    end;

    var
        CurrentlyCoupledCDSPaymentPlan: Record "CDS sr_AgreementPaymentPlan";
}