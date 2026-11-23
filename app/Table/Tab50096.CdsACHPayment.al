//SRBC-473 - 28012026 - SY - Created field "Payment For"
//         - 29042026 - AM - Created field "Payment For Id"
table 50096 "CDS sr_achpayment"
{
    ExternalName = 'sr_achpayment';
    TableType = CDS;
    Description = '';

    fields
    {
        field(1; sr_achpaymentId; GUID)
        {
            ExternalName = 'sr_achpaymentid';
            ExternalType = 'Uniqueidentifier';
            ExternalAccess = Insert;
            Description = 'Unique identifier for entity instances';
            Caption = 'ACH payment';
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
            Description = 'Status of the ACH payment';
            Caption = 'Status';
            InitValue = " ";
            OptionMembers = " ",Active,Inactive;
            OptionOrdinalValues = -1, 0, 1;
        }
        field(27; statuscode; Option)
        {
            ExternalName = 'statuscode';
            ExternalType = 'Status';
            Description = 'Reason for the status of the ACH payment';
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
        field(34; sr_Name; Text[100])
        {
            ExternalName = 'sr_name';
            ExternalType = 'String';
            Description = '';
            Caption = 'ACH Payments';
        }
        field(37; sr_BankAccount; GUID)
        {
            ExternalName = 'sr_bankaccount';
            ExternalType = 'Lookup';
            Description = '';
            Caption = 'Bank Account';
            TableRelation = "CDS sr_bankingaccountinfo".sr_bankingaccountinfoId;
        }
        field(39; sr_Agreement; GUID)
        {
            ExternalName = 'sr_agreement';
            ExternalType = 'Lookup';
            Description = '';
            Caption = 'Agreement';
            TableRelation = "CDS sr_agreement".sr_agreementId;
        }
        field(41; sr_Licensee; GUID)
        {
            ExternalName = 'sr_licensee';
            ExternalType = 'Lookup';
            Description = '';
            Caption = 'Licensee';
            TableRelation = "CRM Contact".ContactId;
        }
        field(44; sr_AuthorizedEPaymentAmount; Decimal)
        {
            ExternalName = 'sr_authorizedepaymentamount';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Authorized E-Payment Amount';
        }
        field(45; TransactionCurrencyId; GUID)
        {
            ExternalName = 'transactioncurrencyid';
            ExternalType = 'Lookup';
            Description = 'Unique identifier of the currency associated with the entity.';
            Caption = 'Currency';
            TableRelation = "CRM Transactioncurrency".TransactionCurrencyId;
        }
        field(47; ExchangeRate; Decimal)
        {
            ExternalName = 'exchangerate';
            ExternalType = 'Decimal';
            ExternalAccess = Read;
            Description = 'Exchange rate for the currency associated with the entity with respect to the base currency.';
            Caption = 'Exchange Rate';
        }
        field(48; sr_authorizedepaymentamount_Base; Decimal)
        {
            ExternalName = 'sr_authorizedepaymentamount_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Authorized E-Payment Amount in base currency.';
            Caption = 'Authorized E-Payment Amount (Base)';
        }
        field(51; sr_AuthorizedEPaymentFrequencyMain; Option)
        {
            ExternalName = 'sr_authorizedepaymentfrequencymain';
            ExternalType = 'Picklist';
            Description = 'Authorized E-Payment Frequency';
            Caption = 'Authorized E-Payment Frequency';
            InitValue = " ";
            OptionMembers = " ",Weekly,Monthly,Other,Quarterly,Yearly;
            OptionOrdinalValues = -1, 468690000, 468690001, 468690002, 468690003, 468690004;
        }
        field(53; sr_FrequencyOther; Text[100])
        {
            ExternalName = 'sr_frequencyother';
            ExternalType = 'String';
            Description = '';
            Caption = 'Frequency Other';
        }
        field(54; sr_authorizedepaymentstartdate; Datetime)
        {
            ExternalName = 'sr_authorizedepaymentstartdate';
            ExternalType = 'DateTime';
            Description = 'Authorized E-Payment Start Date';
            Caption = 'Authorized E-Payment Start Date';
        }
        //SRBC-473 START 28012026
        //SRBC-473 AM 29042026 Start
        // field(55; "sr_PaymentFor"; Option)
        // {
        //     DataClassification = ToBeClassified;
        //     OptionMembers = " ","License Fee - Payment","Payment Plan";
        // }
        //SRBC-473 END 28012026
        field(55; sr_PaymentFor; GUID)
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
        key(PK; sr_achpaymentId)
        {
            Clustered = true;
        }
        key(Name; sr_Name)
        {
        }
    }
    fieldgroups
    {
        fieldgroup(DropDown; sr_Name)
        {
        }
    }
}