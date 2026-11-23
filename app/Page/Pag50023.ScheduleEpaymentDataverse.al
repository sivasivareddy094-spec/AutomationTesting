// page 50023 "Schedule Epayment Dataverse"
// {
//     ApplicationArea = All;
//     Caption = 'Schedule Epayment Dataverse';
//     PageType = List;
//     SourceTable = "CDS sr_schedulerecurringepayment";
//     UsageCategory = Lists;

//     layout
//     {
//         area(content)
//         {
//             repeater(General)
//             {
//                 field(sr_schedulerecurringepaymentId; Rec.sr_schedulerecurringepaymentId)
//                 {
//                     ToolTip = 'Specifies the value of the Schedule Recurring E-Payment field.';
//                 }
//                 field(sr_name; Rec.sr_name)
//                 {
//                     ToolTip = 'Specifies the value of the Name field.';
//                 }
//                 field(sr_agreementid; Rec.sr_agreementid)
//                 {
//                     ToolTip = 'Specifies the value of the Agreement field.';
//                 }
//                 field(sr_accountid; Rec.sr_accountid)
//                 {
//                     ToolTip = 'Specifies the value of the E-Pay Account field.';
//                 }
//                 field(sr_ChargeStartDate; Rec.sr_ChargeStartDate)
//                 {
//                     ToolTip = 'Specifies the value of the Payment Start Date field.';
//                 }
//                 field(sr_ChargeEndDate; Rec.sr_ChargeEndDate)
//                 {
//                     ToolTip = 'Specifies the value of the Payment End Date field.';
//                 }
//                 field(sr_ConvenienceFee; Rec.sr_ConvenienceFee)
//                 {
//                     ToolTip = 'Specifies the value of the Convenience Fee field.';
//                 }
//                 field(sr_DailyDataTriggerDate; Rec.sr_DailyDataTriggerDate)
//                 {
//                     ToolTip = 'Specifies the value of the Daily Data Trigger Date field.';
//                 }
//                 field(sr_FrequencyofCharge; Rec.sr_FrequencyofCharge)
//                 {
//                     ToolTip = 'Specifies the value of the Frequency of Charge field.';
//                 }
//                 field(sr_IsRecurring; Rec.sr_IsRecurring)
//                 {
//                     ToolTip = 'Specifies the value of the Is Recurring field.';
//                 }
//                 field(sr_Licensee; Rec.sr_Licensee)
//                 {
//                     ToolTip = 'Specifies the value of the Payor/Licensee field.';
//                 }
//                 field(sr_MonthDay; Rec.sr_MonthDay)
//                 {
//                     ToolTip = 'Specifies the value of the Month Day field.';
//                 }
//                 field(sr_MonthName; Rec.sr_MonthName)
//                 {
//                     ToolTip = 'Specifies the value of the Month Name field.';
//                 }
//                 field(sr_MonthlyLastDataInsertDate; Rec.sr_MonthlyLastDataInsertDate)
//                 {
//                     ToolTip = 'Specifies the value of the Monthly Last Data Insert Date field.';
//                 }
//                 field(sr_Notes; Rec.sr_Notes)
//                 {
//                     ToolTip = 'Specifies the value of the Notes field.';
//                 }
//                 field(sr_PaymentAmount; Rec.sr_PaymentAmount)
//                 {
//                     ToolTip = 'Specifies the value of the Payment Amount field.';
//                 }
//                 field(sr_QuarterlyLastDataInsertDate; Rec.sr_QuarterlyLastDataInsertDate)
//                 {
//                     ToolTip = 'Specifies the value of the Quarterly Last Data Insert Date field.';
//                 }
//                 field(sr_TotalAmount; Rec.sr_TotalAmount)
//                 {
//                     ToolTip = 'Specifies the value of the Total Amount field.';
//                 }
//                 field(sr_WeeklyLastDataInsertDate; Rec.sr_WeeklyLastDataInsertDate)
//                 {
//                     ToolTip = 'Specifies the value of the Weekly Last Data Insert Date field.';
//                 }
//                 field(sr_YearlyLastDataInsertDate; Rec.sr_YearlyLastDataInsertDate)
//                 {
//                     ToolTip = 'Specifies the value of the Yearly Last Data Insert Date field.';
//                 }
//                 field(sr_isfrequencyonce; Rec.sr_isfrequencyonce)
//                 {
//                     ToolTip = 'Specifies the value of the Isfrequencyonce field.';
//                 }
//                 field(sr_licenseids; Rec.sr_licenseids)
//                 {
//                     ToolTip = 'Specifies the value of the Licensee field.';
//                 }
//                 field(sr_IsCRM; Rec.sr_IsCRM)
//                 {
//                     ToolTip = 'Specifies the value of the IsCRM field.';
//                 }
//                 field(sr_IsBC; Rec.sr_IsBC)
//                 {
//                     ToolTip = 'Specifies the value of the IsBC field.';
//                 }
//             }
//         }
//     }
//     actions
//     {
//         area(Processing)
//         {
//             action(CreateInBusinessCentral)
//             {
//                 ApplicationArea = all;
//                 Caption = 'Create In Business Central';
//                 Promoted = true;
//                 PromotedCategory = Process;
//                 ToolTip = 'Generate the table from the AL Proxy Table';
//                 trigger OnAction()
//                 var
//                     CDSsr_ScheduleEpayment: Record "CDS sr_schedulerecurringepayment";
//                     CRMIntegrationManagement: Codeunit "CRM Integration Management";
//                 begin
//                     CurrPage.SetSelectionFilter(CDSsr_ScheduleEpayment);
//                     CRMIntegrationManagement.CreateNewRecordsFromCRM(CDSsr_ScheduleEpayment);
//                 end;
//             }
//         }
//     }
//     trigger OnInit()
//     begin
//         Codeunit.Run(Codeunit::"CRM Integration Management");
//         Commit(); //MSFT
//     end;

//     procedure SetCurrentlyCoupledCDSEpaymentSchedule(CDSScheduleEpayment: Record "CDS sr_schedulerecurringepayment")
//     begin
//         CurrentlyCoupledCDSPayment := CDSScheduleEpayment;
//     end;

//     var
//         CurrentlyCoupledCDSPayment: Record "CDS sr_schedulerecurringepayment";
// }

