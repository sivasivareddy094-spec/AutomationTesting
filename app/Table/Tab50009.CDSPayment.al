//SRBC-380 - SY - 11072025 - Did changes in field - sr_DocusignPaymentType
//                         - Added new field - sr_StudioModificationSecurityDeposit
//SRBC-406 - SY - 07082025 - Created field sr_paidontext 
table 50009 "CDS sr_payment"
{
    ExternalName = 'sr_payment';
    TableType = CDS;
    Description = '';
    LookupPageId = "Show CDS Payments";
    DrillDownPageId = "Show CDS Payments";
    fields
    {
        field(1; sr_paymentId; GUID)
        {
            ExternalName = 'sr_paymentid';
            ExternalType = 'Uniqueidentifier';
            ExternalAccess = Insert;
            Description = 'Unique identifier for entity instances';
            Caption = 'Payment';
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
            Description = 'Status of the Payment';
            Caption = 'Status';
            InitValue = " ";
            OptionMembers = " ",Active,Inactive;
            OptionOrdinalValues = -1, 0, 1;
        }
        field(27; statuscode; Option)
        {
            ExternalName = 'statuscode';
            ExternalType = 'Status';
            Description = 'Reason for the status of the Payment';
            Caption = 'Status Reason';
            InitValue = " ";
            OptionMembers = " ",Draft,Paid,Completed,Failed;
            OptionOrdinalValues = -1, 1, 874900001, 2, 874900002;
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
            Description = '';
            Caption = 'name';
        }
        field(35; sr_payment_id; Text[100])
        {
            ExternalName = 'sr_payment_id';
            ExternalType = 'String';
            Description = '';
            Caption = 'Payment ID';
        }
        field(36; sr_amount; Decimal)
        {
            ExternalName = 'sr_amount';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Amount';
        }
        field(37; TransactionCurrencyId; GUID)
        {
            ExternalName = 'transactioncurrencyid';
            ExternalType = 'Lookup';
            Description = 'Unique identifier of the currency associated with the entity.';
            Caption = 'Currency';
            TableRelation = "CRM Transactioncurrency".TransactionCurrencyId;
        }
        field(39; ExchangeRate; Decimal)
        {
            ExternalName = 'exchangerate';
            ExternalType = 'Decimal';
            ExternalAccess = Read;
            Description = 'Exchange rate for the currency associated with the entity with respect to the base currency.';
            Caption = 'Exchange Rate';
        }
        field(40; sr_amount_Base; Decimal)
        {
            ExternalName = 'sr_amount_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Amount in base currency.';
            Caption = 'Amount (Base)';
        }
        field(41; sr_studio; Text[100])
        {
            ExternalName = 'sr_studio';
            ExternalType = 'String';
            Description = '';
            Caption = 'Studio #';
        }
        field(42; sr_prospectid; GUID)
        {
            ExternalName = 'sr_prospectid';
            ExternalType = 'Lookup';
            Description = '';
            Caption = 'Prospect';
            TableRelation = "CDS Lead".LeadId;
        }
        field(45; sr_licenseeid; GUID)
        {
            ExternalName = 'sr_licenseeid';
            ExternalType = 'Lookup';
            Description = '';
            Caption = 'Licensee';
            TableRelation = "CRM Contact".ContactId;
        }
        field(48; sr_chargeid; Text[100])
        {
            ExternalName = 'sr_chargeid';
            ExternalType = 'String';
            Description = '';
            Caption = 'Charge ID';
        }
        field(49; sr_integrationerrortext; BLOB)
        {
            ExternalName = 'sr_integrationerrortext';
            ExternalType = 'Memo';
            Description = '';
            Caption = 'Integration Error Text';
            Subtype = Memo;
        }
        field(50; sr_integrationerrorcode; Text[100])
        {
            ExternalName = 'sr_integrationerrorcode';
            ExternalType = 'String';
            Description = '';
            Caption = 'Integration Error Code';
        }
        field(51; sr_paidon; Datetime)
        {
            ExternalName = 'sr_paidon';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Paid On';
        }
        field(52; sr_agreementid; GUID)
        {
            ExternalName = 'sr_agreementid';
            ExternalType = 'Lookup';
            Description = '';
            Caption = 'Agreement';
            TableRelation = "CDS sr_agreement".sr_agreementId;
        }
        field(54; sr_DocusignPaymentType; Option)
        {
            ExternalName = 'sr_docusignpaymenttype';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Docusign Payment Type';
            InitValue = " ";
            //SRBC-380 
            //old - "DocuSignHoldDeposit-InPreson"
            //New - "DocuSignHoldDeposit-InPerson"
            OptionMembers = " ","DocuSignHoldDeposit-InPerson","DocuSignHoldDeposit-Remote","DocuSign-Resend","DocuSignLA-InPerson","DocuSignLA-Remote","DocusignHoldDepositTransfer-InPerson","DocusignHoldDepositTransfer-Remote",DocusignACH,"MoveOutHDA-InPerson","MoveOutHDA-Remote","AddStudioHDA-InPerson","AddStudioHDA-Remote","RenewalLA-InPerson","RenewalLA-Remote","PaymentPlan-Remote","ConstructionAgreement-Remote";
            OptionOrdinalValues = -1, 874900000, 874900001, 874900002, 874900003, 874900004, 874900005, 874900006, 468690000, 468690001, 468690002, 468690003, 468690004, 468690005, 468690006, 468690007, 468690008;
        }
        field(56; sr_AmountShare; Decimal)
        {
            ExternalName = 'sr_amountshare';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Amount Share';
        }
        field(57; sr_amountshare_Base; Decimal)
        {
            ExternalName = 'sr_amountshare_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Amount Share in base currency.';
            Caption = 'Amount Share (Base)';
        }
        field(58; sr_IsLastRow; Boolean)
        {
            ExternalName = 'sr_islastrow';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Is Last Row';
        }
        //SRBC-380 Start
        field(62; sr_StudioModificationSecurityDeposit; Boolean)
        {
            ExternalName = 'sr_studiomodificationsecuritydeposit';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Studio Modification Security Deposit';
        }
        //SRBC-380 End
        //SRBC-406 Start
        field(64; sr_paidontext; Text[100])
        {
            ExternalName = 'sr_paidontext';
            ExternalType = 'String';
            Description = 'paid on text field';
            Caption = 'Paid On';
        }
        //SRBC-406 End
    }
    keys
    {
        key(PK; sr_paymentId)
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