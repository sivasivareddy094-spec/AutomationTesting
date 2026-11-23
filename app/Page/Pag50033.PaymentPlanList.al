//SRBC-266 - 10012025 - SY - Cretad page for Payment plan
//         - Added action button for Create Epayment Schedule
//SRBC-303 - 06032025 - Added field "Epayment Created By", "Epayment Created DateTime", "Epayment Deletion By", "Epayment Deletion DateTime"
//SRBC-308 - 11032025 - SY - Added field "Stripe Payment Method Status" for update status of Stripe bank account
//         - 24042025 - AM - Added field "Bank Account","BC Cust. Bank Account","Account Name"
//SRBC-409 - 20250826 - NU - Added a new Validation Check 
//                         - if sr_typeofpaymentplan::E-Payment then only created E-Pay Schedules from Agreement Payment Plan.
//SRBC-441 - 06112025 - SY - Did changes on action button - "Create Epayment Schedule"
page 50033 "Payment Plan List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Agreement Payment Plan";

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
                field(sr_Agreement; Rec.sr_Agreement)
                {
                    ToolTip = 'Specifies the value of the Agreement field.', Comment = '%';
                }
                //SRBC-308 start
                field("Bank Account"; Rec."Bank Account Info ID")
                {
                    ToolTip = 'Specifies the value of the Bank Account field.', Comment = '%';
                }
                //SRBC-308 end
                field(sr_EnvelopID; Rec.sr_EnvelopID)
                {
                    ToolTip = 'Specifies the value of the EnvelopID field.', Comment = '%';
                }
                field(sr_EstimatedPlanCompletionDate; Rec.sr_EstimatedPlanCompletionDate)
                {
                    ToolTip = 'Specifies the value of the Estimated Plan Completion Date field.', Comment = '%';
                }
                field(sr_LicThirdPartyEnteringPay; Rec.sr_LicThirdPartyEnteringPay)
                {
                    ToolTip = 'Specifies the value of the Licensee / Third Party Entering Payment Plan field.', Comment = '%';
                }
                field(sr_PaymentPlanStatus; Rec.sr_PaymentPlanStatus)
                {
                    ToolTip = 'Specifies the value of the Payment Plan Status field.', Comment = '%';
                }
                //SRBC-308 start
                field("BC Cust. Bank Account"; Rec."BC Cust. Bank Account")
                {
                    ToolTip = 'Specifies the value of the BC Cust. Bank Account field.', Comment = '%';
                }
                field("Account Name"; Rec.accountname)
                {
                    ToolTip = 'Specifies the value of the BC Cust. Bank Account field.', Comment = '%';
                    ApplicationArea = all;
                }
                field("Stripe Payment Method Status"; Rec."Stripe Payment Method Status")
                {
                    ToolTip = 'Specifies the value of the Stripe Payment Method Status field.', Comment = '%';
                }
                //SRBC-308 End
                field(sr_PlanStartDate; Rec.sr_PlanStartDate)
                {
                    ToolTip = 'Specifies the value of the Plan Start Date field.', Comment = '%';
                }
                field(sr_totalweeklypayamt_Base; Rec.sr_totalweeklypayamt_Base)
                {
                    ToolTip = 'Specifies the value of the Total Weekly Payment Amount (Base) field.', Comment = '%';
                }
                field(sr_TotalWeeklyPaymentAmount; Rec.sr_TotalWeeklyPaymentAmount)
                {
                    ToolTip = 'Specifies the value of the Total Weekly Payment Amount field.', Comment = '%';
                }
                field(sr_weeklyadditionalpayamt_Base; Rec.sr_weeklyadditionalpayamt_Base)
                {
                    ToolTip = 'Specifies the value of the Weekly Additional Payment Amount: (Base) field.', Comment = '%';
                }
                field(sr_WeeklyAdditionalPaymentAmt; Rec.sr_WeeklyAdditionalPaymentAmt)
                {
                    ToolTip = 'Specifies the value of the Weekly Additional Payment Amount: field.', Comment = '%';
                }
                //SRBC-409
                field(sr_typeofpaymentplan; Rec.sr_typeofpaymentplan)
                {
                    ToolTip = 'Specifies the value of the sr_typeofpaymentplan field.', Comment = '%';
                }
                //SRBC-409
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ToolTip = 'Specifies the value of the SystemCreatedAt field.', Comment = '%';
                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                    ToolTip = 'Specifies the value of the SystemCreatedBy field.', Comment = '%';
                }

                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ToolTip = 'Specifies the value of the SystemModifiedAt field.', Comment = '%';
                }
                field(SystemModifiedBy; Rec.SystemModifiedBy)
                {
                    ToolTip = 'Specifies the value of the SystemModifiedBy field.', Comment = '%';
                }
                field("Epayment Schedule Created"; Rec."Epayment Schedule Created")
                {
                    ToolTip = 'Specifies the value of the Epayment Schedule Created field.', Comment = '%';
                }
                //SRBC-303 Start
                field("Epayment Created By"; Rec."Epayment Created By")
                {
                    ToolTip = 'Specifies the value of the Epayment Created By field.', Comment = '%';
                }
                field("Epayment Created DateTime"; Rec."Epayment Created DateTime")
                {
                    ToolTip = 'Specifies the value of the Epayment Created DateTime field.', Comment = '%';
                }
                field("Epayment Deletion By"; Rec."Epayment Deletion By")
                {
                    ToolTip = 'Specifies the value of the Epayment Deletion By field.', Comment = '%';
                }
                field("Epayment Deletion DateTime"; Rec."Epayment Deletion DateTime")
                {
                    ToolTip = 'Specifies the value of the Epayment Deletion DateTime field.', Comment = '%';
                }
                field("Epayment Entry No."; Rec."Epayment Entry No.")
                {
                    ToolTip = 'Specifies the value of the Epayment Entry No. field.', Comment = '%';
                    Visible = false;
                }
                //SRBC-303 End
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
            action("Create Epayment Schedule")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                trigger OnAction()
                var
                    EpaymentManagement_lCodeunit: Codeunit "Epayment Management";
                begin
                    Rec.TestField(sr_typeofpaymentplan, Rec.sr_typeofpaymentplan::"E-Payment"); //SRBC-409
                    //EpaymentManagement_lCodeunit.CreatePaymentPlan(Rec);//SRBC-441 JSG Old
                    EpaymentManagement_lCodeunit.CreateEPaymentFromPaymentPlan(Rec);//SRBC-441 JSG New
                end;
            }
            group(ActionGroupCDS)
            {
                Caption = 'Dataverse';
                Visible = CDSIntegrationEnabled;
                action(GotoACHPayments)
                {
                    Caption = 'ACH Payments';
                    Image = CoupledOpportunitiesList;
                    ToolTip = 'Open the coupled Dataverse Payment PLan.';
                    trigger OnAction()
                    var
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                    begin
                        CRMIntegrationManagement.ShowCRMEntityFromRecordID(Rec.RecordId);
                    end;
                }
                action(SynchronizeNow)
                {
                    Caption = 'Synchronize';
                    ApplicationArea = All;
                    Visible = true;
                    Image = Refresh;
                    Enabled = CDSIsCoupledToRecord;
                    ToolTip = 'Send or get updated data to or from Microsoft Dataverse.';
                    trigger OnAction()
                    var
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                    begin
                        CRMIntegrationManagement.UpdateOneNow(Rec.RecordId);
                    end;
                }

                action(ShowLog)
                {
                    Caption = 'Synchronization Log';
                    ApplicationArea = All;
                    Visible = true;
                    Image = Log;
                    ToolTip = 'View integration synchronization jobs for the Agreements.';

                    trigger OnAction()
                    var
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                    begin
                        CRMIntegrationManagement.ShowLog(Rec.RecordId);
                    end;

                }
                group(Coupling)
                {
                    Caption = 'Coupling';
                    Image = LinkAccount;
                    ToolTip = 'Create, change, or delete a coupling between the Business Central record and a Microsoft Dataverse row.';
                    action(ManageCoupling)
                    {
                        Caption = 'Set Up Coupling';
                        ApplicationArea = All;
                        Visible = true;
                        Image = LinkAccount;
                        ToolTip = 'Create or modify the coupling to a Microsoft Dataverse ACH Payments.';

                        trigger OnAction()
                        var
                            CRMIntegrationManagement: Codeunit "CRM Integration Management";
                        begin
                            CRMIntegrationManagement.DefineCoupling(Rec.RecordId);
                        end;

                    }
                    action(DeleteCoupling)
                    {
                        Caption = 'Delete Coupling';
                        ApplicationArea = All;
                        Visible = true;
                        Image = UnLinkAccount;
                        Enabled = CDSIsCoupledToRecord;
                        ToolTip = 'Delete the coupling to a Microsoft Dataverse ACH Payments.';

                        trigger OnAction()
                        var
                            CRMCouplingManagement: Codeunit "CRM Coupling Management";
                        begin
                            CRMCouplingManagement.RemoveCoupling(Rec.RecordId);
                        end;

                    }
                }
            }
        }
    }
    trigger OnOpenPage()
    begin
        CDSIntegrationEnabled := CRMIntegrationManagement.IsCDSIntegrationEnabled();

    end;

    trigger OnAfterGetRecord()
    var
        myInt: Integer;
    begin

    end;

    trigger OnAfterGetCurrRecord()
    begin
        if CDSIntegrationEnabled then
            CDSIsCoupledToRecord := CRMCouplingManagement.IsRecordCoupledToCRM(Rec.RecordId);

    end;

    var
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
        CRMCouplingManagement: Codeunit "CRM Coupling Management";
        CDSIntegrationEnabled: Boolean;
        CDSIsCoupledToRecord: Boolean;
}