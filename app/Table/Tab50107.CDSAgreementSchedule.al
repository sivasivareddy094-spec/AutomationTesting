//SRBC-405 - SY - 20082025 - Created field - sr_renewalLADocuSign
//SRBC-498 - SY - 24062026 - Created field-sr_SequenceNo 
table 50107 "CDS sr_agreementschedule"
{
    ExternalName = 'sr_agreementschedule';
    TableType = CDS;
    Description = '';
    LookupPageId = "Agreement Schedule-Dataverse";
    DrillDownPageId = "Agreement Schedule-Dataverse";
    fields
    {
        field(1; sr_agreementscheduleId; GUID)
        {
            ExternalName = 'sr_agreementscheduleid';
            ExternalType = 'Uniqueidentifier';
            ExternalAccess = Insert;
            Description = 'Unique identifier for entity instances';
            Caption = 'Agreement Schedule';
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
            //TableRelation = "CRM Systemuser".SystemUserId;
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
            //TableRelation = "CRM Systemuser".SystemUserId;
        }
        field(6; CreatedOnBehalfBy; GUID)
        {
            ExternalName = 'createdonbehalfby';
            ExternalType = 'Lookup';
            ExternalAccess = Read;
            Description = 'Unique identifier of the delegate user who created the record.';
            Caption = 'Created By (Delegate)';
            //TableRelation = "CRM Systemuser".SystemUserId;
        }
        field(7; ModifiedOnBehalfBy; GUID)
        {
            ExternalName = 'modifiedonbehalfby';
            ExternalType = 'Lookup';
            ExternalAccess = Read;
            Description = 'Unique identifier of the delegate user who modified the record.';
            Caption = 'Modified By (Delegate)';
            //TableRelation = "CRM Systemuser".SystemUserId;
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
            //TableRelation = "CRM Businessunit".BusinessUnitId;
        }
        field(22; OwningUser; GUID)
        {
            ExternalName = 'owninguser';
            ExternalType = 'Lookup';
            ExternalAccess = Read;
            Description = 'Unique identifier for the user that owns the record.';
            Caption = 'Owning User';
            //TableRelation = "CRM Systemuser".SystemUserId;
        }
        field(23; OwningTeam; GUID)
        {
            ExternalName = 'owningteam';
            ExternalType = 'Lookup';
            ExternalAccess = Read;
            Description = 'Unique identifier for the team that owns the record.';
            Caption = 'Owning Team';
            //TableRelation = "CRM Team".TeamId;
        }
        field(25; statecode; Option)
        {
            ExternalName = 'statecode';
            ExternalType = 'State';
            ExternalAccess = Modify;
            Description = 'Status of the Agreement Schedule';
            Caption = 'Status';
            InitValue = " ";
            OptionMembers = " ",Active,Inactive;
            OptionOrdinalValues = -1, 0, 1;
        }
        field(27; statuscode; Option)
        {
            ExternalName = 'statuscode';
            ExternalType = 'Status';
            Description = 'Reason for the status of the Agreement Schedule';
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
        field(34; sr_name; Text[200])
        {
            ExternalName = 'sr_name';
            ExternalType = 'String';
            Description = '';
            Caption = 'Name';
        }
        field(35; sr_agreementid; GUID)
        {
            ExternalName = 'sr_agreementid';
            ExternalType = 'Lookup';
            Description = '';
            Caption = 'Agreement';
            TableRelation = "CDS sr_agreement".sr_agreementId;
        }
        field(37; sr_feeduedate; Date)
        {
            ExternalName = 'sr_feeduedate';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Fee Due Date';
        }
        field(38; sr_weeklylicensefee; Decimal)
        {
            ExternalName = 'sr_weeklylicensefee';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Weekly License Fee';
        }
        field(39; TransactionCurrencyId; GUID)
        {
            ExternalName = 'transactioncurrencyid';
            ExternalType = 'Lookup';
            Description = 'Unique identifier of the currency associated with the entity.';
            Caption = 'Currency';
            //TableRelation = "CRM Transactioncurrency".TransactionCurrencyId;
        }
        field(41; ExchangeRate; Decimal)
        {
            ExternalName = 'exchangerate';
            ExternalType = 'Decimal';
            ExternalAccess = Read;
            Description = 'Exchange rate for the currency associated with the entity with respect to the base currency.';
            Caption = 'Exchange Rate';
        }
        field(42; sr_weeklylicensefee_Base; Decimal)
        {
            ExternalName = 'sr_weeklylicensefee_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Weekly License Fee in base currency.';
            Caption = 'Weekly License Fee (Base)';
        }
        field(43; sr_to; Integer)
        {
            ExternalName = 'sr_to';
            ExternalType = 'Integer';
            Description = '';
            Caption = 'To';
        }
        field(44; sr_from; Integer)
        {
            ExternalName = 'sr_from';
            ExternalType = 'Integer';
            Description = '';
            Caption = 'From';
        }
        field(47; sr_abatementfee; Decimal)
        {
            ExternalName = 'sr_abatementfee';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Abatement Fee';
        }
        field(48; sr_abatementfee_Base; Decimal)
        {
            ExternalName = 'sr_abatementfee_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Abatement Fee in base currency.';
            Caption = 'Abatement Fee (Base)';
        }
        field(49; sr_IsLastRow; Boolean)
        {
            ExternalName = 'sr_islastrow';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Is Last Row';
        }
        field(51; sr_renewedfromcrm; Boolean)
        {
            ExternalName = 'sr_renewedfromcrm';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Renewed from CRM';
        }
        //SRBC-405 Start
        field(53; sr_renewalLADocuSign; Boolean)
        {
            ExternalName = 'sr_renewalladocusign';
            ExternalType = 'Boolean';
            Description = 'Boolean for checking whether renewal done through DocuSign or portal.';
            Caption = 'Renewal LA DocuSign';
        }
        //SRBC-405 End
        //SRBC-498 Start
        field(55; sr_SequenceNo; Integer)
        {
            ExternalName = 'sr_sequenceno';
            ExternalType = 'Integer';
            Description = '';
            Caption = 'Sequence No';
        }
        //SRBC-498 End
    }
    keys
    {
        key(PK; sr_agreementscheduleId)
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