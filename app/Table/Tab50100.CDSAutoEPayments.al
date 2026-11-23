//SRBC-349 - SY - 16062025 - Added tablerelation in field(36; sr_agreementid; GUID), field(69; sr_payorlicenseeid; GUID), field(148; sr_newpayorlicenseeid; GUID)
//SRBC-421 - SY - 03092025 - Did changes in field - sr_WeekDays
//SRBC-473 - 28012026 - SY - Created field "Payment For"
//         - 29042026 - AM - Did changes in the field data type of Payment for 
table 50100 "CDS sr_autoepayment"
{
    ExternalName = 'sr_autoepayment';
    TableType = CDS;
    Description = 'Auto E-Payment';
    DrillDownPageId = "Epayment Dataverse";
    LookupPageId = "Epayment Dataverse";

    fields
    {
        field(1; sr_autoepaymentId; GUID)
        {
            ExternalName = 'sr_autoepaymentid';
            ExternalType = 'Uniqueidentifier';
            ExternalAccess = Insert;
            Description = 'Unique identifier for entity instances';
            Caption = 'Auto E-Payment';
        }
        field(2; CreatedOn; Datetime)
        {
            ExternalName = 'createdon';
            ExternalType = 'DateTime';
            ExternalAccess = Read;
            Description = 'Date and time when the record was created.';
            Caption = 'Created On';
        }
        field(3; CreatedBy; GUID)
        {
            ExternalName = 'createdby';
            ExternalType = 'Lookup';
            ExternalAccess = Read;
            Description = 'Unique identifier of the user who created the record.';
            Caption = 'Created By';
            TableRelation = "CRM Systemuser".SystemUserId;
        }
        field(4; ModifiedOn; Datetime)
        {
            ExternalName = 'modifiedon';
            ExternalType = 'DateTime';
            ExternalAccess = Read;
            Description = 'Date and time when the record was modified.';
            Caption = 'Modified On';
        }
        field(5; ModifiedBy; GUID)
        {
            ExternalName = 'modifiedby';
            ExternalType = 'Lookup';
            ExternalAccess = Read;
            Description = 'Unique identifier of the user who modified the record.';
            Caption = 'Modified By';
            TableRelation = "CRM Systemuser".SystemUserId;
        }
        field(6; CreatedOnBehalfBy; GUID)
        {
            ExternalName = 'createdonbehalfby';
            ExternalType = 'Lookup';
            ExternalAccess = Read;
            Description = 'Unique identifier of the delegate user who created the record.';
            Caption = 'Created By (Delegate)';
            TableRelation = "CRM Systemuser".SystemUserId;
        }
        field(7; ModifiedOnBehalfBy; GUID)
        {
            ExternalName = 'modifiedonbehalfby';
            ExternalType = 'Lookup';
            ExternalAccess = Read;
            Description = 'Unique identifier of the delegate user who modified the record.';
            Caption = 'Modified By (Delegate)';
            TableRelation = "CRM Systemuser".SystemUserId;
        }
        field(16; OwnerId; GUID)
        {
            ExternalName = 'ownerid';
            ExternalType = 'Owner';
            Description = 'Owner Id';
            Caption = 'Owner';
        }
        field(21; OwningBusinessUnit; GUID)
        {
            ExternalName = 'owningbusinessunit';
            ExternalType = 'Lookup';
            ExternalAccess = Read;
            Description = 'Unique identifier for the business unit that owns the record';
            Caption = 'Owning Business Unit';
            TableRelation = "CRM Businessunit".BusinessUnitId;
        }
        field(22; OwningUser; GUID)
        {
            ExternalName = 'owninguser';
            ExternalType = 'Lookup';
            ExternalAccess = Read;
            Description = 'Unique identifier for the user that owns the record.';
            Caption = 'Owning User';
            TableRelation = "CRM Systemuser".SystemUserId;
        }
        field(23; OwningTeam; GUID)
        {
            ExternalName = 'owningteam';
            ExternalType = 'Lookup';
            ExternalAccess = Read;
            Description = 'Unique identifier for the team that owns the record.';
            Caption = 'Owning Team';
            TableRelation = "CRM Team".TeamId;
        }
        field(25; statecode; Option)
        {
            ExternalName = 'statecode';
            ExternalType = 'State';
            ExternalAccess = Modify;
            Description = 'Status of the Auto E-Payment';
            Caption = 'Status';
            InitValue = " ";
            OptionMembers = " ",Active,Inactive;
            OptionOrdinalValues = -1, 0, 1;
        }
        field(27; statuscode; Option)
        {
            ExternalName = 'statuscode';
            ExternalType = 'Status';
            Description = 'Reason for the status of the Auto E-Payment';
            Caption = 'Status Reason';
            InitValue = " ";
            OptionMembers = " ",Active,Inactive;
            OptionOrdinalValues = -1, 1, 2;
        }
        field(29; VersionNumber; BigInteger)
        {
            ExternalName = 'versionnumber';
            ExternalType = 'BigInt';
            ExternalAccess = Read;
            Description = 'Version Number';
            Caption = 'Version Number';
        }
        field(30; ImportSequenceNumber; Integer)
        {
            ExternalName = 'importsequencenumber';
            ExternalType = 'Integer';
            ExternalAccess = Insert;
            Description = 'Sequence number of the import that created this record.';
            Caption = 'Import Sequence Number';
        }
        field(31; OverriddenCreatedOn; Date)
        {
            ExternalName = 'overriddencreatedon';
            ExternalType = 'DateTime';
            ExternalAccess = Insert;
            Description = 'Date and time that the record was migrated.';
            Caption = 'Record Created On';
        }
        field(32; TimeZoneRuleVersionNumber; Integer)
        {
            ExternalName = 'timezoneruleversionnumber';
            ExternalType = 'Integer';
            Description = 'For internal use only.';
            Caption = 'Time Zone Rule Version Number';
        }
        field(33; UTCConversionTimeZoneCode; Integer)
        {
            ExternalName = 'utcconversiontimezonecode';
            ExternalType = 'Integer';
            Description = 'Time zone code that was in use when the record was created.';
            Caption = 'UTC Conversion Time Zone Code';
        }
        field(34; sr_name; Text[100])
        {
            ExternalName = 'sr_name';
            ExternalType = 'String';
            Description = 'The name of the custom entity.';
            Caption = 'Auto E-Payment Name';
        }
        field(35; sr_accountid; GUID)
        {
            ExternalName = 'sr_accountid';
            ExternalType = 'Lookup';
            Description = '';
            Caption = 'Account';
            TableRelation = "CDS sr_bankingaccountinfo".sr_bankingaccountinfoId;
        }
        field(36; sr_agreementid; GUID)
        {
            ExternalName = 'sr_agreementid';
            ExternalType = 'Lookup';
            Description = '';
            Caption = 'Agreement';
            TableRelation = "CDS sr_agreement".sr_agreementId;//SRBC-349
        }
        field(37; sr_amount; Decimal)
        {
            ExternalName = 'sr_amount';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Amount';
        }
        field(38; TransactionCurrencyId; GUID)
        {
            ExternalName = 'transactioncurrencyid';
            ExternalType = 'Lookup';
            Description = 'Unique identifier of the currency associated with the entity.';
            Caption = 'Currency';
            TableRelation = "CRM Transactioncurrency".TransactionCurrencyId;
        }
        field(40; ExchangeRate; Decimal)
        {
            ExternalName = 'exchangerate';
            ExternalType = 'Decimal';
            ExternalAccess = Read;
            Description = 'Exchange rate for the currency associated with the entity with respect to the base currency.';
            Caption = 'Exchange Rate';
        }
        field(41; sr_amount_Base; Decimal)
        {
            ExternalName = 'sr_amount_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Amount in base currency.';
            Caption = 'Amount (Base)';
        }
        field(42; sr_description; Text[100])
        {
            ExternalName = 'sr_description';
            ExternalType = 'String';
            Description = '';
            Caption = 'Description';
        }
        field(45; sr_lastposteddate; Date)
        {
            ExternalName = 'sr_lastposteddate';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Last Posted';
        }
        field(46; sr_nextpayment; Date)
        {
            ExternalName = 'sr_nextpayment';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Next Payment';
        }
        field(47; sr_paymentenddate; Date)
        {
            ExternalName = 'sr_paymentenddate';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Payment End Date';
        }
        field(48; sr_paymentstartdate; Date)
        {
            ExternalName = 'sr_paymentstartdate';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Payment Start Date';
        }
        field(51; sr_AccounttoDepositTo; GUID)
        {
            ExternalName = 'sr_accounttodepositto';
            ExternalType = 'Lookup';
            Description = '';
            Caption = '(DO NOT USE) Account to Deposit To';
            TableRelation = "CRM Account".AccountId;
        }
        field(52; sr_agreementfilter; Text[1024])
        {
            ExternalName = 'sr_agreementfilter';
            ExternalType = 'String';
            Description = '';
            Caption = 'License Filter';
        }
        field(53; sr_approvalstatus; Option)
        {
            ExternalName = 'sr_approvalstatus';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Edit Approval Status';
            InitValue = " ";
            OptionMembers = " ",BCApproved,BCRejected,PendingRMApproval,RMApproved,RMRejected;
            OptionOrdinalValues = -1, 468690003, 468690004, 468690000, 468690001, 468690002;
        }
        field(55; sr_BCEntryNo; Integer)
        {
            ExternalName = 'sr_bcentryno';
            ExternalType = 'Integer';
            Description = '';
            Caption = 'BC Entry No';
        }
        field(56; sr_deletestatus; Option)
        {
            ExternalName = 'sr_deletestatus';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Delete Status';
            InitValue = " ";
            OptionMembers = " ",BCApproved,BCRejected,PendingRMApproval,RMApproved,RMRejected;
            OptionOrdinalValues = -1, 468690003, 468690004, 468690000, 468690001, 468690002;
        }
        field(58; sr_IsBCApproved; Boolean)
        {
            ExternalName = 'sr_isbcapproved';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'IsBCApproved';
        }
        field(60; sr_iscrm; Boolean)
        {
            ExternalName = 'sr_iscrm';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'IsCRM';
        }
        field(62; sr_IsScheduleSetting; Boolean)
        {
            ExternalName = 'sr_isschedulesetting';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'IsScheduleSetting';
        }
        field(64; sr_Licensee; Text[2048])
        {
            ExternalName = 'sr_licensee';
            ExternalType = 'String';
            Description = 'Licensee';
            Caption = '(DO NOT USE) Payer';
        }
        field(65; sr_licenseids; Text[2048])
        {
            ExternalName = 'sr_licenseids';
            ExternalType = 'String';
            Description = '';
            Caption = 'License Ids';
        }
        field(66; sr_Notes; Text[100])
        {
            ExternalName = 'sr_notes';
            ExternalType = 'String';
            Description = '';
            Caption = 'Notes';
        }
        field(67; sr_paymentmethod; GUID)
        {
            ExternalName = 'sr_paymentmethod';
            ExternalType = 'Lookup';
            Description = '';
            Caption = 'Payment Method';
            TableRelation = "CDS sr_paymentmethod".sr_paymentmethodId;
        }
        field(68; sr_PaymentReceivedDate; Date)
        {
            ExternalName = 'sr_paymentreceiveddate';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Payment Received Date';
        }
        field(69; sr_payorlicenseeid; GUID)
        {
            ExternalName = 'sr_payorlicenseeid';
            ExternalType = 'Lookup';
            Description = '';
            Caption = 'Payor/Licensee';
            TableRelation = "CRM Contact".ContactId;//SRBC-349
        }
        field(70; sr_Reciept; Text[100])
        {
            ExternalName = 'sr_reciept';
            ExternalType = 'String';
            Description = '';
            Caption = 'Reciept #';
        }
        field(71; sr_Reference; Text[35])
        {
            ExternalName = 'sr_reference';
            ExternalType = 'String';
            Description = '';
            Caption = 'Reference';
        }
        field(72; sr_salonid; GUID)
        {
            ExternalName = 'sr_salonid';
            ExternalType = 'Lookup';
            Description = '';
            Caption = 'Account to Deposit To';
            TableRelation = "CDS sr_Building".sr_BuildingId;
        }
        field(73; sr_salonlocationid; Text[255])
        {
            ExternalName = 'sr_salonlocationid';
            ExternalType = 'String';
            Description = '';
            Caption = 'Salon';
        }
        field(74; sr_SenttoBC; Boolean)
        {
            ExternalName = 'sr_senttobc';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Sent to BC';
        }
        field(76; sr_Type; Option)
        {
            ExternalName = 'sr_type';
            ExternalType = 'Picklist';
            Description = 'Transaction Type';
            Caption = 'Type';
            InitValue = Payment;
            OptionMembers = Charge,Payment,Discount,ReturnedPayment,ReturnedFee;
            OptionOrdinalValues = 742440000, 742440001, 742440002, 742440003, 742440004;
        }
        field(84; sr_SendMailNow; Boolean)
        {
            ExternalName = 'sr_sendmailnow';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Send Mail Now';
        }
        field(86; sr_ChargeEndDate; Date)
        {
            ExternalName = 'sr_chargeenddate';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Payment End Date';
        }
        field(87; sr_ChargeStartDate; Date)
        {
            ExternalName = 'sr_chargestartdate';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Payment Start Date';
        }
        field(88; sr_ConvenienceFee; Decimal)
        {
            ExternalName = 'sr_conveniencefee';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Convenience Fee';
        }
        field(89; sr_conveniencefee_Base; Decimal)
        {
            ExternalName = 'sr_conveniencefee_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Convenience Fee in base currency.';
            Caption = 'Convenience Fee (Base)';
        }
        field(90; sr_DailyDataTriggerDate; Date)
        {
            ExternalName = 'sr_dailydatatriggerdate';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Daily Data Trigger Date';
        }
        field(91; sr_FrequencyofCharge; Option)
        {
            ExternalName = 'sr_frequencyofcharge';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Frequency of Payment';
            InitValue = Once;
            OptionMembers = Once,Daily,Weekly,Monthly,Quarterly,Yearly;
            OptionOrdinalValues = 468690000, 468690001, 468690002, 468690003, 468690004, 468690005;
        }
        field(93; sr_IsBC; Boolean)
        {
            ExternalName = 'sr_isbc';
            ExternalType = 'Boolean';
            Description = 'Is BC';
            Caption = 'Is BC';
        }
        field(95; sr_isfrequencyonce; Boolean)
        {
            ExternalName = 'sr_isfrequencyonce';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Isfrequencyonce';
        }
        field(97; sr_IsRecurring; Boolean)
        {
            ExternalName = 'sr_isrecurring';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Is Recurring';
        }
        field(100; sr_MonthDay; Option)
        {
            ExternalName = 'sr_monthday';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Month Day';
            InitValue = " ";
            OptionMembers = " ","1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","16","17","18","19","20","21","22","23","24","25","26","27","28","29","30";
            OptionOrdinalValues = -1, 468690000, 468690001, 468690002, 468690003, 468690004, 468690005, 468690006, 468690007, 468690008, 468690009, 468690010, 468690011, 468690012, 468690013, 468690014, 468690015, 468690016, 468690017, 468690018, 468690019, 468690020, 468690021, 468690022, 468690023, 468690024, 468690025, 468690026, 468690027, 468690028, 468690029;
        }
        field(102; sr_MonthlyLastDataInsertDate; Date)
        {
            ExternalName = 'sr_monthlylastdatainsertdate';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Monthly Last Data Insert Date';
        }
        field(103; sr_MonthName; Option)
        {
            ExternalName = 'sr_monthname';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Month Name';
            InitValue = " ";
            OptionMembers = " ",January,February,March,April,May,June,July,August,September,October,November,December;
            OptionOrdinalValues = -1, 468690000, 468690001, 468690002, 468690003, 468690004, 468690005, 468690006, 468690007, 468690008, 468690009, 468690010, 468690011;
        }
        field(105; sr_PaymentAmount; Decimal)
        {
            ExternalName = 'sr_paymentamount';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Payment Amount';
        }
        field(106; sr_paymentamount_Base; Decimal)
        {
            ExternalName = 'sr_paymentamount_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Payment Amount in base currency.';
            Caption = 'Payment Amount (Base)';
        }
        field(107; sr_ProcessingDescription; Text[1000])
        {
            ExternalName = 'sr_processingdescription';
            ExternalType = 'String';
            Description = '';
            Caption = 'Processing Description';
        }
        field(108; sr_ProcessingStatus; Text[10])
        {
            ExternalName = 'sr_processingstatus';
            ExternalType = 'String';
            Description = 'Processing Status - In progress, Success, Fail';
            Caption = 'Processing Status';
        }
        field(109; sr_QuarterlyLastDataInsertDate; Date)
        {
            ExternalName = 'sr_quarterlylastdatainsertdate';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Quarterly Last Data Insert Date';
        }
        field(110; sr_TotalAmount; Decimal)
        {
            ExternalName = 'sr_totalamount';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Total Amount';
        }
        field(111; sr_totalamount_Base; Decimal)
        {
            ExternalName = 'sr_totalamount_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Total Amount in base currency.';
            Caption = 'Total Amount (Base)';
        }
        field(112; sr_WeekDays; Option)
        {
            ExternalName = 'sr_weekdays';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Week Days';
            InitValue = " ";
            // OptionMembers = " ",Monday,Tuesday,Wednesday,Thursday,Friday,Saturday,Sunday;//SRBC-421
            OptionMembers = " ",Sunday,Monday,Tuesday,Wednesday,Thursday,Friday,Saturday;
            OptionOrdinalValues = -1, 468690000, 468690001, 468690002, 468690003, 468690004, 468690005, 468690006;
        }
        field(114; sr_WeeklyLastDataInsertDate; Date)
        {
            ExternalName = 'sr_weeklylastdatainsertdate';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Weekly Last Data Insert Date';
        }
        field(115; sr_YearlyLastDataInsertDate; Date)
        {
            ExternalName = 'sr_yearlylastdatainsertdate';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Yearly Last Data Insert Date';
        }
        field(139; sr_Inactive; Boolean)
        {
            ExternalName = 'sr_inactive';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Inactive';
        }

        field(145; sr_TempLicensee; GUID)
        {
            ExternalName = 'sr_templicensee';
            ExternalType = 'Lookup';
            Description = '';
            Caption = 'Temp Licensee';
            TableRelation = "CRM Contact".ContactId;
        }
        field(148; sr_newpayorlicenseeid; GUID)
        {
            ExternalName = 'sr_newpayorlicenseeid';
            ExternalType = 'Lookup';
            Description = 'sr_newpayorlicenseeid';
            Caption = 'New Payor/Licensee';
            TableRelation = "CRM Contact".ContactId;
        }
        //SRBC-421 Start JSG 15092025
        field(162; sr_dueday; Option)
        {
            ExternalName = 'sr_dueday';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Due Day';
            InitValue = " ";
            OptionMembers = " ",Sunday,Monday,Tuesday,Wednesday,Thursday,Friday,Saturday;
            OptionOrdinalValues = -1, 742440000, 742440001, 742440002, 742440003, 742440004, 742440005, 742440006;
        }
        //SRBC-421 End JSG 15092025
        //SRBC-473 START 28012026
        //SRBC-473 AM Start 2904206
        // field(163; "sr_PaymentFor"; Option)
        // {
        //     DataClassification = ToBeClassified;
        //     OptionMembers = " ","License Fee - Payment","Payment Plan";
        // }

        //SRBC-473 END 28012026
        field(163; sr_PaymentFor; GUID)
        {
            ExternalName = 'sr_paymentfor';
            ExternalType = 'Lookup';
            Description = 'Payment For';
            Caption = 'Payment For';
            TableRelation = "CDS sr_autochargetype".sr_autochargetypeId;
        }
        //SRBC-473 AM 29042026 END
    }
    keys
    {
        key(PK; sr_autoepaymentId)
        {
            Clustered = true;
        }
        key(Name; sr_name)
        {
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; sr_name)
        {
        }
    }
}