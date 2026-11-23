page 50005 "CDS Prospect CRM List"
{
    ApplicationArea = All;
    Caption = 'CDS Prospect CRM List';
    PageType = List;
    SourceTable = "CDS Lead";
    UsageCategory = Lists;
    Editable = false;
    RefreshOnActivate = true;
    DelayedInsert = false;
    MultipleNewLines = false;
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(LeadId; Rec.LeadId)
                {
                    ToolTip = 'Specifies the value of the Lead field.';
                }
                field(FullName; Rec.FullName)
                {
                    ToolTip = 'Specifies the value of the Name field.';
                }
                field(Address1_AddressId; Rec.Address1_AddressId)
                {
                    ToolTip = 'Specifies the value of the Address 1: ID field.';
                }
                field(Address1_AddressTypeCode; Rec.Address1_AddressTypeCode)
                {
                    ToolTip = 'Specifies the value of the Address 1: Address Type field.';
                }
                field(Address1_City; Rec.Address1_City)
                {
                    ToolTip = 'Specifies the value of the City field.';
                }
                field(Address1_Composite; Rec.Address1_Composite)
                {
                    ToolTip = 'Specifies the value of the Address 1 field.';
                }
                field(Address1_Country; Rec.Address1_Country)
                {
                    ToolTip = 'Specifies the value of the Country/Region field.';
                }
                field(Address1_County; Rec.Address1_County)
                {
                    ToolTip = 'Specifies the value of the Address 1: County field.';
                }
                field(Address1_Fax; Rec.Address1_Fax)
                {
                    ToolTip = 'Specifies the value of the Address 1: Fax field.';
                }
                field(Address1_Latitude; Rec.Address1_Latitude)
                {
                    ToolTip = 'Specifies the value of the Address 1: Latitude field.';
                }
                field(Address1_Line1; Rec.Address1_Line1)
                {
                    ToolTip = 'Specifies the value of the Street 1 field.';
                }
                field(Address1_Line2; Rec.Address1_Line2)
                {
                    ToolTip = 'Specifies the value of the Street 2 field.';
                }
                field(Address1_Line3; Rec.Address1_Line3)
                {
                    ToolTip = 'Specifies the value of the Street 3 field.';
                }
                field(Address1_Longitude; Rec.Address1_Longitude)
                {
                    ToolTip = 'Specifies the value of the Address 1: Longitude field.';
                }
                field(Address1_Name; Rec.Address1_Name)
                {
                    ToolTip = 'Specifies the value of the Address 1: Name field.';
                }
                field(Address1_PostOfficeBox; Rec.Address1_PostOfficeBox)
                {
                    ToolTip = 'Specifies the value of the Address 1: Post Office Box field.';
                }
                field(Address1_PostalCode; Rec.Address1_PostalCode)
                {
                    ToolTip = 'Specifies the value of the Zip field.';
                }
                field(Address1_ShippingMethodCode; Rec.Address1_ShippingMethodCode)
                {
                    ToolTip = 'Specifies the value of the Address 1: Shipping Method field.';
                }
                field(Address1_StateOrProvince; Rec.Address1_StateOrProvince)
                {
                    ToolTip = 'Specifies the value of the State/Province field.';
                }
                field(Address1_Telephone1; Rec.Address1_Telephone1)
                {
                    ToolTip = 'Specifies the value of the Address 1: Telephone 1 field.';
                }
                field(Address1_Telephone2; Rec.Address1_Telephone2)
                {
                    ToolTip = 'Specifies the value of the Address 1: Telephone 2 field.';
                }
                field(Address1_Telephone3; Rec.Address1_Telephone3)
                {
                    ToolTip = 'Specifies the value of the Address 1: Telephone 3 field.';
                }
                field(Address1_UPSZone; Rec.Address1_UPSZone)
                {
                    ToolTip = 'Specifies the value of the Address 1: UPS Zone field.';
                }
                field(Address1_UTCOffset; Rec.Address1_UTCOffset)
                {
                    ToolTip = 'Specifies the value of the Address 1: UTC Offset field.';
                }
                field(Address2_AddressId; Rec.Address2_AddressId)
                {
                    ToolTip = 'Specifies the value of the Address 2: ID field.';
                }
                field(Address2_AddressTypeCode; Rec.Address2_AddressTypeCode)
                {
                    ToolTip = 'Specifies the value of the Address 2: Address Type field.';
                }
                field(Address2_City; Rec.Address2_City)
                {
                    ToolTip = 'Specifies the value of the City field.';
                }
                field(Address2_Composite; Rec.Address2_Composite)
                {
                    ToolTip = 'Specifies the value of the Address 2 field.';
                }
                field(Address2_Country; Rec.Address2_Country)
                {
                    ToolTip = 'Specifies the value of the Address 2: Country/Region field.';
                }
                field(Address2_County; Rec.Address2_County)
                {
                    ToolTip = 'Specifies the value of the Address 2: County field.';
                }
                field(Address2_Fax; Rec.Address2_Fax)
                {
                    ToolTip = 'Specifies the value of the Address 2: Fax field.';
                }
                field(Address2_Latitude; Rec.Address2_Latitude)
                {
                    ToolTip = 'Specifies the value of the Address 2: Latitude field.';
                }
                field(Address2_Line1; Rec.Address2_Line1)
                {
                    ToolTip = 'Specifies the value of the Address 2: Street 1 field.';
                }
                field(Address2_Line2; Rec.Address2_Line2)
                {
                    ToolTip = 'Specifies the value of the Address 2: Street 2 field.';
                }
                field(Address2_Line3; Rec.Address2_Line3)
                {
                    ToolTip = 'Specifies the value of the Address 2: Street 3 field.';
                }
                field(Address2_Longitude; Rec.Address2_Longitude)
                {
                    ToolTip = 'Specifies the value of the Address 2: Longitude field.';
                }
                field(Address2_Name; Rec.Address2_Name)
                {
                    ToolTip = 'Specifies the value of the Address 2: Name field.';
                }
                field(Address2_PostOfficeBox; Rec.Address2_PostOfficeBox)
                {
                    ToolTip = 'Specifies the value of the Address 2: Post Office Box field.';
                }
                field(Address2_PostalCode; Rec.Address2_PostalCode)
                {
                    ToolTip = 'Specifies the value of the Address 2: ZIP/Postal Code field.';
                }
                field(Address2_ShippingMethodCode; Rec.Address2_ShippingMethodCode)
                {
                    ToolTip = 'Specifies the value of the Address 2: Shipping Method field.';
                }
                field(Address2_StateOrProvince; Rec.Address2_StateOrProvince)
                {
                    ToolTip = 'Specifies the value of the Address 2: State/Province field.';
                }
                field(Address2_Telephone1; Rec.Address2_Telephone1)
                {
                    ToolTip = 'Specifies the value of the Address 2: Telephone 1 field.';
                }
                field(Address2_Telephone2; Rec.Address2_Telephone2)
                {
                    ToolTip = 'Specifies the value of the Address 2: Telephone 2 field.';
                }
                field(Address2_Telephone3; Rec.Address2_Telephone3)
                {
                    ToolTip = 'Specifies the value of the Address 2: Telephone 3 field.';
                }
                field(Address2_UPSZone; Rec.Address2_UPSZone)
                {
                    ToolTip = 'Specifies the value of the Address 2: UPS Zone field.';
                }
                field(Address2_UTCOffset; Rec.Address2_UTCOffset)
                {
                    ToolTip = 'Specifies the value of the Address 2: UTC Offset field.';
                }
                field(BudgetAmount; Rec.BudgetAmount)
                {
                    ToolTip = 'Specifies the value of the Budget Amount field.';
                }
                field(BudgetAmount_Base; Rec.BudgetAmount_Base)
                {
                    ToolTip = 'Specifies the value of the Budget Amount (Base) field.';
                }
                field(BudgetStatus; Rec.BudgetStatus)
                {
                    ToolTip = 'Specifies the value of the Budget field.';
                }
                field(BusinessCard; Rec.BusinessCard)
                {
                    ToolTip = 'Specifies the value of the Business Card field.';
                }
                field(BusinessCardAttributes; Rec.BusinessCardAttributes)
                {
                    ToolTip = 'Specifies the value of the BusinessCardAttributes field.';
                }
                field(CompanyName; Rec.CompanyName)
                {
                    ToolTip = 'Specifies the value of the Company Name field.';
                }
                field(ConfirmInterest; Rec.ConfirmInterest)
                {
                    ToolTip = 'Specifies the value of the Confirm Interest field.';
                }
                field(CreatedOn; Rec.CreatedOn)
                {
                    ToolTip = 'Specifies the value of the Created On field.';
                }
                field(DecisionMaker; Rec.DecisionMaker)
                {
                    ToolTip = 'Specifies the value of the Decision Maker? field.';
                }
                field(Description; Rec.Description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field(DoNotBulkEMail; Rec.DoNotBulkEMail)
                {
                    ToolTip = 'Specifies the value of the Do not allow Bulk Emails field.';
                }
                field(DoNotEMail; Rec.DoNotEMail)
                {
                    ToolTip = 'Specifies the value of the Do not allow Emails field.';
                }
                field(DoNotFax; Rec.DoNotFax)
                {
                    ToolTip = 'Specifies the value of the Do not allow Faxes field.';
                }
                field(DoNotPhone; Rec.DoNotPhone)
                {
                    ToolTip = 'Specifies the value of the Do not allow Phone Calls field.';
                }
                field(DoNotPostalMail; Rec.DoNotPostalMail)
                {
                    ToolTip = 'Specifies the value of the Do not allow Mails field.';
                }
                field(DoNotSendMM; Rec.DoNotSendMM)
                {
                    ToolTip = 'Specifies the value of the Marketing Material field.';
                }
                field(EMailAddress1; Rec.EMailAddress1)
                {
                    ToolTip = 'Specifies the value of the Email Address field.';
                }
                field(EMailAddress2; Rec.EMailAddress2)
                {
                    ToolTip = 'Specifies the value of the Alternate Email field.';
                }
                field(EMailAddress3; Rec.EMailAddress3)
                {
                    ToolTip = 'Specifies the value of the Email Address 3 field.';
                }
                field(EntityImageId; Rec.EntityImageId)
                {
                    ToolTip = 'Specifies the value of the EntityImageId field.';
                }
                field(EstimatedAmount; Rec.EstimatedAmount)
                {
                    ToolTip = 'Specifies the value of the Est. Value field.';
                }
                field(EstimatedAmount_Base; Rec.EstimatedAmount_Base)
                {
                    ToolTip = 'Specifies the value of the Est. Value (Base) field.';
                }
                field(EstimatedCloseDate; Rec.EstimatedCloseDate)
                {
                    ToolTip = 'Specifies the value of the Est. Close Date field.';
                }
                field(EstimatedValue; Rec.EstimatedValue)
                {
                    ToolTip = 'Specifies the value of the Est. Value (deprecated) field.';
                }
                field(EvaluateFit; Rec.EvaluateFit)
                {
                    ToolTip = 'Specifies the value of the Evaluate Fit field.';
                }
                field(ExchangeRate; Rec.ExchangeRate)
                {
                    ToolTip = 'Specifies the value of the Exchange Rate field.';
                }
                field(Fax; Rec.Fax)
                {
                    ToolTip = 'Specifies the value of the Fax field.';
                }
                field(FirstName; Rec.FirstName)
                {
                    ToolTip = 'Specifies the value of the First Name field.';
                }
                field(FollowEmail; Rec.FollowEmail)
                {
                    ToolTip = 'Specifies the value of the Follow Email Activity field.';
                }
                field(ImportSequenceNumber; Rec.ImportSequenceNumber)
                {
                    ToolTip = 'Specifies the value of the Import Sequence Number field.';
                }
                field(IndustryCode; Rec.IndustryCode)
                {
                    ToolTip = 'Specifies the value of the Industry field.';
                }
                field(InitialCommunication; Rec.InitialCommunication)
                {
                    ToolTip = 'Specifies the value of the Initial Communication field.';
                }
                field(JobTitle; Rec.JobTitle)
                {
                    ToolTip = 'Specifies the value of the Job Title field.';
                }
                field(LastName; Rec.LastName)
                {
                    ToolTip = 'Specifies the value of the Last Name field.';
                }
                field(LastOnHoldTime; Rec.LastOnHoldTime)
                {
                    ToolTip = 'Specifies the value of the Last On Hold Time field.';
                }
                field(LastUsedInCampaign; Rec.LastUsedInCampaign)
                {
                    ToolTip = 'Specifies the value of the Last Campaign Date field.';
                }

                field(LeadQualityCode; Rec.LeadQualityCode)
                {
                    ToolTip = 'Specifies the value of the Rating field.';
                }
                field(LeadSourceCode; Rec.LeadSourceCode)
                {
                    ToolTip = 'Specifies the value of the Lead Source field.';
                }
                field(MasterId; Rec.MasterId)
                {
                    ToolTip = 'Specifies the value of the Master ID field.';
                }
                field(Merged; Rec.Merged)
                {
                    ToolTip = 'Specifies the value of the Merged field.';
                }
                field(MiddleName; Rec.MiddleName)
                {
                    ToolTip = 'Specifies the value of the Middle Name field.';
                }
                field(MobilePhone; Rec.MobilePhone)
                {
                    ToolTip = 'Specifies the value of the Mobile Number field.';
                }
                field(ModifiedOn; Rec.ModifiedOn)
                {
                    ToolTip = 'Specifies the value of the Modified On field.';
                }
                field(Need; Rec.Need)
                {
                    ToolTip = 'Specifies the value of the Need field.';
                }
                field(NumberOfEmployees; Rec.NumberOfEmployees)
                {
                    ToolTip = 'Specifies the value of the No. of Employees field.';
                }
                field(OnHoldTime; Rec.OnHoldTime)
                {
                    ToolTip = 'Specifies the value of the On Hold Time (Minutes) field.';
                }
                field(OverriddenCreatedOn; Rec.OverriddenCreatedOn)
                {
                    ToolTip = 'Specifies the value of the Record Created On field.';
                }
                field(Pager; Rec.Pager)
                {
                    ToolTip = 'Specifies the value of the Pager field.';
                }
                field(ParticipatesInWorkflow; Rec.ParticipatesInWorkflow)
                {
                    ToolTip = 'Specifies the value of the Participates in Workflow field.';
                }
                field(PreferredContactMethodCode; Rec.PreferredContactMethodCode)
                {
                    ToolTip = 'Specifies the value of the Preferred Method of Contact field.';
                }
                field(PriorityCode; Rec.PriorityCode)
                {
                    ToolTip = 'Specifies the value of the Priority field.';
                }
                field(ProcessId; Rec.ProcessId)
                {
                    ToolTip = 'Specifies the value of the Process Id field.';
                }
                field(PurchaseProcess; Rec.PurchaseProcess)
                {
                    ToolTip = 'Specifies the value of the Purchase Process field.';
                }
                field(PurchaseTimeFrame; Rec.PurchaseTimeFrame)
                {
                    ToolTip = 'Specifies the value of the Purchase Timeframe field.';
                }
                field(QualificationComments; Rec.QualificationComments)
                {
                    ToolTip = 'Specifies the value of the Qualification Comments field.';
                }
                field(Revenue; Rec.Revenue)
                {
                    ToolTip = 'Specifies the value of the Annual Revenue field.';
                }
                field(Revenue_Base; Rec.Revenue_Base)
                {
                    ToolTip = 'Specifies the value of the Annual Revenue (Base) field.';
                }
                field(SIC; Rec.SIC)
                {
                    ToolTip = 'Specifies the value of the SIC Code field.';
                }
                field(SalesStage; Rec.SalesStage)
                {
                    ToolTip = 'Specifies the value of the Sales Stage field.';
                }
                field(SalesStageCode; Rec.SalesStageCode)
                {
                    ToolTip = 'Specifies the value of the Sales Stage Code field.';
                }
                field(Salutation; Rec.Salutation)
                {
                    ToolTip = 'Specifies the value of the Salutation field.';
                }
                field(ScheduleFollowUp_Prospect; Rec.ScheduleFollowUp_Prospect)
                {
                    ToolTip = 'Specifies the value of the Schedule Follow Up (Prospect) field.';
                }
                field(ScheduleFollowUp_Qualify; Rec.ScheduleFollowUp_Qualify)
                {
                    ToolTip = 'Specifies the value of the Schedule Follow Up (Qualify) field.';
                }
                field(StageId; Rec.StageId)
                {
                    ToolTip = 'Specifies the value of the (Deprecated) Stage Id field.';
                }
                field(StateCode; Rec.StateCode)
                {
                    ToolTip = 'Specifies the value of the Status field.';
                }
                field(StatusCode; Rec.StatusCode)
                {
                    ToolTip = 'Specifies the value of the Status Reason field.';
                }
                field(Subject; Rec.Subject)
                {
                    ToolTip = 'Specifies the value of the Topic field.';
                }
                //field(SystemCreatedAt; Rec.SystemCreatedAt)
                //{
                //    ToolTip = 'Specifies the value of the SystemCreatedAt field.';
                //}
                //field(SystemCreatedBy; Rec.SystemCreatedBy)
                //{
                //    ToolTip = 'Specifies the value of the SystemCreatedBy field.';
                //}
                field(SystemId; Rec.SystemId)
                {
                    ToolTip = 'Specifies the value of the SystemId field.';
                }
                //field(SystemModifiedAt; Rec.SystemModifiedAt)
                //{
                //    ToolTip = 'Specifies the value of the SystemModifiedAt field.';
                //}
                //field(SystemModifiedBy; Rec.SystemModifiedBy)
                //{
                //    ToolTip = 'Specifies the value of the SystemModifiedBy field.';
                //}
                field(TeamsFollowed; Rec.TeamsFollowed)
                {
                    ToolTip = 'Specifies the value of the TeamsFollowed field.';
                }
                field(Telephone1; Rec.Telephone1)
                {
                    ToolTip = 'Specifies the value of the Business Phone field.';
                }
                field(Telephone2; Rec.Telephone2)
                {
                    ToolTip = 'Specifies the value of the Home Phone field.';
                }
                field(Telephone3; Rec.Telephone3)
                {
                    ToolTip = 'Specifies the value of the Alternate Phone Number field.';
                }
                field(TimeSpentByMeOnEmailAndMeetings; Rec.TimeSpentByMeOnEmailAndMeetings)
                {
                    ToolTip = 'Specifies the value of the Time Spent by me field.';
                }
                field(TimeZoneRuleVersionNumber; Rec.TimeZoneRuleVersionNumber)
                {
                    ToolTip = 'Specifies the value of the Time Zone Rule Version Number field.';
                }
                field(TraversedPath; Rec.TraversedPath)
                {
                    ToolTip = 'Specifies the value of the (Deprecated) Traversed Path field.';
                }
                field(UTCConversionTimeZoneCode; Rec.UTCConversionTimeZoneCode)
                {
                    ToolTip = 'Specifies the value of the UTC Conversion Time Zone Code field.';
                }
                field(VersionNumber; Rec.VersionNumber)
                {
                    ToolTip = 'Specifies the value of the Version Number field.';
                }
                field(WebSiteUrl; Rec.WebSiteUrl)
                {
                    ToolTip = 'Specifies the value of the Website field.';
                }
                field(YomiCompanyName; Rec.YomiCompanyName)
                {
                    ToolTip = 'Specifies the value of the Yomi Company Name field.';
                }
                field(YomiFirstName; Rec.YomiFirstName)
                {
                    ToolTip = 'Specifies the value of the Yomi First Name field.';
                }
                field(YomiFullName; Rec.YomiFullName)
                {
                    ToolTip = 'Specifies the value of the Yomi Full Name field.';
                }
                field(YomiLastName; Rec.YomiLastName)
                {
                    ToolTip = 'Specifies the value of the Yomi Last Name field.';
                }
                field(YomiMiddleName; Rec.YomiMiddleName)
                {
                    ToolTip = 'Specifies the value of the Yomi Middle Name field.';
                }
                field(msdyn_LeadGrade; Rec.msdyn_LeadGrade)
                {
                    ToolTip = 'Specifies the value of the (Deprecated) Lead Grade field.';
                }
                field(msdyn_LeadScore; Rec.msdyn_LeadScore)
                {
                    ToolTip = 'Specifies the value of the (Deprecated) Lead Score field.';
                }
                field(msdyn_LeadScoreTrend; Rec.msdyn_LeadScoreTrend)
                {
                    ToolTip = 'Specifies the value of the (Deprecated) Lead Score Trend field.';
                }
                field(msdyn_ScoreHistory; Rec.msdyn_ScoreHistory)
                {
                    ToolTip = 'Specifies the value of the (Deprecated) Score History field.';
                }
                field(msdyn_ScoreReasons; Rec.msdyn_ScoreReasons)
                {
                    ToolTip = 'Specifies the value of the (Deprecated) Score Reasons field.';
                }
                field(msdyn_gdproptout; Rec.msdyn_gdproptout)
                {
                    ToolTip = 'Specifies the value of the GDPR Optout field.';
                }
                field(msdyn_salesassignmentresult; Rec.msdyn_salesassignmentresult)
                {
                    ToolTip = 'Specifies the value of the Assignment Rule Result field.';
                }
                field(sr_AdditionalNotes; Rec.sr_AdditionalNotes)
                {
                    ToolTip = 'Specifies the value of the Additional Notes field.';
                }
                field(sr_AdditionalSecurityDepositAmountrequired; Rec.sr_AdditionalSecurityDepositAmountrequired)
                {
                    ToolTip = 'Specifies the value of the Additional Security Deposit Amount required  field.';
                }
                field(sr_AnticipatedMoveInDate; Rec.sr_AnticipatedMoveInDate)
                {
                    ToolTip = 'Specifies the value of the Anticipated Move-In Date  field.';
                }
                field(sr_ApplicationApprovedDate; Rec.sr_ApplicationApprovedDate)
                {
                    ToolTip = 'Specifies the value of the Application Approved Date field.';
                }
                field(sr_ApplicationLinkSentOn; Rec.sr_ApplicationLinkSentOn)
                {
                    ToolTip = 'Specifies the value of the Application Link Sent On field.';
                }
                field(sr_ApplicationReceivedDate; Rec.sr_ApplicationReceivedDate)
                {
                    ToolTip = 'Specifies the value of the Application Received Date field.';
                }
                field(sr_ApprovalReceived; Rec.sr_ApprovalReceived)
                {
                    ToolTip = 'Specifies the value of the Approval Received? field.';
                }
                field(sr_ApproximateofTotalClients; Rec.sr_ApproximateofTotalClients)
                {
                    ToolTip = 'Specifies the value of the Approximate # of Total Clients field.';
                }
                field(sr_AverageServiceIncomeperweekHighest; Rec.sr_AverageServiceIncomeperweekHighest)
                {
                    ToolTip = 'Specifies the value of the Average Service Income per week (Highest) field.';
                }
                field(sr_AverageServiceIncomeperweekLowest; Rec.sr_AverageServiceIncomeperweekLowest)
                {
                    ToolTip = 'Specifies the value of the Average Service Income per week (Lowest) field.';
                }
                field(sr_AverageWeeklyRetailIncome; Rec.sr_AverageWeeklyRetailIncome)
                {
                    ToolTip = 'Specifies the value of the Average Weekly Retail Income field.';
                }
                field(sr_BusinessName; Rec.sr_BusinessName)
                {
                    ToolTip = 'Specifies the value of the Business Name field.';
                }
                field(sr_CWEEndDate; Rec.sr_CWEEndDate)
                {
                    ToolTip = 'Specifies the value of the CWE End Date field.';
                }
                field(sr_CWEStartDate; Rec.sr_CWEStartDate)
                {
                    ToolTip = 'Specifies the value of the CWE Start Date field.';
                }
                field(sr_Commission; Rec.sr_Commission)
                {
                    ToolTip = 'Specifies the value of the Commission % field.';
                }
                field(sr_CommissionSalonCurrent; Rec.sr_CommissionSalonCurrent)
                {
                    ToolTip = 'Specifies the value of the Commission Salon – Current % field.';
                }
                field(sr_CurrentRentRate; Rec.sr_CurrentRentRate)
                {
                    ToolTip = 'Specifies the value of the Current Rent Rate field.';
                }
                field(sr_DateIssued; Rec.sr_DateIssued)
                {
                    ToolTip = 'Specifies the value of the Date Issued field.';
                }
                field(sr_DateofBirth; Rec.sr_DateofBirth)
                {
                    ToolTip = 'Specifies the value of the Date of Birth field.';
                }
                field(sr_DateofFirstCorrespondencewithProspectLead; Rec.sr_DateofFirstCorrespondencewithProspectLead)
                {
                    ToolTip = 'Specifies the value of the Date of First Correspondence with Prospect Lead field.';
                }
                field(sr_DateofFirstinquiryfromProspect; Rec.sr_DateofFirstinquiryfromProspect)
                {
                    ToolTip = 'Specifies the value of the Date of First inquiry from Prospect field.';
                }
                field(sr_DateofGraduation; Rec.sr_DateofGraduation)
                {
                    ToolTip = 'Specifies the value of the Date of Graduation field.';
                }
                field(sr_DetailedDescriptionofStudioModifications; Rec.sr_DetailedDescriptionofStudioModifications)
                {
                    ToolTip = 'Specifies the value of the Detailed Description of Studio Modifications field.';
                }
                field(sr_DidProspectConvert; Rec.sr_DidProspectConvert)
                {
                    ToolTip = 'Specifies the value of the Did Prospect Convert? field.';
                }
                field(sr_DidProspectwithdrawdeposit; Rec.sr_DidProspectwithdrawdeposit)
                {
                    ToolTip = 'Specifies the value of the Did Prospect withdraw deposit field.';
                }
                field(sr_DoyouCurrentlyRetailProduct; Rec.sr_DoyouCurrentlyRetailProduct)
                {
                    ToolTip = 'Specifies the value of the Do you Currently Retail Product? field.';
                }
                field(sr_Doyouacceptnewclients; Rec.sr_Doyouacceptnewclients)
                {
                    ToolTip = 'Specifies the value of the Do you accept new clients? field.';
                }
                field(sr_FollowUpNotes; Rec.sr_FollowUpNotes)
                {
                    ToolTip = 'Specifies the value of the Follow Up Notes field.';
                }
                field(sr_FollowUpSequence; Rec.sr_FollowUpSequence)
                {
                    ToolTip = 'Specifies the value of the Follow Up Sequence field.';
                }
                field(sr_Frequency; Rec.sr_Frequency)
                {
                    ToolTip = 'Specifies the value of the Frequency field.';
                }
                field(sr_FrequencySalaryHourlyCompensation; Rec.sr_FrequencySalaryHourlyCompensation)
                {
                    ToolTip = 'Specifies the value of the Frequency(Salary/Hourly Compensation) field.';
                }
                field(sr_GraduatingSchoolName; Rec.sr_GraduatingSchoolName)
                {
                    ToolTip = 'Specifies the value of the Graduating School Name field.';
                }
                field(sr_HoldDepositAgreementEnvelopId; Rec.sr_HoldDepositAgreementEnvelopId)
                {
                    ToolTip = 'Specifies the value of the Hold Deposit Agreement Envelop Id field.';
                }
                field(sr_HoldDepositAgreementLinkSentOn; Rec.sr_HoldDepositAgreementLinkSentOn)
                {
                    ToolTip = 'Specifies the value of the Hold Deposit Agreement Link Sent On field.';
                }
                field(sr_HoldDepositAgreementSigned; Rec.sr_HoldDepositAgreementSigned)
                {
                    ToolTip = 'Specifies the value of the Hold Deposit Agreement Signed?  field.';
                }
                field(sr_HoldDepositAgreementSignedOn; Rec.sr_HoldDepositAgreementSignedOn)
                {
                    ToolTip = 'Specifies the value of the Hold Deposit Agreement Signed On field.';
                }
                field(sr_HoldDepositAmount; Rec.sr_HoldDepositAmount)
                {
                    ToolTip = 'Specifies the value of the Hold Deposit Amount field.';
                }
                field(sr_HoldDepositReceived; Rec.sr_HoldDepositReceived)
                {
                    ToolTip = 'Specifies the value of the Hold Deposit Received field.';
                }
                field(sr_HoldDepositReceivedOn; Rec.sr_HoldDepositReceivedOn)
                {
                    ToolTip = 'Specifies the value of the Hold Deposit Received On field.';
                }
                field(sr_IfOtherdescribe; Rec.sr_IfOtherdescribe)
                {
                    ToolTip = 'Specifies the value of the If Other, describe field.';
                }
                field(sr_Ifyeshowoften; Rec.sr_Ifyeshowoften)
                {
                    ToolTip = 'Specifies the value of the If yes, how often? field.';
                }
                field(sr_Incentivesoffered; Rec.sr_Incentivesoffered)
                {
                    ToolTip = 'Specifies the value of the Incentives offered field.';
                }
                field(sr_InstagramHandle; Rec.sr_InstagramHandle)
                {
                    ToolTip = 'Specifies the value of the Instagram Handle field.';
                }
                field(sr_IsApplicationReceived; Rec.sr_IsApplicationReceived)
                {
                    ToolTip = 'Specifies the value of the Is Application Received? field.';
                }
                field(sr_IsApplicationlinkSent; Rec.sr_IsApplicationlinkSent)
                {
                    ToolTip = 'Specifies the value of the Is Application link Sent? field.';
                }
                field(sr_IsApprovalReceived; Rec.sr_IsApprovalReceived)
                {
                    ToolTip = 'Specifies the value of the Is Approval Received? field.';
                }
                field(sr_IsHoldDepositAgreementLinkSent; Rec.sr_IsHoldDepositAgreementLinkSent)
                {
                    ToolTip = 'Specifies the value of the Is Hold Deposit Agreement Link Sent? field.';
                }
                field(sr_IsHoldDepositAgreementSigned; Rec.sr_IsHoldDepositAgreementSigned)
                {
                    ToolTip = 'Specifies the value of the Is Hold Deposit Agreement Signed? field.';
                }
                field(sr_LicenseCertificateNumber; Rec.sr_LicenseCertificateNumber)
                {
                    ToolTip = 'Specifies the value of the License/Certificate Number field.';
                }
                field(sr_Location; Rec.sr_Location)
                {
                    ToolTip = 'Specifies the value of the Location field.';
                }
                field(sr_MaximumServiceChargePerClient; Rec.sr_MaximumServiceChargePerClient)
                {
                    ToolTip = 'Specifies the value of the  Maximum Service Charge Per Client field.';
                }
                field(sr_MaximumnumberofClientsservicedperweek; Rec.sr_MaximumnumberofClientsservicedperweek)
                {
                    ToolTip = 'Specifies the value of the Maximum number of Clients serviced per week field.';
                }
                field(sr_MinimumServiceChargePerClient; Rec.sr_MinimumServiceChargePerClient)
                {
                    ToolTip = 'Specifies the value of the  Minimum Service Charge Per Client field.';
                }
                field(sr_MinimumnumberofClientsservicedperweek; Rec.sr_MinimumnumberofClientsservicedperweek)
                {
                    ToolTip = 'Specifies the value of the Minimum number of Clients serviced per week field.';
                }
                field(sr_NameofRentalSalonSuiteOther; Rec.sr_NameofRentalSalonSuiteOther)
                {
                    ToolTip = 'Specifies the value of the Name of Rental (Salon/Suite/Other) field.';
                }
                field(sr_NameofSalonWorkplace; Rec.sr_NameofSalonWorkplace)
                {
                    ToolTip = 'Specifies the value of the Name of Salon/Workplace field.';
                }
                field(sr_NameofSalonWorkplaceSalaryHourly; Rec.sr_NameofSalonWorkplaceSalaryHourly)
                {
                    ToolTip = 'Specifies the value of the Name of Salon/Workplace field.';
                }
                field(sr_NextFollowUpDate; Rec.sr_NextFollowUpDate)
                {
                    ToolTip = 'Specifies the value of the Follow-Up Date field.';
                }
                field(sr_NoofProfessionalsthatwilloccupythestudio; Rec.sr_NoofProfessionalsthatwilloccupythestudio)
                {
                    ToolTip = 'Specifies the value of the No. of Professionals that will occupy the studio field.';
                }
                field(sr_OtherServices; Rec.sr_OtherServices)
                {
                    ToolTip = 'Specifies the value of the Other(Services) field.';
                }
                field(sr_OtherSources; Rec.sr_OtherSources)
                {
                    ToolTip = 'Specifies the value of the Other(Sources) field.';
                }
                field(sr_PleaseSpecifyProductBrandprofessional; Rec.sr_PleaseSpecifyProductBrandprofessional)
                {
                    ToolTip = 'Specifies the value of the Please Specify Product Brands (Professional) field.';
                }
                field(sr_ProductBrandRetail; Rec.sr_ProductBrandRetail)
                {
                    ToolTip = 'Specifies the value of the Product Brand (Retail) field.';
                }
                field(sr_ProductBrandsProfessional; Rec.sr_ProductBrandsProfessional)
                {
                    ToolTip = 'Specifies the value of the Product Brands (Professional) field.';
                }
                field(sr_Profession_prospect; Rec.sr_Profession_prospect)
                {
                    ToolTip = 'Specifies the value of the Profession field.';
                }
                field(sr_ProspectStatus; Rec.sr_ProspectStatus)
                {
                    ToolTip = 'Specifies the value of the Prospect Status field.';
                }
                field(sr_ProspectwantstobeonExternalWaitList; Rec.sr_ProspectwantstobeonExternalWaitList)
                {
                    ToolTip = 'Specifies the value of the Prospect wants to be on External Wait List field.';
                }
                field(sr_QuantityBarberStationRecliningChair; Rec.sr_QuantityBarberStationRecliningChair)
                {
                    ToolTip = 'Specifies the value of the Quantity (Barber Station Reclining Chair) field.';
                }
                field(sr_QuantityEstheticReclinerBed; Rec.sr_QuantityEstheticReclinerBed)
                {
                    ToolTip = 'Specifies the value of the Quantity (Esthetic Recliner Bed) field.';
                }
                field(sr_QuantityEstheticRecliningChair; Rec.sr_QuantityEstheticRecliningChair)
                {
                    ToolTip = 'Specifies the value of the Quantity (Esthetic Reclining Chair) field.';
                }
                field(sr_QuantityHairstylistStation; Rec.sr_QuantityHairstylistStation)
                {
                    ToolTip = 'Specifies the value of the Quantity(Hairstylist Station) field.';
                }
                field(sr_QuantityManicureTableStation; Rec.sr_QuantityManicureTableStation)
                {
                    ToolTip = 'Specifies the value of the Quantity (Manicure Table/Station) field.';
                }
                field(sr_QuantityMassageBedTable; Rec.sr_QuantityMassageBedTable)
                {
                    ToolTip = 'Specifies the value of the Quantity (Massage Bed/Table) field.';
                }
                field(sr_QuantityOther; Rec.sr_QuantityOther)
                {
                    ToolTip = 'Specifies the value of the Quantity (Other) field.';
                }
                field(sr_QuantityPedicureChairFootBowl; Rec.sr_QuantityPedicureChairFootBowl)
                {
                    ToolTip = 'Specifies the value of the Quantity (Pedicure Chair + Foot Bowl) field.';
                }
                field(sr_QuantityofStationsDesired; Rec.sr_QuantityofStationsDesired)
                {
                    ToolTip = 'Specifies the value of the Quantity of Stations Desired field.';
                }
                field(sr_ReasonforChange; Rec.sr_ReasonforChange)
                {
                    ToolTip = 'Specifies the value of the Reason for Change field.';
                }
                field(sr_Reasonfornotconverting; Rec.sr_Reasonfornotconverting)
                {
                    ToolTip = 'Specifies the value of the Reason for not converting field.';
                }
                field(sr_ReferralCredit; Rec.sr_ReferralCredit)
                {
                    ToolTip = 'Specifies the value of the Referral Credit field.';
                }
                field(sr_ReferralCreditAmount; Rec.sr_ReferralCreditAmount)
                {
                    ToolTip = 'Specifies the value of the Referral Credit Amount field.';
                }
                field(sr_Referrer; Rec.sr_Referrer)
                {
                    ToolTip = 'Specifies the value of the Referrer field.';
                }
                field(sr_ReferrerLocation; Rec.sr_ReferrerLocation)
                {
                    ToolTip = 'Specifies the value of the Referrer Location field.';
                }
                field(sr_ReferrerStudio; Rec.sr_ReferrerStudio)
                {
                    ToolTip = 'Specifies the value of the Referrer Studio field.';
                }
                field(sr_RetailproductOptions; Rec.sr_RetailproductOptions)
                {
                    ToolTip = 'Specifies the value of the Retail product Options field.';
                }
                field(sr_Role; Rec.sr_Role)
                {
                    ToolTip = 'Specifies the value of the Role field.';
                }
                field(sr_SalaryHourlyCompensation; Rec.sr_SalaryHourlyCompensation)
                {
                    ToolTip = 'Specifies the value of the Salary/Hourly Compensation field.';
                }
                field(sr_SalonLocation; Rec.sr_SalonLocation)
                {
                    ToolTip = 'Specifies the value of the Salon Location field.';
                }
                field(sr_SchoolCIty; Rec.sr_SchoolCIty)
                {
                    ToolTip = 'Specifies the value of the School CIty field.';
                }
                field(sr_ServicesOffered; Rec.sr_ServicesOffered)
                {
                    ToolTip = 'Specifies the value of the Services Offered field.';
                }
                field(sr_SkinCare; Rec.sr_SkinCare)
                {
                    ToolTip = 'Specifies the value of the SkinCare field.';
                }
                field(sr_StudioApplicationReceived; Rec.sr_StudioApplicationReceived)
                {
                    ToolTip = 'Specifies the value of the Studio Application Received? field.';
                }
                field(sr_StudioModificationsToBePerformed; Rec.sr_StudioModificationsToBePerformed)
                {
                    ToolTip = 'Specifies the value of the Studio Modifications To Be Performed? field.';
                }
                field(sr_StudioSizesInterestedInWaitingList; Rec.sr_StudioSizesInterestedInWaitingList)
                {
                    ToolTip = 'Specifies the value of the Studio Sizes Interested In(Waiting List) field.';
                }
                field(sr_StudioTypeInterestedin; Rec.sr_StudioTypeInterestedin)
                {
                    ToolTip = 'Specifies the value of the Studio Type Interested in field.';
                }
                field(sr_StudiosInterestedIn_lookup; Rec.sr_StudiosInterestedIn_lookup)
                {
                    ToolTip = 'Specifies the value of the Studios Interested In field.';
                }
                field(sr_StudiosforwhichHoldDepositReceived; Rec.sr_StudiosforwhichHoldDepositReceived)
                {
                    ToolTip = 'Specifies the value of the Studio/s for which Hold Deposit Received field.';
                }
                field(sr_SubBrands; Rec.sr_SubBrands)
                {
                    ToolTip = 'Specifies the value of the Sub-Brands field.';
                }
                field(sr_TotalIncentiveAmount; Rec.sr_TotalIncentiveAmount)
                {
                    ToolTip = 'Specifies the value of the Total Incentive Amount field.';
                }
                field(sr_TotalWeeklyIncomeHighest; Rec.sr_TotalWeeklyIncomeHighest)
                {
                    ToolTip = 'Specifies the value of the Total Weekly Income (Highest) field.';
                }
                field(sr_TotalWeeklyIncomeLowest; Rec.sr_TotalWeeklyIncomeLowest)
                {
                    ToolTip = 'Specifies the value of the Total Weekly Income (Lowest) field.';
                }
                field(sr_TourScheduleDate; Rec.sr_TourScheduleDate)
                {
                    ToolTip = 'Specifies the value of the Tour Schedule Date field.';
                }
                field(sr_additionalsecuritydepositamountrequired_Base; Rec.sr_additionalsecuritydepositamountrequired_Base)
                {
                    ToolTip = 'Specifies the value of the Additional Security Deposit Amount required  (Base) field.';
                }
                field(sr_air_purifiers; Rec.sr_air_purifiers)
                {
                    ToolTip = 'Specifies the value of the Air Purifiers field.';
                }
                field(sr_air_purifiers_quantity; Rec.sr_air_purifiers_quantity)
                {
                    ToolTip = 'Specifies the value of the Air Purifiers Quantity field.';
                }
                field(sr_averageserviceincomeperweekhighest_Base; Rec.sr_averageserviceincomeperweekhighest_Base)
                {
                    ToolTip = 'Specifies the value of the Average Service Income per week (Highest) (Base) field.';
                }
                field(sr_averageserviceincomeperweeklowest_Base; Rec.sr_averageserviceincomeperweeklowest_Base)
                {
                    ToolTip = 'Specifies the value of the Average Service Income per week (Lowest) (Base) field.';
                }
                field(sr_blow_dryers; Rec.sr_blow_dryers)
                {
                    ToolTip = 'Specifies the value of the Blow Dryers field.';
                }
                field(sr_blow_dryers_quantity; Rec.sr_blow_dryers_quantity)
                {
                    ToolTip = 'Specifies the value of the Blow Dryers Quantity field.';
                }
                field(sr_cloneid; Rec.sr_cloneid)
                {
                    ToolTip = 'Specifies the value of the CloneID field.';
                }
                field(sr_currentrentrate_Base; Rec.sr_currentrentrate_Base)
                {
                    ToolTip = 'Specifies the value of the Current Rent Rate (Base) field.';
                }
                field(sr_docusignintegrationstatus; Rec.sr_docusignintegrationstatus)
                {
                    ToolTip = 'Specifies the value of the Docusign Integration Status field.';
                }
                field(sr_docusigntemplatetype; Rec.sr_docusigntemplatetype)
                {
                    ToolTip = 'Specifies the value of the (Deprecated)Docusign Template Type field.';
                }
                field(sr_docusigntemplatetype_global; Rec.sr_docusigntemplatetype_global)
                {
                    ToolTip = 'Specifies the value of the Document Template Type field.';
                }
                field(sr_doyouofferchemicalstraighteningcurlingser; Rec.sr_doyouofferchemicalstraighteningcurlingser)
                {
                    ToolTip = 'Specifies the value of the Do you offer Chemical Straightening/Curling Servic field.';
                }
                field(sr_facial_machines; Rec.sr_facial_machines)
                {
                    ToolTip = 'Specifies the value of the Facial Machines field.';
                }
                field(sr_facial_machines_quantity; Rec.sr_facial_machines_quantity)
                {
                    ToolTip = 'Specifies the value of the Facial Machines Quantity field.';
                }
                field(sr_facial_steamers; Rec.sr_facial_steamers)
                {
                    ToolTip = 'Specifies the value of the Facial Steamers field.';
                }
                field(sr_facial_steamers_quantity; Rec.sr_facial_steamers_quantity)
                {
                    ToolTip = 'Specifies the value of the Facial Steamers Quantity field.';
                }
                field(sr_flat_irons_curling_irons; Rec.sr_flat_irons_curling_irons)
                {
                    ToolTip = 'Specifies the value of the Flat Irons/Curling Irons field.';
                }
                field(sr_flat_irons_curling_irons_quantity; Rec.sr_flat_irons_curling_irons_quantity)
                {
                    ToolTip = 'Specifies the value of the Flat Irons/Curling Irons Quantity field.';
                }
                field(sr_have_partner; Rec.sr_have_partner)
                {
                    ToolTip = 'Specifies the value of the Do you have a partner? field.';
                }
                field(sr_heat_lamp_processors_steamers; Rec.sr_heat_lamp_processors_steamers)
                {
                    ToolTip = 'Specifies the value of the Heat Lamp Processors/Steamers field.';
                }
                field(sr_heat_lamp_processors_steamers_quantity; Rec.sr_heat_lamp_processors_steamers_quantity)
                {
                    ToolTip = 'Specifies the value of the Heat Lamp Processors/Steamers Quantity field.';
                }
                field(sr_holddepositamount_Base; Rec.sr_holddepositamount_Base)
                {
                    ToolTip = 'Specifies the value of the Hold Deposit Amount (Base) field.';
                }
                field(sr_holddeposittransferrequested; Rec.sr_holddeposittransferrequested)
                {
                    ToolTip = 'Specifies the value of the Hold Deposit Transfer Requested? field.';
                }
                field(sr_hood_dryers; Rec.sr_hood_dryers)
                {
                    ToolTip = 'Specifies the value of the Hood Dryers field.';
                }
                field(sr_hood_dryers_quantity; Rec.sr_hood_dryers_quantity)
                {
                    ToolTip = 'Specifies the value of the Hood Dryers Quantity field.';
                }
                field(sr_maximumservicechargeperclient_Base; Rec.sr_maximumservicechargeperclient_Base)
                {
                    ToolTip = 'Specifies the value of the  Maximum Service Charge Per Client (Base) field.';
                }
                field(sr_minimumservicechargeperclient_Base; Rec.sr_minimumservicechargeperclient_Base)
                {
                    ToolTip = 'Specifies the value of the  Minimum Service Charge Per Client (Base) field.';
                }
                field(sr_newdepositamount; Rec.sr_newdepositamount)
                {
                    ToolTip = 'Specifies the value of the New Deposit Amount $ field.';
                }
                field(sr_newdepositamount_Base; Rec.sr_newdepositamount_Base)
                {
                    ToolTip = 'Specifies the value of the New Deposit Amount $ (Base) field.';
                }
                field(sr_other_quantity; Rec.sr_other_quantity)
                {
                    ToolTip = 'Specifies the value of the Quantity (Others) field.';
                }
                field(sr_others; Rec.sr_others)
                {
                    ToolTip = 'Specifies the value of the Other (Please indicate) field.';
                }
                field(sr_pedicurechairsneedingelecplumbingquantity; Rec.sr_pedicurechairsneedingelecplumbingquantity)
                {
                    ToolTip = 'Specifies the value of the Pedicure Chairs needing elec/Plumbing-Quantity field.';
                }
                field(sr_pedicurechairsneedingelectricalplumbing; Rec.sr_pedicurechairsneedingelectricalplumbing)
                {
                    ToolTip = 'Specifies the value of the Pedicure Chairs needing electrical/Plumbing points field.';
                }
                field(sr_pleasepecifysubbrand; Rec.sr_pleasepecifysubbrand)
                {
                    ToolTip = 'Specifies the value of the Please Specify field.';
                }
                field(sr_pleasespecify; Rec.sr_pleasespecify)
                {
                    ToolTip = 'Specifies the value of the Please Specify field.';
                }
                field(sr_pleasespecifyskincare; Rec.sr_pleasespecifyskincare)
                {
                    ToolTip = 'Specifies the value of the Please Specify Skin Care field.';
                }
                field(sr_referralcreditamount_Base; Rec.sr_referralcreditamount_Base)
                {
                    ToolTip = 'Specifies the value of the Referral Credit Amount (Base) field.';
                }
                field(sr_salaryhourlycompensation_Base; Rec.sr_salaryhourlycompensation_Base)
                {
                    ToolTip = 'Specifies the value of the Salary/Hourly Compensation (Base) field.';
                }
                field(sr_stove_oven_for_hot_irons; Rec.sr_stove_oven_for_hot_irons)
                {
                    ToolTip = 'Specifies the value of the Stove (Oven for Hot Irons) field.';
                }
                field(sr_stove_oven_for_hot_irons_quantity; Rec.sr_stove_oven_for_hot_irons_quantity)
                {
                    ToolTip = 'Specifies the value of the Stove (Oven for Hot Irons) Quantity field.';
                }
                field(sr_totalincentiveamount_Base; Rec.sr_totalincentiveamount_Base)
                {
                    ToolTip = 'Specifies the value of the Total Incentive Amount (Base) field.';
                }
                field(sr_totalweeklyincomehighest_Base; Rec.sr_totalweeklyincomehighest_Base)
                {
                    ToolTip = 'Specifies the value of the Total Weekly Income (Highest) (Base) field.';
                }
                field(sr_totalweeklyincomelowest_Base; Rec.sr_totalweeklyincomelowest_Base)
                {
                    ToolTip = 'Specifies the value of the Total Weekly Income (Lowest) (Base) field.';
                }
                field(sr_transferredstudio; Rec.sr_transferredstudio)
                {
                    ToolTip = 'Specifies the value of the Transferred Studio # field.';
                }
                field(sr_wall_mounted_hair_dryers; Rec.sr_wall_mounted_hair_dryers)
                {
                    ToolTip = 'Specifies the value of the Wall Mounted Hair Dryers field.';
                }
                field(sr_wall_mounted_hair_dryers_quantity; Rec.sr_wall_mounted_hair_dryers_quantity)
                {
                    ToolTip = 'Specifies the value of the Wall Mounted Hair Dryers Quantity field.';
                }
                field(sr_wax_pots; Rec.sr_wax_pots)
                {
                    ToolTip = 'Specifies the value of the Wax Pots field.';
                }
                field(sr_wax_pots_quantity; Rec.sr_wax_pots_quantity)
                {
                    ToolTip = 'Specifies the value of the Wax Pots Quantity field.';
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
                    CDSLead: Record "CDS Lead";
                    CRMIntegrationManagement: Codeunit "CRM Integration Management";
                begin
                    CurrPage.SetSelectionFilter(CDSLead);
                    CRMIntegrationManagement.CreateNewRecordsFromCRM(CDSLead);
                end;
            }
        }
    }
    var
        CurrentlyCoupledCDSLead: Record "CDS Lead";

    trigger OnInit()
    begin
        Codeunit.Run(Codeunit::"CRM Integration Management");
    end;

    procedure SetCurrentlyCoupledCDSLead(CDSLead: Record "CDS Lead")
    begin
        CurrentlyCoupledCDSLead := CDSLead;
    end;

}
