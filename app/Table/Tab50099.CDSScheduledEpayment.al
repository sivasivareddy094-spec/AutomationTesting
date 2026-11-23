// table 50099 "CDS sr_schedulerecurringepayment"
// {
//     ExternalName = 'sr_schedulerecurringepayment';
//     TableType = CDS;
//     Description = '';
//     LookupPageId = "Schedule Epayment Dataverse";
//     DrillDownPageId = "Schedule Epayment Dataverse";
//     fields
//     {
//         field(1; sr_schedulerecurringepaymentId; GUID)
//         {
//             ExternalName = 'sr_schedulerecurringepaymentid';
//             ExternalType = 'Uniqueidentifier';
//             ExternalAccess = Insert;
//             Description = 'Unique identifier for entity instances';
//             Caption = 'Schedule Recurring E-Payment';
//         }
//         field(2; CreatedOn; Datetime)
//         {
//             ExternalName = 'createdon';
//             ExternalType = 'DateTime';
//             ExternalAccess = Read;
//             Description = 'Date and time when the record was created.';
//             Caption = 'Created On';
//         }
//         field(3; CreatedBy; GUID)
//         {
//             ExternalName = 'createdby';
//             ExternalType = 'Lookup';
//             ExternalAccess = Read;
//             Description = 'Unique identifier of the user who created the record.';
//             Caption = 'Created By';
//             TableRelation = "CRM Systemuser".SystemUserId;
//         }
//         field(4; ModifiedOn; Datetime)
//         {
//             ExternalName = 'modifiedon';
//             ExternalType = 'DateTime';
//             ExternalAccess = Read;
//             Description = 'Date and time when the record was modified.';
//             Caption = 'Modified On';
//         }
//         field(5; ModifiedBy; GUID)
//         {
//             ExternalName = 'modifiedby';
//             ExternalType = 'Lookup';
//             ExternalAccess = Read;
//             Description = 'Unique identifier of the user who modified the record.';
//             Caption = 'Modified By';
//             TableRelation = "CRM Systemuser".SystemUserId;
//         }
//         field(6; CreatedOnBehalfBy; GUID)
//         {
//             ExternalName = 'createdonbehalfby';
//             ExternalType = 'Lookup';
//             ExternalAccess = Read;
//             Description = 'Unique identifier of the delegate user who created the record.';
//             Caption = 'Created By (Delegate)';
//             TableRelation = "CRM Systemuser".SystemUserId;
//         }
//         field(7; ModifiedOnBehalfBy; GUID)
//         {
//             ExternalName = 'modifiedonbehalfby';
//             ExternalType = 'Lookup';
//             ExternalAccess = Read;
//             Description = 'Unique identifier of the delegate user who modified the record.';
//             Caption = 'Modified By (Delegate)';
//             TableRelation = "CRM Systemuser".SystemUserId;
//         }
//         field(16; OwnerId; GUID)
//         {
//             ExternalName = 'ownerid';
//             ExternalType = 'Owner';
//             Description = 'Owner Id';
//             Caption = 'Owner';
//         }
//         field(21; OwningBusinessUnit; GUID)
//         {
//             ExternalName = 'owningbusinessunit';
//             ExternalType = 'Lookup';
//             ExternalAccess = Read;
//             Description = 'Unique identifier for the business unit that owns the record';
//             Caption = 'Owning Business Unit';
//             TableRelation = "CRM Businessunit".BusinessUnitId;
//         }
//         field(22; OwningUser; GUID)
//         {
//             ExternalName = 'owninguser';
//             ExternalType = 'Lookup';
//             ExternalAccess = Read;
//             Description = 'Unique identifier for the user that owns the record.';
//             Caption = 'Owning User';
//             TableRelation = "CRM Systemuser".SystemUserId;
//         }
//         field(23; OwningTeam; GUID)
//         {
//             ExternalName = 'owningteam';
//             ExternalType = 'Lookup';
//             ExternalAccess = Read;
//             Description = 'Unique identifier for the team that owns the record.';
//             Caption = 'Owning Team';
//             TableRelation = "CRM Team".TeamId;
//         }
//         field(25; statecode; Option)
//         {
//             ExternalName = 'statecode';
//             ExternalType = 'State';
//             ExternalAccess = Modify;
//             Description = 'Status of the Schedule Recurring E-Payment';
//             Caption = 'Status';
//             InitValue = " ";
//             OptionMembers = " ",Active,Inactive;
//             OptionOrdinalValues = -1, 0, 1;
//         }
//         field(27; statuscode; Option)
//         {
//             ExternalName = 'statuscode';
//             ExternalType = 'Status';
//             Description = 'Reason for the status of the Schedule Recurring E-Payment';
//             Caption = 'Status Reason';
//             InitValue = " ";
//             OptionMembers = " ",Active,Inactive;
//             OptionOrdinalValues = -1, 1, 2;
//         }
//         field(29; VersionNumber; BigInteger)
//         {
//             ExternalName = 'versionnumber';
//             ExternalType = 'BigInt';
//             ExternalAccess = Read;
//             Description = 'Version Number';
//             Caption = 'Version Number';
//         }
//         field(30; ImportSequenceNumber; Integer)
//         {
//             ExternalName = 'importsequencenumber';
//             ExternalType = 'Integer';
//             ExternalAccess = Insert;
//             Description = 'Sequence number of the import that created this record.';
//             Caption = 'Import Sequence Number';
//         }
//         field(31; OverriddenCreatedOn; Date)
//         {
//             ExternalName = 'overriddencreatedon';
//             ExternalType = 'DateTime';
//             ExternalAccess = Insert;
//             Description = 'Date and time that the record was migrated.';
//             Caption = 'Record Created On';
//         }
//         field(32; TimeZoneRuleVersionNumber; Integer)
//         {
//             ExternalName = 'timezoneruleversionnumber';
//             ExternalType = 'Integer';
//             Description = 'For internal use only.';
//             Caption = 'Time Zone Rule Version Number';
//         }
//         field(33; UTCConversionTimeZoneCode; Integer)
//         {
//             ExternalName = 'utcconversiontimezonecode';
//             ExternalType = 'Integer';
//             Description = 'Time zone code that was in use when the record was created.';
//             Caption = 'UTC Conversion Time Zone Code';
//         }
//         field(34; sr_name; Text[100])
//         {
//             ExternalName = 'sr_name';
//             ExternalType = 'String';
//             Description = 'The name of the custom entity.';
//             Caption = 'Name';
//         }
//         field(35; sr_Licensee; Text[2048])
//         {
//             ExternalName = 'sr_licensee';
//             ExternalType = 'String';
//             Description = '';
//             Caption = 'Payor/Licensee';
//         }
//         field(39; sr_PaymentAmount; Decimal)
//         {
//             ExternalName = 'sr_paymentamount';
//             ExternalType = 'Money';
//             Description = '';
//             Caption = 'Payment Amount';
//         }
//         field(40; TransactionCurrencyId; GUID)
//         {
//             ExternalName = 'transactioncurrencyid';
//             ExternalType = 'Lookup';
//             Description = 'Unique identifier of the currency associated with the entity.';
//             Caption = 'Currency';
//             TableRelation = "CRM Transactioncurrency".TransactionCurrencyId;
//         }
//         field(42; ExchangeRate; Decimal)
//         {
//             ExternalName = 'exchangerate';
//             ExternalType = 'Decimal';
//             ExternalAccess = Read;
//             Description = 'Exchange rate for the currency associated with the entity with respect to the base currency.';
//             Caption = 'Exchange Rate';
//         }
//         field(43; sr_paymentamount_Base; Decimal)
//         {
//             ExternalName = 'sr_paymentamount_base';
//             ExternalType = 'Money';
//             ExternalAccess = Read;
//             Description = 'Value of the Payment Amount in base currency.';
//             Caption = 'Payment Amount (Base)';
//         }
//         field(44; sr_ConvenienceFee; Decimal)
//         {
//             ExternalName = 'sr_conveniencefee';
//             ExternalType = 'Money';
//             Description = '';
//             Caption = 'Convenience Fee';
//         }
//         field(45; sr_conveniencefee_Base; Decimal)
//         {
//             ExternalName = 'sr_conveniencefee_base';
//             ExternalType = 'Money';
//             ExternalAccess = Read;
//             Description = 'Value of the Convenience Fee in base currency.';
//             Caption = 'Convenience Fee (Base)';
//         }
//         field(46; sr_TotalAmount; Decimal)
//         {
//             ExternalName = 'sr_totalamount';
//             ExternalType = 'Money';
//             Description = '';
//             Caption = 'Total Amount';
//         }
//         field(47; sr_totalamount_Base; Decimal)
//         {
//             ExternalName = 'sr_totalamount_base';
//             ExternalType = 'Money';
//             ExternalAccess = Read;
//             Description = 'Value of the Total Amount in base currency.';
//             Caption = 'Total Amount (Base)';
//         }
//         field(48; sr_FrequencyofCharge; Option)
//         {
//             ExternalName = 'sr_frequencyofcharge';
//             ExternalType = 'Picklist';
//             Description = '';
//             Caption = 'Frequency of Charge';
//             InitValue = " ";
//             OptionMembers = " ",Once,Daily,Weekly,Monthly,Quarterly,Yearly;
//             OptionOrdinalValues = -1, 468690000, 468690001, 468690002, 468690003, 468690004, 468690005;
//         }
//         field(50; sr_ChargeStartDate; Date)
//         {
//             ExternalName = 'sr_chargestartdate';
//             ExternalType = 'DateTime';
//             Description = '';
//             Caption = 'Payment Start Date';
//         }
//         field(51; sr_ChargeEndDate; Date)
//         {
//             ExternalName = 'sr_chargeenddate';
//             ExternalType = 'DateTime';
//             Description = '';
//             Caption = 'Payment End Date';
//         }
//         field(52; sr_Notes; Text[35])
//         {
//             ExternalName = 'sr_notes';
//             ExternalType = 'String';
//             Description = '';
//             Caption = 'Notes';
//         }
//         field(54; sr_agreementfilter; Text[2048])
//         {
//             ExternalName = 'sr_agreementfilter';
//             ExternalType = 'String';
//             Description = '';
//             Caption = 'Licensee Filter';
//         }
//         field(57; sr_MonthName; Option)
//         {
//             ExternalName = 'sr_monthname';
//             ExternalType = 'Picklist';
//             Description = '';
//             Caption = 'Month Name';
//             InitValue = " ";
//             OptionMembers = " ",January,February,March,April,May,June,July,August,September,October,November,December;
//             OptionOrdinalValues = -1, 468690000, 468690001, 468690002, 468690003, 468690004, 468690005, 468690006, 468690007, 468690008, 468690009, 468690010, 468690011;
//         }
//         field(59; sr_MonthDay; Option)
//         {
//             ExternalName = 'sr_monthday';
//             ExternalType = 'Picklist';
//             Description = '';
//             Caption = 'Month Day';
//             InitValue = " ";
//             OptionMembers = " ","1","2","3","4","5","6","7","8","9","10","11","12","13","14","15","16","17","18","19","20","21","22","23","24","25","26","27","28","29","30";
//             OptionOrdinalValues = -1, 468690000, 468690001, 468690002, 468690003, 468690004, 468690005, 468690006, 468690007, 468690008, 468690009, 468690010, 468690011, 468690012, 468690013, 468690014, 468690015, 468690016, 468690017, 468690018, 468690019, 468690020, 468690021, 468690022, 468690023, 468690024, 468690025, 468690026, 468690027, 468690028, 468690029;
//         }
//         field(61; sr_isfrequencyonce; Boolean)
//         {
//             ExternalName = 'sr_isfrequencyonce';
//             ExternalType = 'Boolean';
//             Description = '';
//             Caption = 'Isfrequencyonce';
//         }
//         field(63; sr_DailyDataTriggerDate; Date)
//         {
//             ExternalName = 'sr_dailydatatriggerdate';
//             ExternalType = 'DateTime';
//             Description = '';
//             Caption = 'Daily Data Trigger Date';
//         }
//         field(64; sr_MonthlyLastDataInsertDate; Date)
//         {
//             ExternalName = 'sr_monthlylastdatainsertdate';
//             ExternalType = 'DateTime';
//             Description = '';
//             Caption = 'Monthly Last Data Insert Date';
//         }
//         field(65; sr_QuarterlyLastDataInsertDate; Date)
//         {
//             ExternalName = 'sr_quarterlylastdatainsertdate';
//             ExternalType = 'DateTime';
//             Description = '';
//             Caption = 'Quarterly Last Data Insert Date';
//         }
//         field(66; sr_YearlyLastDataInsertDate; Date)
//         {
//             ExternalName = 'sr_yearlylastdatainsertdate';
//             ExternalType = 'DateTime';
//             Description = '';
//             Caption = 'Yearly Last Data Insert Date';
//         }
//         field(67; sr_agreementid; GUID)
//         {
//             ExternalName = 'sr_agreementid';
//             ExternalType = 'Lookup';
//             Description = '';
//             Caption = 'Agreement';
//             //TableRelation = "CDS sr_agreement".sr_agreementId;
//         }
//         field(69; sr_WeeklyLastDataInsertDate; Date)
//         {
//             ExternalName = 'sr_weeklylastdatainsertdate';
//             ExternalType = 'DateTime';
//             Description = '';
//             Caption = 'Weekly Last Data Insert Date';
//         }
//         field(70; sr_licenseids; Text[2048])
//         {
//             ExternalName = 'sr_licenseids';
//             ExternalType = 'String';
//             Description = '';
//             Caption = 'Licensee';
//         }
//         field(72; sr_accountid; GUID)
//         {
//             ExternalName = 'sr_accountid';
//             ExternalType = 'Lookup';
//             Description = '';
//             Caption = 'E-Pay Account';
//             TableRelation = "CDS sr_bankingaccountinfo".sr_bankingaccountinfoId;
//         }
//         field(74; sr_paymentmethod; GUID)
//         {
//             ExternalName = 'sr_paymentmethod';
//             ExternalType = 'Lookup';
//             Description = '';
//             Caption = 'Payment Method';
//             TableRelation = "CDS sr_paymentmethod".sr_paymentmethodId;
//         }
//         field(76; sr_IsRecurring; Boolean)
//         {
//             ExternalName = 'sr_isrecurring';
//             ExternalType = 'Boolean';
//             Description = '';
//             Caption = 'Is Recurring';
//         }
//         field(78; sr_IsCRM; Boolean)
//         {
//             ExternalName = 'sr_iscrm';
//             ExternalType = 'Boolean';
//             Description = '';
//             Caption = 'Is CRM';
//         }
//         field(80; sr_IsBC; Boolean)
//         {
//             ExternalName = 'sr_isbc';
//             ExternalType = 'Boolean';
//             Description = 'Is BC';
//             Caption = 'Is BC';
//         }
//     }
//     keys
//     {
//         key(PK; sr_schedulerecurringepaymentId)
//         {
//             Clustered = true;
//         }
//         key(Name; sr_name)
//         {
//         }
//     }
//     fieldgroups
//     {
//         fieldgroup(DropDown; sr_name)
//         {
//         }
//     }
// }