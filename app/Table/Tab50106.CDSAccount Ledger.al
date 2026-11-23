//SRBC-349 - SY - 26062025 - added field(148; sr_bool_opening_balance; Boolean)
//SRBC-390 - SY - 20082025 - Added one option "Submission Pending" in field - sr_paymentstatus
table 50106 "CDS sr_accountledger"
{
    ExternalName = 'sr_accountledger';
    TableType = CDS;
    Description = 'Account Ledgers';
    LookupPageId = "Account Ledger - Dataverse";
    DrillDownPageId = "Account Ledger - Dataverse";
    fields
    {
        field(1; sr_accountledgerId; GUID)
        {
            ExternalName = 'sr_accountledgerid';
            ExternalType = 'Uniqueidentifier';
            ExternalAccess = Insert;
            Description = 'Unique identifier for entity instances';
            Caption = 'Account Ledger';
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
            Description = 'Status of the Account Ledger';
            Caption = 'Status';
            InitValue = " ";
            OptionMembers = " ",Active,Inactive;
            OptionOrdinalValues = -1, 0, 1;
        }
        field(27; statuscode; Option)
        {
            ExternalName = 'statuscode';
            ExternalType = 'Status';
            Description = 'Reason for the status of the Account Ledger';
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
            Caption = 'Name';
        }
        field(35; sr_postingdate; Date)
        {
            ExternalName = 'sr_postingdate';
            ExternalType = 'DateTime';
            Description = 'Posting Date';
            Caption = 'Date';
        }
        field(36; sr_transactiontype; Option)
        {
            ExternalName = 'sr_transactiontype';
            ExternalType = 'Picklist';
            Description = 'Transaction Type';
            Caption = 'Transaction Type';
            InitValue = " ";
            OptionMembers = " ",Charge,Payment,Discount,ReturnedPayment,ReturnedFee,CreditMemo,Adjustment,Refund;
            OptionOrdinalValues = -1, 742440000, 742440001, 742440002, 742440003, 742440004, 742440005, 742440006, 742440007;
        }
        field(38; sr_paymentstatus; Option)
        {
            ExternalName = 'sr_paymentstatus';
            ExternalType = 'Picklist';
            Description = 'Payment Status';
            Caption = 'Payment Status';
            InitValue = " ";
            OptionMembers = " ",Paid,Unpaid,"Returned/Unpaid",ReturnedPayment,"Unpaid(Returned)",PartialPayment,Returned,Adjustment,Deposited,Undeposited,PendingSettlement,Settled,"Submission Pending";//SRBC-390
            OptionOrdinalValues = -1, 742440000, 742440001, 742440002, 742440005, 742440003, 742440006, 742440007, 742440004, 742440008, 742440009, 742440010, 742440011, 742440012;//SRBC-390
        }
        field(40; sr_externaldocumentno; Text[35])
        {
            ExternalName = 'sr_externaldocumentno';
            ExternalType = 'String';
            Description = 'External Document No';
            Caption = 'Reference';
        }
        field(41; sr_chargepaymenttype; Option)
        {
            ExternalName = 'sr_chargepaymenttype';
            ExternalType = 'Picklist';
            Description = 'Charge/Payment Type';
            Caption = '(Do Not Use)Charge/Payment Type';
            InitValue = " ";
            OptionMembers = " ",SecurityDeposit,LateFee,Cheque,LicenseFee,Repairs,ACHFee,"E-Payment",ReturnedPayment,ReturnedFee;
            OptionOrdinalValues = -1, 742440000, 742440001, 742440002, 742440003, 742440004, 742440005, 742440006, 742440007, 742440008;
        }
        field(43; sr_payerorlicenseename; Text[200])
        {
            ExternalName = 'sr_payerorlicenseename';
            ExternalType = 'String';
            Description = 'Payer or Licensee Name who paid the amount';
            Caption = 'Payer or Licensee Name who paid the amount';
        }
        field(44; sr_description; Text[2048])
        {
            ExternalName = 'sr_description';
            ExternalType = 'String';
            Description = 'Description';
            Caption = 'Comment';
        }
        field(45; sr_amount; Decimal)
        {
            ExternalName = 'sr_amount';
            ExternalType = 'Money';
            Description = 'Amount';
            Caption = 'Amount';
        }
        field(46; TransactionCurrencyId; GUID)
        {
            ExternalName = 'transactioncurrencyid';
            ExternalType = 'Lookup';
            Description = 'Unique identifier of the currency associated with the entity.';
            Caption = 'Currency';
            TableRelation = "CRM Transactioncurrency".TransactionCurrencyId;
        }
        field(48; ExchangeRate; Decimal)
        {
            ExternalName = 'exchangerate';
            ExternalType = 'Decimal';
            Description = 'Exchange rate for the currency associated with the entity with respect to the base currency.';
            Caption = 'Exchange Rate';
        }
        field(49; sr_amount_Base; Decimal)
        {
            ExternalName = 'sr_amount_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Amount in base currency.';
            Caption = 'Amount (Base)';
        }
        field(50; sr_bccustomerledgerentryno; Integer)
        {
            ExternalName = 'sr_bccustomerledgerentryno';
            ExternalType = 'Integer';
            Description = 'BC Customer Ledger Entry No.';
            Caption = 'BC Customer Ledger Entry No.';
        }
        field(51; sr_bccustomerno; Text[20])
        {
            ExternalName = 'sr_bccustomerno';
            ExternalType = 'String';
            Description = 'BC Customer No.';
            Caption = 'BC Customer No.';
        }
        field(52; sr_licenseeid; GUID)
        {
            ExternalName = 'sr_licenseeid';
            ExternalType = 'Lookup';
            Description = 'Licensee';
            Caption = 'Licensee/Payer';
            TableRelation = "CRM Contact".ContactId;
        }
        field(55; sr_agreementid; GUID)
        {
            ExternalName = 'sr_agreementid';
            ExternalType = 'Lookup';
            Description = 'Quick Link to Agreement / Ledger';
            Caption = 'Quick Link to Agreement / Ledger';
            TableRelation = "CDS sr_agreement".sr_agreementId;
        }
        field(57; sr_remainingamount; Decimal)
        {
            ExternalName = 'sr_remainingamount';
            ExternalType = 'Money';
            Description = 'Remaining Amount';
            Caption = 'Owing Balance';
        }
        field(58; sr_remainingamount_Base; Decimal)
        {
            ExternalName = 'sr_remainingamount_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Remaining Amount in base currency.';
            Caption = 'Remaining Amount (Base)';
        }
        field(59; sr_Transaction_Type; Option)
        {
            ExternalName = 'sr_transaction_type';
            ExternalType = 'Picklist';
            Description = '';
            Caption = '(Do Not Use)Transaction_Type';
            InitValue = " ";
            OptionMembers = " ",Charge,Payment,Discount,ReturnedPayment,ReturnedFee;
            OptionOrdinalValues = -1, 468690000, 468690001, 468690002, 468690003, 468690004;
        }
        field(61; sr_ChargePayment_Type; Option)
        {
            ExternalName = 'sr_chargepayment_type';
            ExternalType = 'Picklist';
            Description = '';
            Caption = '(Do Not Use)Charge/Payment_Type';
            InitValue = " ";
            OptionMembers = " ",SecurityDeposit,LateFee,Cheque,LicenseFee,Repairs,ACHFee,"E-Payment",ReturnedPayment,ReturnedFee;
            OptionOrdinalValues = -1, 468690000, 468690001, 468690002, 468690003, 468690004, 468690005, 468690006, 468690007, 468690008;
        }
        field(63; sr_Payments; Option)
        {
            ExternalName = 'sr_payments';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Type';
            InitValue = " ";
            OptionMembers = " ","E-Payment",Cheque,CashiersCheque,MoneyOrder,CreditCard;
            OptionOrdinalValues = -1, 468690000, 468690001, 468690002, 468690003, 468690004;
        }
        field(65; sr_Charge; Option)
        {
            ExternalName = 'sr_charge';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Charge';
            InitValue = " ";
            OptionMembers = " ",ChargeType1,ChargeType2,ChargeType3;
            OptionOrdinalValues = -1, 468690000, 468690001, 468690002;
        }
        field(67; sr_Others; Option)
        {
            ExternalName = 'sr_others';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Others';
            InitValue = " ";
            OptionMembers = " ",Paid,Unpaid,"Returned/Unpaid",ReturnedPayment,"Unpaid(Returned)",PartialPayment,Returned,Adjustments;
            OptionOrdinalValues = -1, 742440000, 742440001, 742440002, 742440005, 742440003, 742440006, 742440007, 742440004;
        }
        field(71; sr_IsHistoricalflag; Boolean)
        {
            ExternalName = 'sr_ishistoricalflag';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Is Historical flag ';
        }
        field(73; sr_DeletionStatus; Option)
        {
            ExternalName = 'sr_deletionstatus';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Deletion Status';
            InitValue = " ";
            OptionMembers = " ",PendingRMApproval,RMApproved,RMRejected,PendingBCApproval,BCApproved,BCRejected;
            OptionOrdinalValues = -1, 468690000, 468690001, 468690002, 468690003, 468690004, 468690005;
        }
        field(75; sr_autochargepaymenttype; GUID)
        {
            ExternalName = 'sr_autochargepaymenttype';
            ExternalType = 'Lookup';
            Description = '';
            Caption = 'Charge/Payment Type';
            TableRelation = "CDS sr_autochargetype".sr_autochargetypeId;
        }
        field(77; sr_accountid; GUID)
        {
            ExternalName = 'sr_accountid';
            ExternalType = 'Lookup';
            Description = 'Unique identifier for Banking Account Info associated with Account Ledger.';
            Caption = 'Account';
            TableRelation = "CDS sr_bankingaccountinfo".sr_bankingaccountinfoId;
        }
        field(81; sr_IsPay; Boolean)
        {
            ExternalName = 'sr_ispay';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Paid?';
        }
        field(85; sr_SecDep; Option)
        {
            ExternalName = 'sr_secdep';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'SecDep';
            InitValue = " ";
            OptionMembers = " ",No,Yes;
            OptionOrdinalValues = -1, 0, 1;
        }
        field(89; sr_AmountPaid; Decimal)
        {
            ExternalName = 'sr_amountpaid';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Amount Paid';
        }
        field(90; sr_amountpaid_Base; Decimal)
        {
            ExternalName = 'sr_amountpaid_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Amount Paid in base currency.';
            Caption = 'Amount Paid (Base)';
        }
        field(91; sr_CurrentPayment; Decimal)
        {
            ExternalName = 'sr_currentpayment';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Current Payment';
        }
        field(92; sr_currentpayment_Base; Decimal)
        {
            ExternalName = 'sr_currentpayment_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Current Payment in base currency.';
            Caption = 'Current Payment (Base)';
        }
        field(93; sr_Balance; Decimal)
        {
            ExternalName = 'sr_balance';
            ExternalType = 'Money';
            Description = 'Running Balance';
            Caption = 'Balance';
        }
        field(94; sr_balance_Base; Decimal)
        {
            ExternalName = 'sr_balance_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Balance in base currency.';
            Caption = 'Balance (Base)';
        }
        field(98; sr_SecurityDeposit; Boolean)
        {
            ExternalName = 'sr_securitydeposit';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Security Deposit?';
        }
        field(100; sr_Reversed; Boolean)
        {
            ExternalName = 'sr_reversed';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Reversed';
        }
        field(103; sr_ReversedByEntryNo; Integer)
        {
            ExternalName = 'sr_reversedbyentryno';
            ExternalType = 'Integer';
            Description = '';
            Caption = 'Reversed By Entry No';
        }
        field(106; sr_Deposited; Boolean)
        {
            ExternalName = 'sr_deposited';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Deposited';
        }
        field(110; sr_Open; Boolean)
        {
            ExternalName = 'sr_open';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Open';
        }
        field(112; sr_RequestedChangeAmount; Decimal)
        {
            ExternalName = 'sr_requestedchangeamount';
            ExternalType = 'Money';
            Description = '';
            Caption = 'Requested Amount';
        }
        field(113; sr_requestedchangeamount_Base; Decimal)
        {
            ExternalName = 'sr_requestedchangeamount_base';
            ExternalType = 'Money';
            ExternalAccess = Read;
            Description = 'Value of the Requested Change Amount in base currency.';
            Caption = 'Requested Change Amount (Base)';
        }
        field(114; sr_ApprovalStatus; Option)
        {
            ExternalName = 'sr_approvalstatus';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Edit Approval Status';
            InitValue = " ";
            OptionMembers = " ",PendingRMApproval,RMApproved,RMRejected;
            OptionOrdinalValues = -1, 468690000, 468690001, 468690002;
        }
        field(116; sr_DeleteStatus; Option)
        {
            ExternalName = 'sr_deletestatus';
            ExternalType = 'Picklist';
            Description = '';
            Caption = 'Delete Approval Status';
            InitValue = " ";
            OptionMembers = " ",PendingRMApproval,RMApproved,RMRejected,BCApproved,BCRejected;
            OptionOrdinalValues = -1, 468690000, 468690001, 468690002, 468690003, 468690004;
        }
        field(118; sr_IsCheckDeposit; Boolean)
        {
            ExternalName = 'sr_ischeckdeposit';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Is Check Deposit';
        }
        field(120; sr_FromPowerFlow; Boolean)
        {
            ExternalName = 'sr_frompowerflow';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'From Power Flow';
        }
        field(123; sr_ReversedFromCRM; Boolean)
        {
            ExternalName = 'sr_reversedfromcrm';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Reversed From CRM';
        }
        field(125; sr_EditCharge; Boolean)
        {
            ExternalName = 'sr_editcharge';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Edit Charge?';
        }
        field(127; sr_DeleteCharge; Boolean)
        {
            ExternalName = 'sr_deletecharge';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Delete Charge?';
        }
        field(129; sr_EditPayment; Boolean)
        {
            ExternalName = 'sr_editpayment';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Edit Payment?';
        }
        field(131; sr_DeletePayment; Boolean)
        {
            ExternalName = 'sr_deletepayment';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Delete Payment?';
        }
        field(133; sr_EditDiscount; Boolean)
        {
            ExternalName = 'sr_editdiscount';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Edit Discount?';
        }
        field(135; sr_DeleteDiscount; Boolean)
        {
            ExternalName = 'sr_deletediscount';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Delete Discount?';
        }
        field(137; sr_StripePaymentStatus; Text[20])
        {
            ExternalName = 'sr_stripepaymentstatus';
            ExternalType = 'String';
            Description = 'Stripe Payment Status';
            Caption = 'Stripe Payment Status';
        }
        field(138; sr_PaymentStatusFailureCode; Text[50])
        {
            ExternalName = 'sr_paymentstatusfailurecode';
            ExternalType = 'String';
            Description = 'Payment Status Failure Code';
            Caption = 'Payment Status Failure Code';
        }
        field(139; sr_PaymentStatusFailureReason; Text[500])
        {
            ExternalName = 'sr_paymentstatusfailurereason';
            ExternalType = 'String';
            Description = 'Payment Status Failure Reason';
            Caption = 'Payment Status Failure Reason';
        }
        field(140; sr_dmcreatedon; Date)
        {
            ExternalName = 'sr_dmcreatedon';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'dmcreatedon';
        }
        field(141; sr_dmmodifiedon; Date)
        {
            ExternalName = 'sr_dmmodifiedon';
            ExternalType = 'DateTime';
            Description = '';
            Caption = 'dmmodifiedon';
        }
        field(142; sr_oldowner; Text[500])
        {
            ExternalName = 'sr_oldowner';
            ExternalType = 'String';
            Description = '';
            Caption = 'oldowner';
        }
        field(143; sr_uniquekey; Text[500])
        {
            ExternalName = 'sr_uniquekey';
            ExternalType = 'String';
            Description = '';
            Caption = 'uniquekey';
        }
        field(144; sr_CheckNSF; Boolean)
        {
            ExternalName = 'sr_checknsf';
            ExternalType = 'Boolean';
            Description = 'Check NSF';
            Caption = 'Check NSF';
        }
        //SRBC-349 Start
        field(148; sr_bool_opening_balance; Boolean)
        {
            ExternalName = 'sr_bool_opening_balance';
            ExternalType = 'Boolean';
            Description = '';
            Caption = 'Opening Balance';
        }
        //SRBC-349 End
    }
    keys
    {
        key(PK; sr_accountledgerId)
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