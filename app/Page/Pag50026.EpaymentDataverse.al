//SRBC-421 - 03092025 - Added field - sr_FrequencyofCharge, sr_WeekDays, sr_MonthDay, sr_MonthName, ModifiedOn, ModifiedBy, statecode, statuscode
//SRBC-473 - 30012026 - SY - Added field "Payment For" 
page 50026 "Epayment Dataverse"
{
    ApplicationArea = All;
    Caption = 'Epayment Dataverse';
    PageType = List;
    SourceTable = "CDS sr_autoepayment";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(sr_BCEntryNo; Rec.sr_BCEntryNo)
                {
                    ToolTip = 'Specifies the value of the sr_BCEntryNo field.';
                }
                field(sr_autoepaymentId; Rec.sr_autoepaymentId)
                {
                    ToolTip = 'Specifies the value of the Auto E-Payment field.';
                }

                field(sr_accountid; Rec.sr_accountid)
                {
                    ToolTip = 'Specifies the value of the Account field.';
                }
                field(sr_agreementid; Rec.sr_agreementid)
                {
                    ToolTip = 'Specifies the value of the Agreement field.';
                }
                //SRBC-421 Start
                field(sr_payorlicenseeid; Rec.sr_payorlicenseeid)
                {
                    ToolTip = 'Specifies the value of the Payor/Licensee field.', Comment = '%';
                }
                //SRBC-421 End
                field(sr_paymentstartdate; Rec.sr_paymentstartdate)
                {
                    ToolTip = 'Specifies the value of the Payment Start Date field.';
                }
                field(sr_paymentenddate; Rec.sr_paymentenddate)
                {
                    ToolTip = 'Specifies the value of the Payment End Date field.';
                }
                field(sr_nextpayment; Rec.sr_nextpayment)
                {
                    ToolTip = 'Specifies the value of the Next Payment field.';
                }
                field(sr_description; Rec.sr_description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field(sr_isfrequencyonce; Rec.sr_isfrequencyonce)
                {
                    ToolTip = 'Specifies the value of the sr_isfrequencyonce field.';
                }
                field(sr_ConvenienceFee; Rec.sr_ConvenienceFee)
                {
                    ToolTip = 'Specifies the value of the sr_ConvenienceFee field.';
                }
                field(sr_amount; Rec.sr_amount)
                {
                    ToolTip = 'Specifies the value of the Amount field.';
                }
                field(sr_TotalAmount; Rec.sr_TotalAmount)
                {
                    ToolTip = 'Specifies the value of the Amount field.';
                }
                //SRBC-421 Start
                field(sr_FrequencyofCharge; Rec.sr_FrequencyofCharge)
                {
                    ToolTip = 'Specifies the value of the Frequency of Payment field.', Comment = '%';
                }
                //SRBC-473 Start
                field("sr_PaymentFor"; Rec.sr_PaymentFor)
                {
                    ToolTip = 'Specifies the value of the Payment For field.', Comment = '%';
                }
                //SRBC-473 End
                field(sr_newpayorlicenseeid; Rec.sr_newpayorlicenseeid)
                {
                    ToolTip = 'Specifies the value of the New Payor/Licensee field.';
                }
                field(sr_lastposteddate; Rec.sr_lastposteddate)
                {
                    ToolTip = 'Specifies the value of the Last Posted field.', Comment = '%';
                }
                field(sr_IsRecurring; Rec.sr_IsRecurring)
                {
                    ToolTip = 'Specifies the value of the Is Recurring field.', Comment = '%';
                }
                // field(sr_amount_Base; Rec.sr_amount_Base)
                // {
                //     ToolTip = 'Specifies the value of the Amount (Base) field.';
                // }
                field(sr_WeekDays; Rec.sr_WeekDays)
                {
                    ToolTip = 'Specifies the value of the Week Days field.', Comment = '%';
                }
                field(sr_dueday; Rec.sr_dueday) //SRBC-421 JSG 15092025
                {
                    ToolTip = 'Specifies the value of the Due Day field.', Comment = '%';
                }
                field(sr_MonthDay; Rec.sr_MonthDay)
                {
                    ToolTip = 'Specifies the value of the Month Day field.', Comment = '%';
                }
                field(sr_MonthName; Rec.sr_MonthName)
                {
                    ToolTip = 'Specifies the value of the Month Name field.', Comment = '%';
                }
                //SRBC-421 End
                field(sr_Inactive; Rec.sr_Inactive)
                {
                    ToolTip = 'Specifies the value of the sr_Inactive field.';
                }
                field(sr_IsBC; Rec.sr_IsBC)
                {
                    ToolTip = 'Specifies the value of the sr_isBC field.';
                }
                field(sr_iscrm; Rec.sr_iscrm)
                {
                    ToolTip = 'Specifies the value of the sr_iscrm field.';
                }
                field(CreatedOn; Rec.CreatedOn)
                {
                    ToolTip = 'Specifies the value of the CreatedOn field.';
                }
                //SRBC-421 Start
                field(CreatedBy; Rec.CreatedBy)
                {
                    ToolTip = 'Specifies the value of the Created By field.', Comment = '%';
                }
                field(ModifiedOn; Rec.ModifiedOn)
                {
                    ToolTip = 'Specifies the value of the Modified On field.', Comment = '%';
                }
                field(ModifiedBy; Rec.ModifiedBy)
                {
                    ToolTip = 'Specifies the value of the Modified By field.', Comment = '%';
                }
                field(statecode; Rec.statecode)
                {
                    ToolTip = 'Specifies the value of the Status field.', Comment = '%';
                }
                field(statuscode; Rec.statuscode)
                {
                    ToolTip = 'Specifies the value of the Status Reason field.', Comment = '%';
                }
                //SRBC-421 End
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
                    CDSsr_Autoepayment: Record "CDS sr_autoepayment";
                    CRMIntegrationManagement: Codeunit "CRM Integration Management";
                begin
                    CurrPage.SetSelectionFilter(CDSsr_Autoepayment);
                    CRMIntegrationManagement.CreateNewRecordsFromCRM(CDSsr_Autoepayment);
                end;
            }
        }
    }
    trigger OnInit()
    begin
        Codeunit.Run(Codeunit::"CRM Integration Management");
        Commit(); //MSFT
    end;

    procedure SetCurrentlyCoupledCDSEpaymentSchedule(CDSAutoepayment: Record "CDS sr_autoepayment")
    begin
        CurrentlyCoupledCDSPayment := CDSAutoepayment;
    end;

    var
        CurrentlyCoupledCDSPayment: Record "CDS sr_autoepayment";
}
