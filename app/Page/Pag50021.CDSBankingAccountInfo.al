//SRBC-432 15042026 SY Added field on this page-sr_BCCustomerBankAccountCode
//SRBC-493 12062026 SY Added fields on this page-sr_MandateStatus, sr_StripeMessage, sr_StripeVerificationStatusReason, sr_stripefingerprint, sr_StripeVerificationStatus
page 50021 "CDS Banking Account Info"
{
    ApplicationArea = All;
    Caption = 'CDS Banking Acccount Info';
    PageType = List;
    UsageCategory = Lists;
    SourceTable = "CDS sr_bankingaccountinfo";
    //Editable = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(sr_bankingaccountinfoId; Rec.sr_bankingaccountinfoId)
                {
                    ToolTip = 'Specifies the value of the Banking Account Info field.';
                }
                //SRBC-432 Start
                field(sr_BCCustomerBankAccountCode; Rec.sr_BCCustomerBankAccountCode)
                {
                    ToolTip = 'Specifies the value of the BC Customer Bank Account Code field.';
                }
                //SRBC-432 End
                field(sr_bankname; Rec.sr_bankname)
                {
                    ToolTip = 'Specifies the value of the Bank Name field.';
                }
                field(sr_agreement; Rec.sr_agreement)
                {
                    ToolTip = 'Specifies the value of the Agreement field.';
                }
                field(sr_licenseeid; Rec.sr_licenseeid)
                {
                    ToolTip = 'Specifies the value of the Licensee field.';
                }
                field(sr_salonid; Rec.sr_salonid)
                {
                    ToolTip = 'Specifies the value of the Salon field.';
                }
                field(sr_AccountAddress; Rec.sr_AccountAddress)
                {
                    ToolTip = 'Specifies the value of the Account Address field.';
                }
                field(sr_accountname; Rec.sr_accountname)
                {
                    ToolTip = 'Specifies the value of the Account Name field.';
                }
                field(sr_accountnickname; Rec.sr_accountnickname)
                {
                    ToolTip = 'Specifies the value of the Account Nickname field.';
                }
                field(sr_accountnumber; Rec.sr_accountnumber)
                {
                    ToolTip = 'Specifies the value of the Account Number field.';
                }
                field(sr_accountnumbermasked; Rec.sr_accountnumbermasked)
                {
                    ToolTip = 'Specifies the value of the Account Number (Masked) field.';
                }
                field(sr_accounttype; Rec.sr_accounttype)
                {
                    ToolTip = 'Specifies the value of the Account Type field.';
                }
                field(sr_achdocumentenvelopeid; Rec.sr_achdocumentenvelopeid)
                {
                    ToolTip = 'Specifies the value of the ACH Document Envelope Id field.';
                }
                field(sr_achlicenseeguid; Rec.sr_achlicenseeguid)
                {
                    ToolTip = 'Specifies the value of the ACH Licensee Guid field.';
                }
                field(sr_achsalonandpropertymanagerguid; Rec.sr_achsalonandpropertymanagerguid)
                {
                    ToolTip = 'Specifies the value of the ACH Salon and Property Manager Guid field.';
                }
                field(sr_address2; Rec.sr_address2)
                {
                    ToolTip = 'Specifies the value of the Address 2 field.';
                }

                field(sr_authorizedepaymentamount; Rec.sr_authorizedepaymentamount)
                {
                    ToolTip = 'Specifies the value of the Authorized E-Payment Amount field.';
                }
                field(sr_authorizedepaymentamount_Base; Rec.sr_authorizedepaymentamount_Base)
                {
                    ToolTip = 'Specifies the value of the Authorized E-Payment Amount (Base) field.';
                }
                field(sr_authorizedepaymentfrequency; Rec.sr_authorizedepaymentfrequency)
                {
                    ToolTip = 'Specifies the value of the Authorized E-Payment Frequency field.';
                }
                field(sr_authorizedepaymentstartdate; Rec.sr_authorizedepaymentstartdate)
                {
                    ToolTip = 'Specifies the value of the Authorized E-Payment Start Date field.';
                }

                field(sr_billingaddress; Rec.sr_billingaddress)
                {
                    ToolTip = 'Specifies the value of the Billing Address field.';
                }
                field(sr_billingemail; Rec.sr_billingemail)
                {
                    ToolTip = 'Specifies the value of the Billing Email field.';
                }
                field(sr_birthdate; Rec.sr_birthdate)
                {
                    ToolTip = 'Specifies the value of the Birth Date field.';
                }
                field(sr_city; Rec.sr_city)
                {
                    ToolTip = 'Specifies the value of the City field.';
                }
                field(sr_currentparticipation; Rec.sr_currentparticipation)
                {
                    ToolTip = 'Specifies the value of the Current Participation field.';
                }
                field(sr_drivinglicensenumber; Rec.sr_drivinglicensenumber)
                {
                    ToolTip = 'Specifies the value of the Driving License # field.';
                }
                field(sr_drivinglicensestateprovince; Rec.sr_drivinglicensestateprovince)
                {
                    ToolTip = 'Specifies the value of the Driving License State/Province field.';
                }
                field(sr_expirydate; Rec.sr_expirydate)
                {
                    ToolTip = 'Specifies the value of the Expiry Date field.';
                }
                field(sr_firstname; Rec.sr_firstname)
                {
                    ToolTip = 'Specifies the value of the First Name field.';
                }
                field(sr_frequencyother; Rec.sr_frequencyother)
                {
                    ToolTip = 'Specifies the value of the Frequency Other field.';
                }
                field(sr_keepitsecret; Rec.sr_keepitsecret)
                {
                    ToolTip = 'Specifies the value of the Keep It Secret field.';
                }
                field(sr_lastname; Rec.sr_lastname)
                {
                    ToolTip = 'Specifies the value of the Last Name field.';
                }

                field(sr_phonenumber; Rec.sr_phonenumber)
                {
                    ToolTip = 'Specifies the value of the Phone Number field.';
                }
                field(sr_routingnumber; Rec.sr_routingnumber)
                {
                    ToolTip = 'Specifies the value of the Routing Number field.';
                }

                field(sr_socialsecuritynumber; Rec.sr_socialsecuritynumber)
                {
                    ToolTip = 'Specifies the value of the Social Security # field.';
                }
                field(sr_stateprovince; Rec.sr_stateprovince)
                {
                    ToolTip = 'Specifies the value of the State/Province field.';
                }
                field(sr_studioid; Rec.sr_studioid)
                {
                    ToolTip = 'Specifies the value of the Studio field.';
                }
                field(sr_zippostalcode; Rec.sr_zippostalcode)
                {
                    ToolTip = 'Specifies the value of the Zip/Postal Code field.';
                }
                field(sr_StripeCustomerId; Rec.sr_StripeCustomerId)
                {
                    ToolTip = 'Specifies the value of the sr_StripeCustomerId field.';
                }
                field(sr_StripePaymentMethodId; Rec.sr_StripePaymentMethodId)
                {
                    ToolTip = 'Specifies the value of the sr_StripePaymentMethodId field.';
                }
                field(sr_StripeSetupIntentId; Rec.sr_StripeSetupIntentId)
                {
                    ToolTip = 'Specifies the value of the sr_StripeSetupIntentId field.';
                }
                field(sr_StripeSecret; Rec.sr_StripeSecret)
                {
                    ToolTip = 'Specifies the value of the sr_StripeSecret field.';
                }
                //SRBC-493 Start
                field(sr_stripefingerprint; Rec.sr_stripefingerprint)
                {
                    ToolTip = 'Specifies the value of the sr_stripefingerprint field.';
                }
                field(sr_StripeVerificationStatusReason; Rec.sr_StripeVerificationStatusReason)
                {
                    ToolTip = 'Specifies the value of the sr_StripeVerificationStatusReason field.';
                }
                field(sr_StripeMessage; Rec.sr_StripeMessage)
                {
                    ToolTip = 'Specifies the value of the sr_StripeMessage field.';
                }
                field(sr_MandateStatus; Rec.sr_MandateStatus)
                {
                    ToolTip = 'Specifies the value of the sr_MandateStatus field.';
                }
                field(sr_StripeVerificationStatus; Rec.sr_StripeVerificationStatus)
                {
                    ToolTip = 'Specifies the value of the sr_StripeVerificationStatus field.';
                }
                //SRBC-493 End
                field(sr_OneTimePayment; Rec.sr_OneTimePayment)
                {
                    ToolTip = 'Specifies the value of the sr_OneTimePayment field.';
                }
                field(sr_SyncedToBC; Rec.sr_SyncedToBC)
                {
                    ToolTip = 'Specifies the value of the sr_SyncedToBC field.';
                }
                field(OverriddenCreatedOn; Rec.OverriddenCreatedOn)
                {
                    ToolTip = 'Specifies the value of the Record Created On field.';
                }
                field(OwnerId; Rec.OwnerId)
                {
                    ToolTip = 'Specifies the value of the Owner field.';
                }
                field(OwningBusinessUnit; Rec.OwningBusinessUnit)
                {
                    ToolTip = 'Specifies the value of the Owning Business Unit field.';
                }
                field(OwningTeam; Rec.OwningTeam)
                {
                    ToolTip = 'Specifies the value of the Owning Team field.';
                }
                field(OwningUser; Rec.OwningUser)
                {
                    ToolTip = 'Specifies the value of the Owning User field.';
                }

                field(statecode; Rec.statecode)
                {
                    ToolTip = 'Specifies the value of the Status field.';
                }
                field(statuscode; Rec.statuscode)
                {
                    ToolTip = 'Specifies the value of the Status field.';
                }
                field(TimeZoneRuleVersionNumber; Rec.TimeZoneRuleVersionNumber)
                {
                    ToolTip = 'Specifies the value of the Time Zone Rule Version Number field.';
                }
                field(TransactionCurrencyId; Rec.TransactionCurrencyId)
                {
                    ToolTip = 'Specifies the value of the Currency field.';
                }
                field(UTCConversionTimeZoneCode; Rec.UTCConversionTimeZoneCode)
                {
                    ToolTip = 'Specifies the value of the UTC Conversion Time Zone Code field.';
                }
                field(VersionNumber; Rec.VersionNumber)
                {
                    ToolTip = 'Specifies the value of the Version Number field.';
                }
                field(CreatedBy; Rec.CreatedBy)
                {
                    ToolTip = 'Specifies the value of the Created By field.';
                }
                field(CreatedOn; Rec.CreatedOn)
                {
                    ToolTip = 'Specifies the value of the Created On field.';
                }
                field(CreatedOnBehalfBy; Rec.CreatedOnBehalfBy)
                {
                    ToolTip = 'Specifies the value of the Created By (Delegate) field.';
                }
                field(ExchangeRate; Rec.ExchangeRate)
                {
                    ToolTip = 'Specifies the value of the Exchange Rate field.';
                }
                field(ImportSequenceNumber; Rec.ImportSequenceNumber)
                {
                    ToolTip = 'Specifies the value of the Import Sequence Number field.';
                }
                field(ModifiedBy; Rec.ModifiedBy)
                {
                    ToolTip = 'Specifies the value of the Modified By field.';
                }
                field(ModifiedOn; Rec.ModifiedOn)
                {
                    ToolTip = 'Specifies the value of the Modified On field.';
                }
                field(ModifiedOnBehalfBy; Rec.ModifiedOnBehalfBy)
                {
                    ToolTip = 'Specifies the value of the Modified By (Delegate) field.';
                }
            }
        }
        area(Factboxes) { }
    }
    actions
    {
        area(Processing)
        {
            action(CreateInBusinessCentral)
            {
                ApplicationArea = all;
                Caption = 'Create In Business Central';
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Generate the table from the AL Proxy Table';
                trigger OnAction()
                var
                    CDSBankingAccountInfo: Record "CDS sr_bankingaccountinfo";
                    CRMIntegrationManagement: Codeunit "CRM Integration Management";
                begin
                    CurrPage.SetSelectionFilter(CDSBankingAccountInfo);
                    CRMIntegrationManagement.CreateNewRecordsFromCRM(CDSBankingAccountInfo);
                end;
            }
        }
    }
    trigger OnInit()
    begin
        Codeunit.Run(Codeunit::"CRM Integration Management");
        Commit(); //MSFT
    end;

    procedure SetCurrentlyCoupledCDSBankingAccountInfo(CDSBankingAccInfo: Record "CDS sr_bankingaccountinfo")
    begin
        CurrentlyCoupledCDSPayment := CDSBankingAccInfo;
    end;

    var
        CurrentlyCoupledCDSPayment: Record "CDS sr_bankingaccountinfo";
}