//SRBC-266 - 20250210 - NU - Payment Plan
//SRBC-409 - 20250826 - NU - Added a new field ID (55) from CRM to Dataverse table.
//                         - if sr_typeofpaymentplan::E-Payment then only created E-Pay Schedules from Agreement Payment Plan.
table 50095 "CDS sr_AgreementPaymentPlan"
{
    ExternalName = 'sr_agreementpaymentplan';
    TableType = CDS;
    Description = '';

    fields
    {
        field(1; sr_AgreementPaymentPlanId; GUID)
        {
            ExternalName = 'sr_agreementpaymentplanid';
            ExternalType = 'Uniqueidentifier';
            ExternalAccess = Insert;
            Description = 'Unique identifier for entity instances';
            Caption = 'Agreement Payment Plan';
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
            Description = 'Status of the Agreement Payment Plan';
            Caption = 'Status';
            InitValue = " ";
            OptionMembers = " ",Active,Inactive;
            OptionOrdinalValues = -1, 0, 1;
        }
        field(27; statuscode; Option)
        {
            ExternalName = 'statuscode';
            ExternalType = 'Status';
            Description = 'Reason for the status of the Agreement Payment Plan';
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
        field(34; sr_EnvelopID; Text[850])
        {
            ExternalName = 'sr_envelopid';
            ExternalType = 'String';
            Description = '';
            Caption = 'EnvelopID';
        }
        field(35; sr_WeeklyAdditionalPaymentAmount; Decimal)
        {
            ExternalName = 'sr_weeklyadditionalpaymentamount';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Weekly Additional Payment Amount:';
        }
        field(36; TransactionCurrencyId; GUID)
        {
            ExternalName = 'transactioncurrencyid';
            ExternalType = 'Lookup';
            Description = 'Unique identifier of the currency associated with the entity.';
            Caption = 'Currency';
            TableRelation = "CRM Transactioncurrency".TransactionCurrencyId;
        }
        field(38; ExchangeRate; Decimal)
        {
            ExternalName = 'exchangerate';
            ExternalType = 'Decimal';
            ExternalAccess = Read;
            Description = 'Exchange rate for the currency associated with the entity with respect to the base currency.';
            Caption = 'Exchange Rate';
        }
        field(39; sr_weeklyadditionalpaymentamount_Base; Decimal)
        {
            ExternalName = 'sr_weeklyadditionalpaymentamount_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Weekly Additional Payment Amount: in base currency.';
            Caption = 'Weekly Additional Payment Amount: (Base)';
        }
        field(40; sr_TotalWeeklyPaymentAmount; Decimal)
        {
            ExternalName = 'sr_totalweeklypaymentamount';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Total Weekly Payment Amount';
        }
        field(41; sr_totalweeklypaymentamount_Base; Decimal)
        {
            ExternalName = 'sr_totalweeklypaymentamount_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Total Weekly Payment Amount in base currency.';
            Caption = 'Total Weekly Payment Amount (Base)';
        }
        field(42; sr_PlanStartDate; Date)
        {
            ExternalName = 'sr_planstartdate';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Plan Start Date';
        }
        field(43; sr_EstimatedPlanCompletionDate; Date)
        {
            ExternalName = 'sr_estimatedplancompletiondate';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Estimated Plan Completion Date';
        }
        field(44; sr_LicenseeThirdPartyEnteringPaymentPlan; GUID)
        {
            ExternalName = 'sr_licenseethirdpartyenteringpaymentplan';
            ExternalType = 'Lookup';
            Description = '';
            Caption = ' Licensee / Third Party Entering Payment Plan';
            TableRelation = "CRM Contact".ContactId;
        }
        field(47; sr_PaymentPlanStatus; Option)
        {
            ExternalName = 'sr_paymentplanstatus';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Payment Plan Status';
            InitValue = Sent;
            OptionMembers = Draft,ReadyToSend,ReadyToReSend,PendingSend,Sent,ErrorWhileSending,Completed,Voided,Delete,Decline,Resend,Sent1;
            OptionOrdinalValues = 874900000, 874900001, 874900002, 874900003, 874900004, 874900005, 874900006, 468690001, 468690002, 468690003, 468690004, 468690005;
        }
        field(49; sr_Agreement; GUID)
        {
            ExternalName = 'sr_agreement';
            ExternalType = 'Lookup';
            Description = '';
            Caption = 'Agreement';
            TableRelation = "CDS sr_agreement".sr_agreementId;
        }
        //SRBC-409 Start
        field(55; sr_typeofpaymentplan; Option)
        {
            ExternalName = 'sr_typeofpaymentplan';
            ExternalType = 'Picklist';
            Description = 'option set for payment plan type';
            Caption = 'Payment Plan Type';
            InitValue = " ";
            OptionMembers = " ",PhysicalPayment,"E-Payment";
            OptionOrdinalValues = -1, 468690000, 468690001;
        }
        //SRBC-409 End
    }
    keys
    {
        key(PK; sr_AgreementPaymentPlanId)
        {
            Clustered = true;
        }
        key(Name; sr_EnvelopID)
        {
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; sr_EnvelopID)
        {
        }
    }
}