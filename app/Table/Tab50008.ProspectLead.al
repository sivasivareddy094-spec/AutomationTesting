table 50008 "Prospect Lead "
{
    Caption = 'Prospect Lead';
    DataClassification = ToBeClassified;
    LookupPageId = "Prospect Lead List";
    DrillDownPageId = "Prospect Lead List";
    fields
    {
        field(10000; LeadId; GUID)
        {
            Description = 'Unique identifier of the lead.';
            Caption = 'Lead';
        }
        field(10001; CreatedOn; Datetime)
        {
            Description = 'Date and time when the record was created.';
            Caption = 'Created On';
        }
        field(10003; ModifiedOn; Datetime)
        {
            Description = 'Date and time when the record was modified.';
            Caption = 'Modified On';
        }
        field(10024; VersionNumber; BigInteger)
        {

            Description = 'Version Number';
            Caption = 'Version Number';
        }
        field(10025; ImportSequenceNumber; Integer)
        {

            Description = 'Sequence number of the import that created this record.';
            Caption = 'Import Sequence Number';
        }
        field(10026; OverriddenCreatedOn; Date)
        {

            Description = 'Date and time that the record was migrated.';
            Caption = 'Record Created On';
        }
        field(10027; TimeZoneRuleVersionNumber; Integer)
        {

            Description = 'For internal use only.';
            Caption = 'Time Zone Rule Version Number';
        }
        field(10028; UTCConversionTimeZoneCode; Integer)
        {

            Description = 'Time zone code that was in use when the record was created.';
            Caption = 'UTC Conversion Time Zone Code';
        }
        field(10029; FullName; Text[160])
        {

            Description = 'Combines and shows the lead''s first and last names so the full name can be displayed in views and reports.';
            Caption = 'Name';
        }
        field(10030; ProcessId; GUID)
        {

            Description = 'Contains the id of the process associated with the entity.';
            Caption = 'Process Id';
        }
        field(10031; StageId; GUID)
        {

            Description = 'Contains the id of the stage where the entity is located.';
            Caption = '(Deprecated) Stage Id';
        }
        field(10032; TraversedPath; Text[1250])
        {

            Description = 'A comma separated list of string values representing the unique identifiers of stages in a Business Process Flow Instance in the order that they occur.';
            Caption = '(Deprecated) Traversed Path';
        }
        field(10035; Address1_AddressId; GUID)
        {

            Description = 'Unique identifier for address 1.';
            Caption = 'Address 1: ID';
        }
        field(10036; Address1_AddressTypeCode; Option)
        {

            Description = 'Select the primary address type.';
            Caption = 'Address 1: Address Type';
            InitValue = DefaultValue;
            OptionMembers = DefaultValue;

        }
        field(10038; Address1_City; Text[80])
        {

            Description = 'Type the city for the primary address.';
            Caption = 'City';
        }
        field(10039; Address1_Composite; BLOB)
        {

            Description = 'Shows the complete primary address.';
            Caption = 'Address 1';
            Subtype = Memo;
        }
        field(10040; Address1_Country; Text[80])
        {

            Description = 'Type the country or region for the primary address.';
            Caption = 'Country/Region';
        }
        field(10041; Address1_County; Text[50])
        {

            Description = 'Type the county for the primary address.';
            Caption = 'Address 1: County';
        }
        field(10042; Address1_Fax; Text[50])
        {

            Description = 'Type the fax number associated with the primary address.';
            Caption = 'Address 1: Fax';
        }
        field(10043; Address1_Latitude; Decimal)
        {

            Description = 'Type the latitude value for the primary address for use in mapping and other applications.';
            Caption = 'Address 1: Latitude';
        }
        field(10044; Address1_Line1; Text[250])
        {

            Description = 'Type the first line of the primary address.';
            Caption = 'Street 1';
        }
        field(10045; Address1_Line2; Text[250])
        {

            Description = 'Type the second line of the primary address.';
            Caption = 'Street 2';
        }
        field(10046; Address1_Line3; Text[250])
        {

            Description = 'Type the third line of the primary address.';
            Caption = 'Street 3';
        }
        field(10047; Address1_Longitude; Decimal)
        {

            Description = 'Type the longitude value for the primary address for use in mapping and other applications.';
            Caption = 'Address 1: Longitude';
        }
        field(10048; Address1_Name; Text[100])
        {

            Description = 'Type a descriptive name for the primary address, such as Corporate Headquarters.';
            Caption = 'Address 1: Name';
        }
        field(10049; Address1_PostalCode; Text[20])
        {

            Description = 'Type the ZIP Code or postal code for the primary address.';
            Caption = 'Zip';
        }
        field(10050; Address1_PostOfficeBox; Text[20])
        {

            Description = 'Type the post office box number of the primary address.';
            Caption = 'Address 1: Post Office Box';
        }
        field(10051; Address1_ShippingMethodCode; Option)
        {

            Description = 'Select a shipping method for deliveries sent to this address.';
            Caption = 'Address 1: Shipping Method';
            InitValue = DefaultValue;
            OptionMembers = DefaultValue;

        }
        field(10053; Address1_StateOrProvince; Text[50])
        {

            Description = 'Type the state or province of the primary address.';
            Caption = 'State/Province';
        }
        field(10054; Address1_Telephone1; Text[50])
        {

            Description = 'Type the main phone number associated with the primary address.';
            Caption = 'Address 1: Telephone 1';
        }
        field(10055; Address1_Telephone2; Text[50])
        {

            Description = 'Type a second phone number associated with the primary address.';
            Caption = 'Address 1: Telephone 2';
        }
        field(10056; Address1_Telephone3; Text[50])
        {

            Description = 'Type a third phone number associated with the primary address.';
            Caption = 'Address 1: Telephone 3';
        }
        field(10057; Address1_UPSZone; Text[4])
        {

            Description = 'Type the UPS zone of the primary address to make sure shipping charges are calculated correctly and deliveries are made promptly, if shipped by UPS.';
            Caption = 'Address 1: UPS Zone';
        }
        field(10058; Address1_UTCOffset; Integer)
        {
            ;
            Description = 'Select the time zone, or UTC offset, for this address so that other people can reference it when they contact someone at this address.';
            Caption = 'Address 1: UTC Offset';
        }
        field(10059; Address2_AddressId; GUID)
        {

            Description = 'Unique identifier for address 2.';
            Caption = 'Address 2: ID';
        }
        field(10060; Address2_AddressTypeCode; Option)
        {

            Description = 'Select the secondary address type.';
            Caption = 'Address 2: Address Type';
            InitValue = DefaultValue;
            OptionMembers = DefaultValue;

        }
        field(10062; Address2_City; Text[80])
        {

            Description = 'Type the city for the secondary address.';
            Caption = 'City';
        }
        field(10063; Address2_Composite; BLOB)
        {

            Description = 'Shows the complete secondary address.';
            Caption = 'Address 2';
            Subtype = Memo;
        }
        field(10064; Address2_Country; Text[80])
        {

            Description = 'Type the country or region for the secondary address.';
            Caption = 'Address 2: Country/Region';
        }
        field(10065; Address2_County; Text[50])
        {

            Description = 'Type the county for the secondary address.';
            Caption = 'Address 2: County';
        }
        field(10066; Address2_Fax; Text[50])
        {

            Description = 'Type the fax number associated with the secondary address.';
            Caption = 'Address 2: Fax';
        }
        field(10067; Address2_Latitude; Decimal)
        {

            Description = 'Type the latitude value for the secondary address for use in mapping and other applications.';
            Caption = 'Address 2: Latitude';
        }
        field(10068; Address2_Line1; Text[250])
        {

            Description = 'Type the first line of the secondary address.';
            Caption = 'Address 2: Street 1';
        }
        field(10069; Address2_Line2; Text[250])
        {

            Description = 'Type the second line of the secondary address.';
            Caption = 'Address 2: Street 2';
        }
        field(10070; Address2_Line3; Text[250])
        {

            Description = 'Type the third line of the secondary address.';
            Caption = 'Address 2: Street 3';
        }
        field(10071; Address2_Longitude; Decimal)
        {

            Description = 'Type the longitude value for the secondary address for use in mapping and other applications.';
            Caption = 'Address 2: Longitude';
        }
        field(10072; Address2_Name; Text[100])
        {

            Description = 'Type a descriptive name for the secondary address, such as Corporate Headquarters.';
            Caption = 'Address 2: Name';
        }
        field(10073; Address2_PostalCode; Text[20])
        {

            Description = 'Type the ZIP Code or postal code for the secondary address.';
            Caption = 'Address 2: ZIP/Postal Code';
        }
        field(10074; Address2_PostOfficeBox; Text[20])
        {

            Description = 'Type the post office box number of the secondary address.';
            Caption = 'Address 2: Post Office Box';
        }
        field(10075; Address2_ShippingMethodCode; Option)
        {

            Description = 'Select a shipping method for deliveries sent to this address.';
            Caption = 'Address 2: Shipping Method';
            InitValue = DefaultValue;
            OptionMembers = DefaultValue;

        }
        field(10077; Address2_StateOrProvince; Text[50])
        {

            Description = 'Type the state or province of the secondary address.';
            Caption = 'Address 2: State/Province';
        }
        field(10078; Address2_Telephone1; Text[50])
        {

            Description = 'Type the main phone number associated with the secondary address.';
            Caption = 'Address 2: Telephone 1';
        }
        field(10079; Address2_Telephone2; Text[50])
        {

            Description = 'Type a second phone number associated with the secondary address.';
            Caption = 'Address 2: Telephone 2';
        }
        field(10080; Address2_Telephone3; Text[50])
        {

            Description = 'Type a third phone number associated with the secondary address.';
            Caption = 'Address 2: Telephone 3';
        }
        field(10081; Address2_UPSZone; Text[4])
        {

            Description = 'Type the UPS zone of the secondary address to make sure shipping charges are calculated correctly and deliveries are made promptly, if shipped by UPS.';
            Caption = 'Address 2: UPS Zone';
        }
        field(10082; Address2_UTCOffset; Integer)
        {

            Description = 'Select the time zone, or UTC offset, for this address so that other people can reference it when they contact someone at this address.';
            Caption = 'Address 2: UTC Offset';
        }
        field(10083; BudgetAmount; Decimal)
        {

            Description = 'Information about the budget amount of the lead''s company or organization.';
            Caption = 'Budget Amount';
        }
        field(10086; ExchangeRate; Decimal)
        {

            Description = 'Shows the conversion rate of the record''s currency. The exchange rate is used to convert all money fields in the record from the local currency to the system''s default currency.';
            Caption = 'Exchange Rate';
        }
        field(10087; BudgetAmount_Base; Decimal)
        {

            Description = 'Value of the Budget Amount in base currency.';
            Caption = 'Budget Amount (Base)';
        }
        field(10088; BudgetStatus; Option)
        {

            Description = 'Information about the budget status of the lead''s company or organization.';
            Caption = 'Budget';
            InitValue = " ";
            OptionMembers = " ",NoCommittedBudget,MayBuy,CanBuy,WillBuy;

        }
        field(10090; CompanyName; Text[100])
        {

            Description = 'Type the name of the company associated with the lead. This becomes the account name when the lead is qualified and converted to a customer account.';
            Caption = 'Company Name';
        }
        field(10091; ConfirmInterest; Boolean)
        {

            Description = 'Select whether the lead confirmed interest in your offerings. This helps in determining the lead quality.';
            Caption = 'Confirm Interest';
        }
        field(10094; DecisionMaker; Boolean)
        {

            Description = 'Select whether your notes include information about who makes the purchase decisions at the lead''s company.';
            Caption = 'Decision Maker?';
        }
        field(10096; Description; BLOB)
        {

            Description = 'Type additional information to describe the lead, such as an excerpt from the company''s website.';
            Caption = 'Description';
            Subtype = Memo;
        }
        field(10097; DoNotBulkEMail; Boolean)
        {

            Description = 'Select whether the lead accepts bulk email sent through marketing campaigns or quick campaigns. If Do Not Allow is selected, the lead can be added to marketing lists, but will be excluded from the email.';
            Caption = 'Do not allow Bulk Emails';
        }
        field(10099; DoNotEMail; Boolean)
        {

            Description = 'Select whether the lead allows direct email sent from Microsoft Dynamics 365.';
            Caption = 'Do not allow Emails';
        }
        field(10101; DoNotFax; Boolean)
        {

            Description = 'Select whether the lead allows faxes.';
            Caption = 'Do not allow Faxes';
        }
        field(10103; DoNotPhone; Boolean)
        {

            Description = 'Select whether the lead allows phone calls.';
            Caption = 'Do not allow Phone Calls';
        }
        field(10105; DoNotPostalMail; Boolean)
        {

            Description = 'Select whether the lead allows direct mail.';
            Caption = 'Do not allow Mails';
        }
        field(10107; DoNotSendMM; Boolean)
        {

            Description = 'Select whether the lead accepts marketing materials, such as brochures or catalogs. Leads that opt out can be excluded from marketing initiatives.';
            Caption = 'Marketing Material';
        }
        field(10109; EMailAddress1; Text[100])
        {

            Description = 'Type the primary email address for the lead.';
            Caption = 'Email Address';
        }
        field(10110; EMailAddress2; Text[100])
        {

            Description = 'Type the secondary email address for the lead.';
            Caption = 'Alternate Email';
        }
        field(10111; EMailAddress3; Text[100])
        {

            Description = 'Type a third email address for the lead.';
            Caption = 'Email Address 3';
        }
        field(10112; EstimatedAmount; Decimal)
        {
            Description = 'Type the estimated revenue value that this lead will generate to assist in sales forecasting and planning.';
            Caption = 'Est. Value';
        }
        field(10113; EstimatedAmount_Base; Decimal)
        {

            Description = 'Value of the Est. Value in base currency.';
            Caption = 'Est. Value (Base)';
        }
        field(10114; EstimatedCloseDate; Date)
        {

            Description = 'Enter the expected close date for the lead, so that the sales team can schedule timely follow-up meetings to move the prospect to the next sales stage.';
            Caption = 'Est. Close Date';
        }
        field(10115; EstimatedValue; Decimal)
        {

            Description = 'Type a numeric value of the lead''s estimated value, such as a product quantity, if no revenue amount can be specified in the Est. Value field. This can be used for sales forecasting and planning.';
            Caption = 'Est. Value (deprecated)';
        }
        field(10116; EvaluateFit; Boolean)
        {

            Description = 'Select whether the fit between the lead''s requirements and your offerings was evaluated.';
            Caption = 'Evaluate Fit';
        }
        field(10118; Fax; Text[50])
        {

            Description = 'Type the fax number for the primary contact for the lead.';
            Caption = 'Fax';
        }
        field(10119; FirstName; Text[50])
        {

            Description = 'Type the first name of the primary contact for the lead to make sure the prospect is addressed correctly in sales calls, email, and marketing campaigns.';
            Caption = 'First Name';
        }
        field(10120; IndustryCode; Option)
        {

            Description = 'Select the primary industry in which the lead''s business is focused, for use in marketing segmentation and demographic analysis.';
            Caption = 'Industry';
            InitValue = " ";
            OptionMembers = " ",Accounting,"AgricultureAndNon-petrolNaturalResourceExtraction",BroadcastingPrintingAndPublishing,Brokers,BuildingSupplyRetail,BusinessServices,Consulting,ConsumerServices,DesignDirectionAndCreativeManagement,DistributorsDispatchersAndProcessors,DoctorsOfficesAndClinics,DurableManufacturing,EatingAndDrinkingPlaces,EntertainmentRetail,EquipmentRentalAndLeasing,Financial,FoodAndTobaccoProcessing,InboundCapitalIntensiveProcessing,InboundRepairAndServices,Insurance,LegalServices,"Non-DurableMerchandiseRetail",OutboundConsumerService,PetrochemicalExtractionAndDistribution,ServiceRetail,SIGAffiliations,SocialServices,SpecialOutboundTradeContractors,SpecialtyRealty,Transportation,UtilityCreationAndDistribution,VehicleRetail,Wholesale;

        }
        field(10122; InitialCommunication; Option)
        {

            Description = 'Choose whether someone from the sales team contacted this lead earlier.';
            Caption = 'Initial Communication';
            InitValue = " ";
            OptionMembers = " ",Contacted,NotContacted;

        }
        field(10128; JobTitle; Text[100])
        {

            Description = 'Type the job title of the primary contact for this lead to make sure the prospect is addressed correctly in sales calls, email, and marketing campaigns.';
            Caption = 'Job Title';
        }
        field(10129; LastName; Text[50])
        {
            Description = 'Type the last name of the primary contact for the lead to make sure the prospect is addressed correctly in sales calls, email, and marketing campaigns.';
            Caption = 'Last Name';
        }
        field(10130; LastUsedInCampaign; Date)
        {

            Description = 'Shows the date when the lead was last included in a marketing campaign or quick campaign.';
            Caption = 'Last Campaign Date';
        }
        field(10131; LeadQualityCode; Option)
        {

            Description = 'Select a rating value to indicate the lead''s potential to become a customer.';
            Caption = 'Rating';
            InitValue = Warm;
            OptionMembers = Hot,Warm,Cold;
        }
        field(10133; LeadSourceCode; Option)
        {

            Description = 'Select the primary marketing source that prompted the lead to contact you.';
            Caption = 'Lead Source';
            InitValue = " ";
            OptionMembers = " ",Advertisement,EmployeeReferral,ExternalReferral,Partner,PublicRelations,Seminar,TradeShow,Web,WordOfMouth,Other;

        }
        field(10135; MasterId; GUID)
        {

            Description = 'Unique identifier of the master lead for merge.';
            Caption = 'Master ID';
            //TableRelation = "CDS Lead".LeadId;
        }
        field(10136; Merged; Boolean)
        {

            Description = 'Tells whether the lead has been merged with another lead.';
            Caption = 'Merged';
        }
        field(10138; MiddleName; Text[50])
        {

            Description = 'Type the middle name or initial of the primary contact for the lead to make sure the prospect is addressed correctly.';
            Caption = 'Middle Name';
        }
        field(10139; MobilePhone; Text[20])
        {

            Description = 'Type the mobile phone number for the primary contact for the lead.';
            Caption = 'Mobile Number';
        }
        field(10140; Need; Option)
        {

            Description = 'Choose how high the level of need is for the lead''s company.';
            Caption = 'Need';
            InitValue = " ";
            OptionMembers = " ",MustHave,ShouldHave,GoodToHave,NoNeed;

        }
        field(10142; NumberOfEmployees; Integer)
        {

            Description = 'Type the number of employees that work at the company associated with the lead, for use in marketing segmentation and demographic analysis.';
            Caption = 'No. of Employees';
        }
        field(10143; Pager; Text[20])
        {

            Description = 'Type the pager number for the primary contact for the lead.';
            Caption = 'Pager';
        }
        field(10144; ParticipatesInWorkflow; Boolean)
        {

            Description = 'Shows whether the lead participates in workflow rules.';
            Caption = 'Participates in Workflow';
        }
        field(10146; PreferredContactMethodCode; Option)
        {

            Description = 'Select the preferred method of contact.';
            Caption = 'Preferred Method of Contact';
            InitValue = Any;
            OptionMembers = Any,Email,Phone,Fax,Mail;

        }
        field(10148; PriorityCode; Option)
        {

            Description = 'Select the priority so that preferred customers or critical issues are handled quickly.';
            Caption = 'Priority';
            InitValue = DefaultValue;
            OptionMembers = DefaultValue;

        }
        field(10150; PurchaseProcess; Option)
        {

            Description = 'Choose whether an individual or a committee will be involved in the  purchase process for the lead.';
            Caption = 'Purchase Process';
            InitValue = " ";
            OptionMembers = " ",Individual,Committee,Unknown;

        }
        field(10152; QualificationComments; BLOB)
        {

            Description = 'Type comments about the qualification or scoring of the lead.';
            Caption = 'Qualification Comments';
            Subtype = Memo;
        }
        field(10153; Revenue; Decimal)
        {

            Description = 'Type the annual revenue of the company associated with the lead to provide an understanding of the prospect''s business.';
            Caption = 'Annual Revenue';
        }
        field(10154; Revenue_Base; Decimal)
        {

            Description = 'Value of the Annual Revenue in base currency.';
            Caption = 'Annual Revenue (Base)';
        }
        field(10155; SalesStage; Option)
        {

            Description = 'Select the sales stage of this lead to aid the sales team in their efforts to convert this lead to an opportunity.';
            Caption = 'Sales Stage';
            InitValue = " ";
            OptionMembers = " ",Qualify;

        }
        field(10157; SalesStageCode; Option)
        {

            Description = 'Select the sales process stage for the lead to help determine the probability of the lead converting to an opportunity.';
            Caption = 'Sales Stage Code';
            InitValue = DefaultValue;
            OptionMembers = DefaultValue;

        }
        field(10159; Salutation; Text[100])
        {

            Description = 'Type the salutation of the primary contact for this lead to make sure the prospect is addressed correctly in sales calls, email messages, and marketing campaigns.';
            Caption = 'Salutation';
        }
        field(10160; ScheduleFollowUp_Prospect; Date)
        {

            Description = 'Enter the date and time of the prospecting follow-up meeting with the lead.';
            Caption = 'Schedule Follow Up (Prospect)';
        }
        field(10161; ScheduleFollowUp_Qualify; Date)
        {

            Description = 'Enter the date and time of the qualifying follow-up meeting with the lead.';
            Caption = 'Schedule Follow Up (Qualify)';
        }
        field(10162; SIC; Text[20])
        {

            Description = 'Type the Standard Industrial Classification (SIC) code that indicates the lead''s primary industry of business for use in marketing segmentation and demographic analysis.';
            Caption = 'SIC Code';
        }
        field(10163; StateCode; Option)
        {

            Description = 'Shows whether the lead is open, qualified, or disqualified. Qualified and disqualified leads are read-only and can''t be edited unless they are reactivated.';
            Caption = 'Status';
            InitValue = Open;
            OptionMembers = Open,Qualified,Disqualified;

        }
        field(10165; StatusCode; Option)
        {

            Description = 'Select the lead''s status.';
            Caption = 'Status Reason';
            InitValue = " ";
            OptionMembers = " ",New,Contacted,Qualified,Lost,CannotContact,NoLongerInterested,Canceled;

        }
        field(10167; Subject; Text[300])
        {

            Description = 'Type a subject or descriptive name, such as the expected order, company name, or marketing source list, to identify the lead.';
            Caption = 'Topic';
        }
        field(10168; Telephone1; Text[50])
        {

            Description = 'Type the work phone number for the primary contact for the lead.';
            Caption = 'Business Phone';
        }
        field(10169; Telephone2; Text[50])
        {

            Description = 'Type the home phone number for the primary contact for the lead.';
            Caption = 'Home Phone';
        }
        field(10170; Telephone3; Text[50])
        {

            Description = 'Type an alternate phone number for the primary contact for the lead.';
            Caption = 'Alternate Phone Number';
        }
        field(10171; PurchaseTimeFrame; Option)
        {

            Description = 'Choose how long the lead will likely take to make the purchase, so the sales team will be aware.';
            Caption = 'Purchase Timeframe';
            InitValue = " ";
            OptionMembers = " ",Immediate,ThisQuarter,NextQuarter,ThisYear,Unknown;

        }
        field(10173; WebSiteUrl; Text[200])
        {

            Description = 'Type the website URL for the company associated with this lead.';
            Caption = 'Website';
        }
        field(10176; OnHoldTime; Integer)
        {

            Description = 'Shows how long, in minutes, that the record was on hold.';
            Caption = 'On Hold Time (Minutes)';
        }
        field(10177; LastOnHoldTime; Datetime)
        {

            Description = 'Contains the date and time stamp of the last on hold time.';
            Caption = 'Last On Hold Time';
        }
        field(10178; FollowEmail; Boolean)
        {

            Description = 'Information about whether to allow following email activity like opens, attachment views and link clicks for emails sent to the lead.';
            Caption = 'Follow Email Activity';
        }
        field(10180; TimeSpentByOnEmailAndMeetings; Text[1250])
        {

            Description = 'Total time spent for emails (read and write) and meetings by me in relation to the lead record.';
            Caption = 'Time Spent by me';
        }
        field(10181; EntityImageId; GUID)
        {
        }
        field(10194; YomiCompanyName; Text[100])
        {

            Description = 'Type the phonetic spelling of the lead''s company name, if the name is specified in Japanese, to make sure the name is pronounced correctly in phone calls with the prospect.';
            Caption = 'Yomi Company Name';
        }
        field(10195; YomiFirstName; Text[150])
        {

            Description = 'Type the phonetic spelling of the lead''s first name, if the name is specified in Japanese, to make sure the name is pronounced correctly in phone calls with the prospect.';
            Caption = 'Yomi First Name';
        }
        field(10196; YomiFullName; Text[450])
        {

            Description = 'Combines and shows the lead''s Yomi first and last names so the full phonetic name can be displayed in views and reports.';
            Caption = 'Yomi Full Name';
        }
        field(10197; YomiLastName; Text[150])
        {

            Description = 'Type the phonetic spelling of the lead''s last name, if the name is specified in Japanese, to make sure the name is pronounced correctly in phone calls with the prospect.';
            Caption = 'Yomi Last Name';
        }
        field(10198; YomiMiddleName; Text[150])
        {

            Description = 'Type the phonetic spelling of the lead''s middle name, if the name is specified in Japanese, to make sure the name is pronounced correctly in phone calls with the prospect.';
            Caption = 'Yomi Middle Name';
        }
        field(10215; TeamsFollowed; Integer)
        {

            Description = 'Number of users or conversations followed the record';
            Caption = 'TeamsFollowed';
        }
        field(10216; BusinessCard; BLOB)
        {

            Description = 'Stores Image of the Business Card';
            Caption = 'Business Card';
            Subtype = Memo;
        }
        field(10217; BusinessCardAttributes; Text[2048])
        {

            Description = 'Stores Business Card Control Properties.';
            Caption = 'BusinessCardAttributes';
        }
        field(10218; msdyn_gdproptout; Boolean)
        {

            Description = 'Describes whether lead is opted out or not';
            Caption = 'GDPR Optout';
        }
        field(10224; msdyn_LeadScore; Integer)
        {

            Description = '';
            Caption = '(Deprecated) Lead Score';
        }
        field(10225; msdyn_LeadGrade; Option)
        {

            Description = '';
            Caption = '(Deprecated) Lead Grade';
            InitValue = " ";
            OptionMembers = " ",GradeA,GradeB,GradeC,GradeD;

        }
        field(10227; msdyn_ScoreReasons; BLOB)
        {

            Description = '';
            Caption = '(Deprecated) Score Reasons';
            Subtype = Memo;
        }
        field(10228; msdyn_ScoreHistory; BLOB)
        {

            Description = '';
            Caption = '(Deprecated) Score History';
            Subtype = Memo;
        }
        field(10229; msdyn_LeadScoreTrend; Option)
        {

            Description = '';
            Caption = '(Deprecated) Lead Score Trend';
            InitValue = " ";
            OptionMembers = " ",Improving,Steady,Declining,NotEnoughInfo;

        }
        field(10233; msdyn_salesassignmentresult; Option)
        {

            Description = 'Result of the assignment rule process';
            Caption = 'Assignment Rule Result';
            InitValue = " ";
            OptionMembers = " ",Succeeded,Failed;

        }
        field(10235; sr_ApplicationApprovedDate; Date)
        {

            Description = '';
            Caption = 'Application Approved Date';
        }
        field(10236; sr_ApplicationLinkSentOn; Date)
        {

            Description = '';
            Caption = 'Application Link Sent On';
        }
        field(10237; sr_IsApplicationlinkSent; Boolean)
        {

            Description = '';
            Caption = 'Is Application link Sent?';
        }
        field(10239; sr_ApplicationReceivedDate; Date)
        {

            Description = '';
            Caption = 'Application Received Date';
        }
        field(10240; sr_IsApplicationReceived; Boolean)
        {

            Description = '';
            Caption = 'Is Application Received?';
        }
        field(10242; sr_IsApprovalReceived; Boolean)
        {

            Description = '';
            Caption = 'Is Approval Received?';
        }
        field(10246; sr_DateofBirth; Date)
        {

            Description = '';
            Caption = 'Date of Birth';
        }
        field(10247; sr_BusinessName; Text[100])
        {

            Description = '';
            Caption = 'Business Name';
        }
        field(10248; sr_InstagramHandle; Text[100])
        {

            Description = '';
            Caption = 'Instagram Handle';
        }
        field(10249; sr_LicenseCertificateNumber; Text[100])
        {

            Description = '';
            Caption = 'License/Certificate Number';
        }
        field(10250; sr_Doyouacceptnewclients; Boolean)
        {

            Description = '';
            Caption = 'Do you accept new clients?';
        }
        field(10256; sr_ApproximateofTotalClients; Integer)
        {

            Description = '';
            Caption = 'Approximate # of Total Clients';
        }
        field(10260; sr_DoyouCurrentlyRetailProduct; Boolean)
        {

            Description = '';
            Caption = 'Do you Currently Retail Product?';
        }
        field(10262; sr_Commission; Decimal)
        {

            Description = '';
            Caption = 'Commission %';
        }
        field(10264; sr_AverageWeeklyRetailIncome; Integer)
        {

            Description = '';
            Caption = 'Average Weekly Retail Income';
        }
        field(10267; sr_Referrer; Text[100])
        {

            Description = '';
            Caption = 'Referrer';
        }
        field(10268; sr_OtherServices; Text[100])
        {

            Description = '';
            Caption = 'Other(Services)';
        }
        field(10269; sr_OtherSources; Text[100])
        {

            Description = '';
            Caption = 'Other(Sources)';
        }
        field(10270; sr_CWEStartDate; Date)
        {

            Description = '';
            Caption = 'CWE Start Date';
        }
        field(10271; sr_CWEEndDate; Date)
        {

            Description = '';
            Caption = 'CWE End Date';
        }
        field(10272; sr_ReasonforChange; BLOB)
        {

            Description = '';
            Caption = 'Reason for Change';
            Subtype = Memo;
        }
        field(10275; sr_CurrentRentRate; Decimal)
        {

            Description = '';
            Caption = 'Current Rent Rate';
        }
        field(10276; sr_currentrentrate_Base; Decimal)
        {

            Description = 'Value of the Current Rent Rate in base currency.';
            Caption = 'Current Rent Rate (Base)';
        }
        field(10277; sr_NameofRentalSalonSuiteOther; Text[100])
        {

            Description = '';
            Caption = 'Name of Rental (Salon/Suite/Other)';
        }
        field(10278; sr_NameofSalonWorkplace; Text[100])
        {

            Description = '';
            Caption = 'Name of Salon/Workplace';
        }
        field(10279; sr_SalaryHourlyCompensation; Decimal)
        {

            Description = '';
            Caption = 'Salary/Hourly Compensation';
        }
        field(10280; sr_salaryhourlycompBase; Decimal)
        {

            Description = 'Value of the Salary/Hourly Compensation in base currency.';
            Caption = 'Salary/Hourly Compensation (Base)';
        }
        field(10281; sr_Frequency; Option)
        {

            Description = '';
            Caption = 'Frequency';
            InitValue = " ";
            OptionMembers = " ",Hour,Day,Week,Month;
        }
        field(10283; sr_CommissionSalonCurrent; Decimal)
        {
            Description = '';
            Caption = 'Commission Salon – Current %';
        }
        field(10284; sr_RetailproductOptions; Option)
        {
            Description = '';
            Caption = 'Retail product Options';
            InitValue = " ";
            OptionMembers = " ",ReceiveCommission,PurchaseWholesaleAndResellAtRetailValue;
        }
        field(10288; sr_NextFollowUpDate; Datetime)
        {
            Description = '';
            Caption = 'Follow-Up Date';
        }
        field(10289; sr_TourScheduleDate; Datetime)
        {

            Description = '';
            Caption = 'Tour Schedule Date';
        }
        field(10290; sr_Role; Option)
        {
            Description = '';
            Caption = 'Role';
            InitValue = " ";
            OptionMembers = " ",SingleLicensee,"Co-Licensee","Sub-Licensee",Employee,Assistant;
        }
        field(10292; sr_DateofFirstenquiryProspect; Datetime)
        {
            Description = '';
            Caption = 'Date of First inquiry from Prospect';
        }
        field(10301; sr_NoofProfessoccupythestudio; Integer)
        {
            Description = '';
            Caption = 'No. of Professionals that will occupy the studio';
        }
        field(10304; sr_StudioTypeInterestedin; Option)
        {
            Description = '';
            Caption = 'Studio Type Interested in';
            InitValue = " ";
            OptionMembers = " ","Window-Exterior/OutdoorFacing","Window-Interior/IndoorFacing","Interior-CornerWindow","Interior-Transom/ClearstoryWindow(SunWindow)","Interior-Standard","InteriorWithPrivacy/quieterAreaOfSalon","BudgetFriendly/costEffective";
        }
        field(10306; sr_QuantityofStationsDesired; Integer)
        {
            Description = '';
            Caption = 'Quantity of Stations Desired';
        }
        field(10307; sr_AdditionalNotes; BLOB)
        {
            Description = '';
            Caption = 'Additional Notes';
            Subtype = Memo;
        }
        field(10312; sr_HoldDepositAgrmtLinkSentOn; Datetime)
        {
            Description = '';
            Caption = 'Hold Deposit Agreement Link Sent On';
        }
        field(10313; sr_IsHoldDepositAgrmntLinkSent; Boolean)
        {
            Description = '';
            Caption = 'Is Hold Deposit Agreement Link Sent?';
        }
        field(10315; sr_HoldDepositAgrmntEnvelopId; Text[100])
        {
            Description = '';
            Caption = 'Hold Deposit Agreement Envelop Id';
        }
        field(10316; sr_HoldDepositAgrmntSignedOn; Datetime)
        {
            Description = '';
            Caption = 'Hold Deposit Agreement Signed On';
        }
        field(10317; sr_IsHoldDepositAgrmntSigned; Boolean)
        {
            Description = '';
            Caption = 'Is Hold Deposit Agreement Signed?';
        }
        field(10319; sr_FollowUpNotes; BLOB)
        {
            Description = '';
            Caption = 'Follow Up Notes';
            Subtype = Memo;
        }
        field(10320; sr_ServicesOffered; Text[100])
        {
            Description = '';
            Caption = 'Services Offered';
        }
        field(10321; sr_MinServiceChargePerClient; Decimal)
        {
            Description = '';
            Caption = ' Minimum Service Charge Per Client';
        }
        field(10322; sr_miniservicechgclient_Base; Decimal)
        {
            Description = 'Value of the  Minimum Service Charge Per Client in base currency.';
            Caption = ' Minimum Service Charge Per Client (Base)';
        }
        field(10323; sr_MaxServiceChargePerClient; Decimal)
        {
            Description = '';
            Caption = ' Maximum Service Charge Per Client';
        }
        field(10324; sr_maxservicechgperclient_Base; Decimal)
        {
            Description = 'Value of the  Maximum Service Charge Per Client in base currency.';
            Caption = ' Maximum Service Charge Per Client (Base)';
        }
        field(10331; sr_StudioApplicationReceived; Boolean)
        {
            Description = '';
            Caption = 'Studio Application Received?';
        }
        field(10333; sr_ApprovalReceived; Boolean)
        {
            Description = '';
            Caption = 'Approval Received?';
        }
        field(10335; sr_StudiowhichHoldDepositRecvd; Text[100])
        {

            Description = '';
            Caption = 'Studio/s for which Hold Deposit Received';
        }
        field(10336; sr_HoldDepositReceived; Boolean)
        {
            Description = '';
            Caption = 'Hold Deposit Received';
        }
        field(10338; sr_HoldDepositReceivedOn; Date)
        {
            Description = '';
            Caption = 'Hold Deposit Received On';
        }
        field(10339; sr_HoldDepositAmount; Decimal)
        {
            Description = '';
            Caption = 'Hold Deposit Amount';
        }
        field(10340; sr_holddepositamount_Base; Decimal)
        {
            Description = 'Value of the Hold Deposit Amount in base currency.';
            Caption = 'Hold Deposit Amount (Base)';
        }
        field(10341; sr_HoldDepositAgreementSigned; Boolean)
        {
            Description = '';
            Caption = 'Hold Deposit Agreement Signed? ';
        }
        // field(10343; sr_AdditionalSecurityDepositAmountrequired; Decimal)
        // {
        // Description = '';
        // Caption = 'Additional Security Deposit Amount required ';
        // }
        // field(10344; sr_additionalsecuritydepositamountrequired_Base; Decimal)
        // {
        // Description = 'Value of the Additional Security Deposit Amount required  in base currency.';
        // Caption = 'Additional Security Deposit Amount required  (Base)';
        // }
        field(10345; sr_AnticipatedMoveInDate; Date)
        {

            Description = '';
            Caption = 'Anticipated Move-In Date ';
        }
        field(10346; sr_DidProspectwithdrawdeposit; Option)
        {

            Description = '';
            Caption = 'Did Prospect withdraw deposit';
            InitValue = " ";
            OptionMembers = " ",Refund,Forfeit;
        }
        field(10348; sr_DidProspectConvert; Boolean)
        {

            Description = '';
            Caption = 'Did Prospect Convert?';
        }
        field(10350; sr_Reasonfornotconverting; Option)
        {

            Description = '';
            Caption = 'Reason for not converting';
            InitValue = " ";
            OptionMembers = " ",LostToSuiteCompetitor,ApplicationDeclined,IndicatesTooExpensive,"CanNotAfford/NotEnoughClientele",DesiresDifferentSRLocation,NoDesiredStudioTypesStudios,FullSalonOccupancy,"NoResponseFromProspect/UnableToReachProspect","LandlordAtCurrentLocationCounter-offered",WithdrewDeposit,Other;

        }
        field(10354; sr_TotalIncentiveAmount; Decimal)
        {


            Description = '';
            Caption = 'Total Incentive Amount';
        }
        field(10355; sr_totalincentiveamount_Base; Decimal)
        {

            Description = 'Value of the Total Incentive Amount in base currency.';
            Caption = 'Total Incentive Amount (Base)';
        }
        field(10356; sr_Incentivesoffered; Option)
        {

            Description = '';
            Caption = 'Incentives offered';
            InitValue = " ";
            OptionMembers = " ","RateDiscount(reductionOfWeeklyRentRate)","RentConcession(FreeRentWeeks)",ProductCredit,DesignCredit,Other;

        }
        field(10358; sr_ReferralCredit; Option)
        {

            Description = '';
            Caption = 'Referral Credit';
            InitValue = " ";
            OptionMembers = " ",CreditAmountToExistingLicensee,CreditAmountToNewLicensee;

        }
        field(10360; sr_ReferralCreditAmount; Decimal)
        {

            Description = '';
            Caption = 'Referral Credit Amount';
        }
        field(10361; sr_referralcreditamount_Base; Decimal)
        {

            Description = 'Value of the Referral Credit Amount in base currency.';
            Caption = 'Referral Credit Amount (Base)';
        }
        // field(10362; sr_StudioModificationsToBePerformed; Boolean)
        // {
        // 
        // Description = '';
        // Caption = 'Studio Modifications To Be Performed?';
        // }
        // field(10364; sr_DetailedDescriptionofStudioModifications; BLOB)
        // {
        // 
        // Description = '';
        // Caption = 'Detailed Description of Studio Modifications';
        // Subtype = Memo;
        // }
        // field(10365; sr_ProspectwantstobeonExternalWaitList; Boolean)
        // {
        // 
        // Description = '';
        // Caption = 'Prospect wants to be on External Wait List';
        // }
        field(10373; sr_IfOtherdescribe; BLOB)
        {

            Description = '';
            Caption = 'If Other, describe';
            Subtype = Memo;
        }
        // field(10376; sr_DateofFirstCorrespondencewithProspectLead; Date)
        // {
        //     Description = '';
        //     Caption = 'Date of First Correspondence with Prospect Lead';
        // }
        // field(10379; sr_StudioSizesInterestedInWaitingList; Option)
        // {
        //     Description = '';
        //     Caption = 'Studio Sizes Interested In(Waiting List)';
        //     InitValue = " ";
        //     OptionMembers = " ","1Station(under114Sqft)","UpTo2Stations(115-155Sqft)","UpTo3Stations(156Sqft+)","CustomStudio/StudioCombination";
        // }
        field(10381; sr_SalonLocation; GUID)
        {
            Description = '';
            Caption = 'Salon Location';
            //TableRelation = "CDS sr_Building".sr_BuildingId;
        }
        // field(10386; sr_FrequencySalaryHourlyCompensation; Option)
        // {
        //     Description = '';
        //     Caption = 'Frequency(Salary/Hourly Compensation)';
        //     InitValue = " ";
        //     OptionMembers = " ",Hour,Day,Week,Month;
        // }
        // field(10394; sr_AverageServiceIncomeperweekLowest; Decimal)
        // {
        //     Description = '';
        //     Caption = 'Average Service Income per week (Lowest)';
        // }
        // field(10395; sr_averageserviceincomeperweeklowest_Base; Decimal)
        // {
        //     Description = 'Value of the Average Service Income per week (Lowest) in base currency.';
        //     Caption = 'Average Service Income per week (Lowest) (Base)';
        // }
        // field(10396; sr_AverageServiceIncomeperweekHighest; Decimal)
        // {
        //     Description = '';
        //     Caption = 'Average Service Income per week (Highest)';
        // }
        // field(10397; sr_averageserviceincomeperweekhighest_Base; Decimal)
        // {
        //     Description = 'Value of the Average Service Income per week (Highest) in base currency.';
        //     Caption = 'Average Service Income per week (Highest) (Base)';
        // }
        // field(10398; sr_MinimumnumberofClientsservicedperweek; Integer)
        // {
        //     Description = '';
        //     Caption = 'Minimum number of Clients serviced per week';
        // }
        // field(10399; sr_MaximumnumberofClientsservicedperweek; Integer)
        // {
        //     Description = '';
        //     Caption = 'Maximum number of Clients serviced per week';
        // }
        field(10400; sr_TotalWeeklyIncomeLowest; Decimal)
        {
            Description = '';
            Caption = 'Total Weekly Income (Lowest)';
        }
        // field(10401; sr_totalweeklyincomelowest_Base; Decimal)
        // {
        //     Description = 'Value of the Total Weekly Income (Lowest) in base currency.';
        //     Caption = 'Total Weekly Income (Lowest) (Base)';
        // }
        field(10402; sr_TotalWeeklyIncomeHighest; Decimal)
        {
            Description = '';
            Caption = 'Total Weekly Income (Highest)';
        }
        // field(10403; sr_totalweeklyincomehighest_Base; Decimal)
        // {
        //     Description = 'Value of the Total Weekly Income (Highest) in base currency.';
        //     Caption = 'Total Weekly Income (Highest) (Base)';
        // }
        field(10404; sr_Profession_prospect; Text[1000])
        {
            Description = '';
            Caption = 'Profession';
        }
        field(10405; sr_ProductBrandRetail; Text[1000])
        {
            Description = '';
            Caption = 'Product Brand (Retail)';
        }
        field(10406; sr_ProductBrandsProfessional; Text[1000])
        {
            Description = '';
            Caption = 'Product Brands (Professional)';
        }
        field(10407; sr_docusignintegrationstatus; Option)
        {
            Description = '';
            Caption = 'Docusign Integration Status';
            InitValue = Draft;
            OptionMembers = Draft,ReadyToSend,ReadyToReSend,PendingSend,Sent,ErrorWhileSending,Completed;
        }
        field(10409; sr_SubBrands; Text[1000])
        {
            Description = '';
            Caption = 'Sub-Brands';
        }
        field(10410; sr_SkinCare; Text[1000])
        {
            Description = '';
            Caption = 'SkinCare';
        }
        field(10411; sr_StudiosInterestedIn_lookup; Text[1000])
        {
            Description = '';
            Caption = 'Studios Interested In';
        }
        field(10412; sr_ReferrerStudio; GUID)
        {
            Description = '';
            Caption = 'Referrer Studio';
            //TableRelation = "CDS sr_Studio".sr_StudioId;
        }
        field(10416; sr_ReferrerLocation; GUID)
        {
            Description = '';
            Caption = 'Referrer Location';
            //TableRelation = "CDS sr_Building".sr_BuildingId;
        }
        field(10418; sr_have_partner; Boolean)
        {
            Description = 'Do you have a partner ?';
            Caption = 'Do you have a partner?';
        }
        // field(10420; sr_holddeposittransferrequested; Boolean)
        // {
        // Description = '';
        // Caption = 'Hold Deposit Transfer Requested?';
        // }
        field(10422; sr_transferredstudio; Text[500])
        {
            Description = '';
            Caption = 'Transferred Studio #';
        }
        field(10423; sr_newdepositamount; Decimal)
        {
            Description = '';
            Caption = 'New Deposit Amount $';
        }
        field(10424; sr_newdepositamount_Base; Decimal)
        {
            Description = 'Value of the New Deposit Amount $ in base currency.';
            Caption = 'New Deposit Amount $ (Base)';
        }
        field(10425; sr_QuantityHairstylistStation; Integer)
        {
            Description = '';
            Caption = 'Quantity(Hairstylist Station)';
        }
        // field(10426; sr_QuantityBarberStationRecliningChair; Integer)
        // {
        // Description = '';
        // Caption = 'Quantity (Barber Station Reclining Chair)';
        // }
        field(10427; sr_QuantityMassageBedTable; Integer)
        {
            Description = '';
            Caption = 'Quantity (Massage Bed/Table)';
        }
        // field(10428; sr_QuantityEstheticRecliningChair; Integer)
        // {
        // Description = '';
        // Caption = 'Quantity (Esthetic Reclining Chair)';
        // }
        field(10429; sr_QuantityEstheticReclinerBed; Integer)
        {
            Description = '';
            Caption = 'Quantity (Esthetic Recliner Bed)';
        }
        // field(10430; sr_QuantityManicureTableStation; Integer)
        // {
        // Description = '';
        // Caption = 'Quantity (Manicure Table/Station)';
        // }
        // field(10431; sr_QuantityPedicureChairFootBowl; Integer)
        // {
        // Description = '';
        // Caption = 'Quantity (Pedicure Chair + Foot Bowl)';
        // }
        field(10432; sr_QuantityOther; Integer)
        {
            Description = '';
            Caption = 'Quantity (Other)';
        }
        field(10441; sr_docusigntemplatetype; Option)
        {
            Description = '';
            Caption = '(Deprecated)Docusign Template Type';
            InitValue = " ";
            OptionMembers = " ","SendHoldDeposit-InPerson","SendHoldDeposit-Remote";
        }
        field(10443; sr_FollowUpSequence; Integer)
        {
            Description = '';
            Caption = 'Follow Up Sequence';
        }
        field(10444; sr_Location; Text[2048])
        {
            Description = '';
            Caption = 'Location';
        }
        field(10445; sr_ProspectStatus; Option)
        {

            Description = '';
            Caption = 'Prospect Status';
            InitValue = " ";
            OptionMembers = " ",ProspectGenerated,Inquiry,TourScheduled,TourCompleted,TourRescheduled,TourCanceled,ApplicationFormSent,ApplicationFormFilled,HoldDepositLinkSent,HoldDepositReceived,NotInterested,PostTourSchedule,ProspectConverted;

        }
        field(10447; sr_docusigntemplatetype_global; Option)
        {
            Description = '';
            Caption = 'Document Template Type';
            InitValue = " ";
            OptionMembers = " ","DocuSign-InPreson","DocuSign-Remote","Docusign-Resend";
        }
        field(10449; sr_blow_dryers; Boolean)
        {
            Description = 'Blow Dryers';
            Caption = 'Blow Dryers';
        }
        field(10451; sr_blow_dryers_quantity; Integer)
        {
            Description = 'Blow Dryers Quantity';
            Caption = 'Blow Dryers Quantity';
        }
        field(10452; sr_flat_irons_curling_irons; Boolean)
        {
            Description = 'Flat Irons/Curling Irons';
            Caption = 'Flat Irons/Curling Irons';
        }
        // field(10454; sr_flat_irons_curling_irons_quantity; Integer)
        // {
        // Description = 'Flat Irons/Curling Irons Quantity';
        // Caption = 'Flat Irons/Curling Irons Quantity';
        // }
        field(10455; sr_hood_dryers; Boolean)
        {
            Description = 'Hood Dryers';
            Caption = 'Hood Dryers';
        }
        field(10457; sr_hood_dryers_quantity; Integer)
        {
            Description = 'Hood Dryers Quantity';
            Caption = 'Hood Dryers Quantity';
        }
        field(10458; sr_wall_mounted_hair_dryers; Boolean)
        {
            Description = 'Wall Mounted Hair Dryers';
            Caption = 'Wall Mounted Hair Dryers';
        }
        //field(10461; sr_wall_mounted_hair_dryers_quantity; Integer)
        //{
        //    Description = 'Wall Mounted Hair Dryers Quantity';
        //    Caption = 'Wall Mounted Hair Dryers Quantity';
        //}
        // field(10462; sr_heat_lamp_processors_steamers; Boolean)
        // {
        // Description = 'Heat Lamp Processors/Steamers';
        // Caption = 'Heat Lamp Processors/Steamers';
        // }
        //field(10464; sr_heat_lamp_processors_steamers_quantity; Integer)
        //{
        //    Description = 'Heat Lamp Processors/Steamers Quantity';
        //    Caption = 'Heat Lamp Processors/Steamers Quantity';
        //}
        field(10465; sr_stove_oven_for_hot_irons; Boolean)
        {
            Description = 'Stove (Oven for Hot Irons)';
            Caption = 'Stove (Oven for Hot Irons)';
        }
        field(10467; sr_stoveovenironquantity; Integer)
        {

            Description = 'Stove (Oven for Hot Irons) Quantity';
            Caption = 'Stove (Oven for Hot Irons) Quantity';
        }
        field(10468; sr_air_purifiers; Boolean)
        {

            Description = 'Air Purifiers';
            Caption = 'Air Purifiers';
        }
        field(10470; sr_air_purifiers_quantity; Integer)
        {

            Description = 'Air Purifiers Quantity';
            Caption = 'Air Purifiers Quantity';
        }
        field(10471; sr_pedicuregelectricalplumbing; Boolean)
        {

            Description = 'Pedicure Chairs needing electrical/Plumbing points';
            Caption = 'Pedicure Chairs needing electrical/Plumbing points';
        }
        field(10473; sr_pedicurechairsneedingQty; Integer)
        {

            Description = 'Pedicure Chairs needing electrical/Plumbing points Quantity';
            Caption = 'Pedicure Chairs needing elec/Plumbing-Quantity';
        }
        field(10474; sr_facial_steamers; Boolean)
        {

            Description = 'Facial Steamers';
            Caption = 'Facial Steamers';
        }
        field(10476; sr_facial_steamers_quantity; Integer)
        {


            Description = 'Facial Steamers Quantity';
            Caption = 'Facial Steamers Quantity';
        }
        field(10477; sr_facial_machines; Boolean)
        {

            Description = 'Facial Machines';
            Caption = 'Facial Machines';
        }
        field(10479; sr_facial_machines_quantity; Integer)
        {

            Description = 'Facial Machines Quantity';
            Caption = 'Facial Machines Quantity';
        }
        field(10480; sr_wax_pots; Boolean)
        {

            Description = 'Wax Pots';
            Caption = 'Wax Pots';
        }
        field(10482; sr_others; Boolean)
        {

            Description = 'Other (Please indicate)';
            Caption = 'Other (Please indicate)';
        }
        field(10484; sr_other_quantity; Integer)
        {

            Description = 'Quantity (Others)';
            Caption = 'Quantity (Others)';
        }
        field(10485; sr_doyouoffercurlstraight; Boolean)
        {

            Description = 'Do you offer Chemical Straightening/Curling Services? (i.e. Keratin, Brazilian Blowout, Japanese Straightening, Perm, etc.)';
            Caption = 'Do you offer Chemical Straightening/Curling Servic';
        }
        field(10487; sr_Ifyeshowoften; Option)
        {

            Description = 'If yes, how often?';
            Caption = 'If yes, how often?';
            InitValue = " ";
            OptionMembers = " ",Daily,Weekly,"Bi-Weekly",Monthly,Quarterly,Every6Months,Yearly;

        }
        field(10489; sr_wax_pots_quantity; Integer)
        {

            Description = 'Wax Pots Quantity';
            Caption = 'Wax Pots Quantity';
        }
        field(10490; sr_cloneid; Text[100])
        {

            Description = '';
            Caption = 'CloneID';
        }
        field(10491; sr_pleasespecify; Text[100])
        {

            Description = '';
            Caption = 'Please Specify';
        }
        field(10492; sr_NameofSalonWorkSalaryHourly; Text[100])
        {
            Description = '';
            Caption = 'Name of Salon/Workplace';
        }
        field(10495; sr_DateIssued; Date)
        {

            Description = '';
            Caption = 'Date Issued';
        }
        field(10496; sr_GraduatingSchoolName; Text[100])
        {


            Description = '';
            Caption = 'Graduating School Name';
        }
        field(10497; sr_DateofGraduation; Date)
        {

            Description = '';
            Caption = 'Date of Graduation';
        }
        field(10498; sr_SchoolCIty; Text[100])
        {

            Description = '';
            Caption = 'School CIty';
        }
        field(10501; sr_pleasepecifysubbrand; Text[100])
        {

            Description = '';
            Caption = 'Please Specify';
        }
        // field(10502; sr_PleaseSpecifyProductBrandprofessional; Text[100])
        // {

        //     Description = '';
        //     Caption = 'Please Specify Product Brands (Professional)';
        // }
        field(10503; sr_pleasespecifyskincare; Text[100])
        {

            Description = '';
            Caption = 'Please Specify Skin Care';
        }
        field(10504; sr_iscloned; Boolean)
        {

            Description = '';
            Caption = 'Is Cloned?';
        }
        field(10506; sr_pleasespecifysubbrands; Text[100])
        {

            Description = 'Please Specify (Sub- Brands)';
            Caption = 'Please Specify (Sub- Brands)';
        }
        field(10507; sr_docusign_resendtime; Datetime)
        {

            Description = '';
            Caption = 'Last Docusign Resend Time';
        }
        field(10508; sr_SMSConsentDenied; Boolean)
        {

            Description = '';
            Caption = 'SMS Consent Denied';
        }
    }
    keys
    {
        key(PK; LeadId)
        {
            Clustered = true;
        }
        key(Name; FullName)
        {
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; FullName)
        {
        }
    }
}