table 50097 "CDS sr_closingdeposit"
{
    ExternalName = 'sr_closingdeposit';
    TableType = CDS;
    Description = '';

    fields
    {
        field(1; sr_closingdepositId; GUID)
        {
            ExternalName = 'sr_closingdepositid';
            ExternalType = 'Uniqueidentifier';
            ExternalAccess = Insert;
            Description = 'Unique identifier for entity instances';
            Caption = 'Closing Deposit';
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
            Description = 'Status of the Closing Deposit';
            Caption = 'Status';
            InitValue = " ";
            OptionMembers = " ",Active,Inactive;
            OptionOrdinalValues = -1, 0, 1;
        }
        field(27; statuscode; Option)
        {
            ExternalName = 'statuscode';
            ExternalType = 'Status';
            Description = 'Reason for the status of the Closing Deposit';
            Caption = 'Status Reason';
            InitValue = " ";
            OptionMembers = " ",Active,Closed,Inactive;
            OptionOrdinalValues = -1, 1, 468690001, 2;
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
            Caption = 'Name';
        }
        field(35; sr_BankAccount; Text[100])
        {
            ExternalName = 'sr_bankaccount';
            ExternalType = 'String';
            Description = '';
            Caption = 'Bank Account';
        }
        field(36; sr_CashiersCheckAmount; Decimal)
        {
            ExternalName = 'sr_cashierscheckamount';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Cashier’s Check Amount';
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
        field(40; sr_cashierscheckamount_Base; Decimal)
        {
            ExternalName = 'sr_cashierscheckamount_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Cashier’s Check Amount in base currency.';
            Caption = 'Cashier’s Check Amount (Base)';
        }
        field(41; sr_MoneyOrderAmount; Decimal)
        {
            ExternalName = 'sr_moneyorderamount';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Money Order Amount';
        }
        field(42; sr_moneyorderamount_Base; Decimal)
        {
            ExternalName = 'sr_moneyorderamount_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Money Order Amount in base currency.';
            Caption = 'Money Order Amount (Base)';
        }
        field(43; sr_CheckAmount; Decimal)
        {
            ExternalName = 'sr_checkamount';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Check Amount';
        }
        field(44; sr_checkamount_Base; Decimal)
        {
            ExternalName = 'sr_checkamount_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Check Amount in base currency.';
            Caption = 'Check Amount (Base)';
        }
        field(45; sr_TotalDepositedAmount; Decimal)
        {
            ExternalName = 'sr_totaldepositedamount';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Total Deposited Amount';
        }
        field(46; sr_totaldepositedamount_Base; Decimal)
        {
            ExternalName = 'sr_totaldepositedamount_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Total Deposited Amount in base currency.';
            Caption = 'Total Deposited Amount (Base)';
        }
        field(47; sr_DateOpened; Date)
        {
            ExternalName = 'sr_dateopened';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Date Opened';
        }
        field(48; sr_DateDeposited; Date)
        {
            ExternalName = 'sr_datedeposited';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'Date Deposited';
        }
        field(49; sr_QtyofPayments; Integer)
        {
            ExternalName = 'sr_qtyofpayments';
            ExternalType = 'Integer';
            Description = '';
            Caption = 'Qty of Payments';
        }
        field(50; sr_CheckDepositedAmount; Decimal)
        {
            ExternalName = 'sr_checkdepositedamount';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Check Deposited Amount';
        }
        field(51; sr_checkdepositedamount_Base; Decimal)
        {
            ExternalName = 'sr_checkdepositedamount_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Check Deposited Amount in base currency.';
            Caption = 'Check Deposited Amount (Base)';
        }
        field(52; sr_Description; Text[1024])
        {
            ExternalName = 'sr_description';
            ExternalType = 'String';
            Description = '';
            Caption = 'Description';
        }
        field(53; sr_Salon; Text[512])
        {
            ExternalName = 'sr_salon';
            ExternalType = 'String';
            Description = '';
            Caption = 'Salon';
        }
    }
    keys
    {
        key(PK; sr_closingdepositId)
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