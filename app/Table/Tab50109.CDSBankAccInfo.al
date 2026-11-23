//SRBC-432 SY 15042026 Added field in sr_BCCustomerBankAccountCode this table
//SRBC-493 SY 09062026 Added options in fields sr_accounttype,
//SRBC-493 SY Added fields-sr_MandateStatus, sr_StripeMessage, sr_StripeVerificationStatusReason, sr_stripefingerprint, sr_StripeVerificationStatus
table 50109 "CDS sr_bankingaccountinfo"
{
    ExternalName = 'sr_bankingaccountinfo';
    TableType = CDS;
    Description = 'E-PAYMENT / BANKING ACCOUNT INFO';

    fields
    {
        field(1; sr_bankingaccountinfoId; GUID)
        {
            ExternalName = 'sr_bankingaccountinfoid';
            ExternalType = 'Uniqueidentifier';
            ExternalAccess = Insert;
            Description = 'Unique identifier for entity instances';
            Caption = 'Banking Account Info';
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
            Description = 'Status of the Banking Account Info';
            Caption = 'Status';
            InitValue = " ";
            OptionMembers = " ",Active,Inactive;
            OptionOrdinalValues = -1, 0, 1;
        }
        field(27; statuscode; Option)
        {
            ExternalName = 'statuscode';
            ExternalType = 'Status';
            Description = 'Reason for the status of the Banking Account Info';
            Caption = 'Status';
            InitValue = " ";
            OptionMembers = " ","ActiveE-Payments","InactiveE-Payments";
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
        field(34; sr_accountname; Text[500])
        {
            ExternalName = 'sr_accountname';
            ExternalType = 'String';
            Description = 'The name of the Banking Account Info entity.';
            Caption = 'Account Name';
        }
        field(35; sr_accountnickname; Text[200])
        {
            ExternalName = 'sr_accountnickname';
            ExternalType = 'String';
            Description = 'Account Nickname';
            Caption = 'Account Nickname';
        }
        field(36; sr_bankname; Text[500])
        {
            ExternalName = 'sr_bankname';
            ExternalType = 'String';
            Description = 'Bank Name';
            Caption = 'Bank Name';
        }
        field(37; sr_accounttype; Option)
        {
            ExternalName = 'sr_accounttype';
            ExternalType = 'Picklist';
            Description = 'Account Type';
            Caption = 'Account Type';
            InitValue = " ";
            //SRBC-493 Start
            // OptionMembers = " ",Checking,Savings;
            // OptionOrdinalValues = -1, 874900000, 874900001;
            OptionMembers = " ",Checking,Savings,CreditCard;
            OptionOrdinalValues = -1, 874900000, 874900001, 468690001;
            //SRBC-493 End
        }
        field(39; sr_routingnumber; Text[100])
        {
            ExternalName = 'sr_routingnumber';
            ExternalType = 'String';
            Description = 'Routing Number';
            Caption = 'Routing Number';
        }
        field(40; sr_accountnumber; Text[100])
        {
            ExternalName = 'sr_accountnumber';
            ExternalType = 'String';
            Description = 'Account Number';
            Caption = 'Account Number';
        }
        field(41; sr_birthdate; Date)
        {
            ExternalName = 'sr_birthdate';
            ExternalType = 'DateTime';
            Description = 'Birth Date';
            Caption = 'Birth Date';
        }
        field(42; sr_socialsecuritynumber; Text[100])
        {
            ExternalName = 'sr_socialsecuritynumber';
            ExternalType = 'String';
            Description = 'Social Security #';
            Caption = 'Social Security #';
        }
        field(43; sr_drivinglicensenumber; Text[100])
        {
            ExternalName = 'sr_drivinglicensenumber';
            ExternalType = 'String';
            Description = 'Driving License #';
            Caption = 'Driving License #';
        }
        field(44; sr_drivinglicensestateprovince; Text[100])
        {
            ExternalName = 'sr_drivinglicensestateprovince';
            ExternalType = 'String';
            Description = 'Driving License State/Province';
            Caption = 'Driving License State/Province';
        }
        field(45; sr_firstname; Text[100])
        {
            ExternalName = 'sr_firstname';
            ExternalType = 'String';
            Description = 'First Name';
            Caption = 'First Name';
        }
        field(46; sr_lastname; Text[100])
        {
            ExternalName = 'sr_lastname';
            ExternalType = 'String';
            Description = 'Last Name';
            Caption = 'Last Name';
        }
        field(47; sr_phonenumber; Text[100])
        {
            ExternalName = 'sr_phonenumber';
            ExternalType = 'String';
            Description = 'Phone Number';
            Caption = 'Phone Number';
        }
        field(48; sr_billingaddress; BLOB)
        {
            ExternalName = 'sr_billingaddress';
            ExternalType = 'Memo';
            Description = 'Billing Address';
            Caption = 'Billing Address';
            Subtype = Memo;
        }
        field(49; sr_address2; BLOB)
        {
            ExternalName = 'sr_address2';
            ExternalType = 'Memo';
            Description = 'Address 2';
            Caption = 'Address 2';
            Subtype = Memo;
        }
        field(50; sr_city; Text[100])
        {
            ExternalName = 'sr_city';
            ExternalType = 'String';
            Description = 'City';
            Caption = 'City';
        }
        field(51; sr_stateprovince; Text[100])
        {
            ExternalName = 'sr_stateprovince';
            ExternalType = 'String';
            Description = 'State/Province';
            Caption = 'State/Province';
        }
        field(52; sr_zippostalcode; Text[100])
        {
            ExternalName = 'sr_zippostalcode';
            ExternalType = 'String';
            Description = 'Zip/Postal Code';
            Caption = 'Zip/Postal Code';
        }
        field(53; sr_billingemail; Text[200])
        {
            ExternalName = 'sr_billingemail';
            ExternalType = 'String';
            Description = 'Billing Email';
            Caption = 'Billing Email';
        }
        field(54; sr_expirydate; Date)
        {
            ExternalName = 'sr_expirydate';
            ExternalType = 'DateTime';
            Description = 'Expiry Date';
            Caption = 'Expiry Date';
        }
        field(55; sr_salonid; GUID)
        {
            ExternalName = 'sr_salonid';
            ExternalType = 'Lookup';
            Description = 'Salon';
            Caption = 'Salon';
            TableRelation = "CDS sr_Building".sr_BuildingId;
        }
        field(57; sr_studioid; GUID)
        {
            ExternalName = 'sr_studioid';
            ExternalType = 'Lookup';
            Description = 'Studio #';
            Caption = 'Studio';
            TableRelation = "CDS sr_Studio".sr_StudioId;
        }
        field(59; sr_licenseeid; GUID)
        {
            ExternalName = 'sr_licenseeid';
            ExternalType = 'Lookup';
            Description = 'Licensee';
            Caption = 'Licensee';
            TableRelation = "CRM Contact".ContactId;
        }
        field(63; sr_keepitsecret; Boolean)
        {
            ExternalName = 'sr_keepitsecret';
            ExternalType = 'Boolean';
            Description = 'Keep It Secret';
            Caption = 'Keep It Secret';
        }
        field(65; sr_accountnumbermasked; Text[100])
        {
            ExternalName = 'sr_accountnumbermasked';
            ExternalType = 'String';
            Description = 'Account Number (Masked)';
            Caption = 'Account Number (Masked)';
        }
        field(66; sr_authorizedepaymentstartdate; Datetime)
        {
            ExternalName = 'sr_authorizedepaymentstartdate';
            ExternalType = 'DateTime';
            Description = 'Authorized E-Payment Start Date';
            Caption = 'Authorized E-Payment Start Date';
        }
        field(67; sr_authorizedepaymentfrequency; Option)
        {
            ExternalName = 'sr_authorizedepaymentfrequency';
            ExternalType = 'Picklist';
            Description = 'Authorized E-Payment Frequency';
            Caption = 'Authorized E-Payment Frequency';
            InitValue = " ";
            OptionMembers = " ",Weekly,Monthly,Other,Quarterly,Yearly;
            OptionOrdinalValues = -1, 874900000, 874900001, 100000001, 874900002, 874900003;
        }
        field(69; sr_authorizedepaymentamount; Decimal)
        {
            ExternalName = 'sr_authorizedepaymentamount';
            ExternalType = 'Money';
            Description = 'Authorized E-Payment Amount';
            Caption = 'Authorized E-Payment Amount';
        }
        field(70; TransactionCurrencyId; GUID)
        {
            ExternalName = 'transactioncurrencyid';
            ExternalType = 'Lookup';
            Description = 'Unique identifier of the currency associated with the entity.';
            Caption = 'Currency';
            TableRelation = "CRM Transactioncurrency".TransactionCurrencyId;
        }
        field(72; ExchangeRate; Decimal)
        {
            ExternalName = 'exchangerate';
            ExternalType = 'Decimal';
            ExternalAccess = Read;
            Description = 'Exchange rate for the currency associated with the entity with respect to the base currency.';
            Caption = 'Exchange Rate';
        }
        field(73; sr_authorizedepaymentamount_Base; Decimal)
        {
            ExternalName = 'sr_authorizedepaymentamount_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Authorized E-Payment Amount in base currency.';
            Caption = 'Authorized E-Payment Amount (Base)';
        }
        field(75; sr_achlicenseeguid; Text[100])
        {
            ExternalName = 'sr_achlicenseeguid';
            ExternalType = 'String';
            Description = '';
            Caption = 'ACH Licensee Guid';
        }
        field(76; sr_achsalonandpropertymanagerguid; Text[100])
        {
            ExternalName = 'sr_achsalonandpropertymanagerguid';
            ExternalType = 'String';
            Description = '';
            Caption = 'ACH Salon and Property Manager Guid';
        }
        field(77; sr_achdocumentenvelopeid; Text[100])
        {
            ExternalName = 'sr_achdocumentenvelopeid';
            ExternalType = 'String';
            Description = '';
            Caption = 'ACH Document Envelope Id';
        }
        field(78; sr_frequencyother; Text[100])
        {
            ExternalName = 'sr_frequencyother';
            ExternalType = 'String';
            Description = '';
            Caption = 'Frequency Other';
        }
        field(79; sr_currentparticipation; Text[100])
        {
            ExternalName = 'sr_currentparticipation';
            ExternalType = 'String';
            Description = '';
            Caption = 'Current Participation';
        }
        field(80; sr_agreement; GUID)
        {
            ExternalName = 'sr_agreement';
            ExternalType = 'Lookup';
            Description = '';
            Caption = 'Agreement';
            TableRelation = "CDS sr_agreement".sr_agreementId;
        }
        field(82; sr_AccountAddress; Text[1000])
        {
            ExternalName = 'sr_accountaddress';
            ExternalType = 'String';
            Description = '';
            Caption = 'Account Address';
        }
        field(83; sr_achstudio; Text[2000])
        {
            ExternalName = 'sr_achstudio';
            ExternalType = 'String';
            Description = '';
            Caption = 'Studio';
        }
        field(84; sr_StudioNumbersText; Text[500])
        {
            ExternalName = 'sr_studionumberstext';
            ExternalType = 'String';
            Description = 'Studio numbers in text comma separated';
            Caption = 'Studio #';
        }
        field(85; sr_ScheduleRecurringEPaymentRefId; GUID)
        {
            ExternalName = 'sr_schedulerecurringepaymentrefid';
            ExternalType = 'Lookup';
            Description = 'Unique identifier for Schedule Recurring E-Payment associated with Banking Account Info.';
            Caption = 'Schedule Recurring E-Payment Reference';
            //TableRelation = "CDS sr_schedulerecurringepayment".sr_schedulerecurringepaymentId;
        }
        field(87; sr_StripeCustomerId; Text[100])
        {
            ExternalName = 'sr_stripecustomerid';
            ExternalType = 'String';
            Description = '';
            Caption = 'Stripe Customer Id';
        }
        field(88; sr_StripePaymentMethodId; Text[100])
        {
            ExternalName = 'sr_stripepaymentmethodid';
            ExternalType = 'String';
            Description = '';
            Caption = 'Stripe Payment Method Id';
        }
        field(89; sr_StripeSetupIntentId; Text[100])
        {
            ExternalName = 'sr_stripesetupintentid';
            ExternalType = 'String';
            Description = '';
            Caption = 'Stripe Setup Intent Id';
        }
        field(92; sr_BCCustomerBankAccountCode; Text[100])//SRBC-432
        {
            ExternalName = 'sr_bccustomerbankaccountcode';
            ExternalType = 'String';
            Description = '';
            Caption = 'BC Customer Bank Account Code';
        }
        field(93; sr_PaymentType; Option)
        {
            ExternalName = 'sr_paymenttype';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Payment Type';
            InitValue = " ";
            OptionMembers = " ",Card,BankAccount;
            OptionOrdinalValues = -1, 468690000, 468690001;
        }
        field(95; sr_PaymentMethodAddedInStripe; Boolean)
        {
            ExternalName = 'sr_paymentmethodaddedinstripe';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Payment Method Added In Stripe';
        }
        field(97; sr_StripeSecret; Text[100])
        {
            ExternalName = 'sr_stripesecret';
            ExternalType = 'String';
            Description = '';
            Caption = 'Stripe Secret';
        }
        field(98; sr_StripeVerificationStatus; Option)
        {
            ExternalName = 'sr_stripeverificationstatus';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Stripe Verification Status';
            //SRBC-493 Start
            // InitValue = " ";
            // OptionMembers = " ",Verified,NotVerified;
            // OptionOrdinalValues = -1, 468690000, 468690001;
            // InitValue = AwaitingStripeResponse;//SRBC-493 24072026
            OptionMembers = Verified,PendingVerification,Failed,Canceled,Expired,AwaitingStripeResponse;
            OptionOrdinalValues = 468690000, 468690001, 468690002, 468690003, 468690004, 468690005;
            //SRBC-493 End
        }
        field(100; sr_SyncedToBC; Boolean)
        {
            ExternalName = 'sr_syncedtobc';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Synced To BC';
        }
        field(102; sr_OneTimePayment; Boolean)
        {
            ExternalName = 'sr_onetimepayment';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'One Time Payment';
        }
        //SRBC-493 Start
        field(106; sr_stripefingerprint; Text[100])
        {
            ExternalName = 'sr_stripefingerprint';
            ExternalType = 'String';
            Description = '';
            Caption = 'Stripe Fingerprint';
        }
        field(108; sr_StripeVerificationStatusReason; Text[2048])
        {
            ExternalName = 'sr_stripeverificationstatusreason';
            ExternalType = 'String';
            Description = '';
            Caption = 'Status Reason';
        }
        field(109; sr_StripeMessage; Text[2048])
        {
            ExternalName = 'sr_stripemessage';
            ExternalType = 'String';
            Description = '';
            Caption = 'Status Description';
        }
        field(121; sr_MandateStatus; Option)
        {
            ExternalName = 'sr_mandatestatus';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Stripe Account Status';
            InitValue = " ";
            OptionMembers = " ",Active,Inactive,Pending;//SRBC-SRBC-493 
            OptionOrdinalValues = -1, 468690000, 468690001, 468690002;//SRBC-SRBC-493 
        }
        //SRBC-493 End
    }
    keys
    {
        key(PK; sr_bankingaccountinfoId)
        {
            Clustered = true;
        }
        key(Name; sr_accountname)
        {
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; sr_accountname)
        {
        }
    }
}