//SRBC-290 - 20250319- NU - Real Time Data Sync For Ledger Transactions- API and Virtual Tables
//SRBC-370 - 20250605-NU  - Add Field Opening Balance
page 50034 AccLedgerAPIList
{
    APIGroup = 'automate';
    APIPublisher = 'SR';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'accLedgerAPI';
    DelayedInsert = true;
    EntityCaption = 'accLedger API';
    EntitySetCaption = 'accLedger API';
    EntityName = 'accLedgerList';
    EntitySetName = 'accLedgerLists';
    PageType = API;
    SourceTable = "Cust. Ledger Entry";
    ChangeTrackingAllowed = true;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(BCEntryNo; Rec."Entry No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'BCEntryNo';
                }
                field(AgreementID; Rec."Agreement ID")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'AgreementID';
                }
                field(CustomerNo; Rec."Customer No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'CustomerNo';
                }
                field(CustomerName; Rec."Customer Name")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'CustomerName';
                }
                field(License; Rec.License)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'License';
                }

                field(SrDescription; Rec.Sr_Description)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'SrDescription';
                }
                field(ExternalDocNo; Rec."External Document No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'ExternalDocNo';
                }
                field(PaymentStatus; Format(Rec."Payment Status"))
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'PaymentStatus';
                }
                field(PostingDate; Rec."Posting Date")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'PostingDate';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'Amount';
                }

                field(RemainingAmount; Rec."Remaining Amount")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'RemainingAmount';
                }
                field(AmountPaid; Rec."Amount Paid")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'AmountPaid';
                }
                field(Runningbalance; Rec.RunningBalance)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'Runningbalance';
                }

                field(TransactionType; Format(Rec."Transaction Type"))
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'TransactionType';
                }
                field(CRMAutochargeTypeGUID; Rec."CRM Account Charge Type GUID")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'CRMAutochargeTypeGUID';
                }
                field(SecurityDeposit; Rec."Security Deposit")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'SecurityDeposit';
                }
                field(Reversed; Rec.Reversed)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'Reversed';
                }

                field(ReversedEntryNo; Rec."Reversed Entry No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'ReversedEntryNo';
                }
                field(Open; Rec.Open)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'Open';
                }
                field(FromPowerFlow; Rec.FromPowerFlow)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'FromPowerFlow';
                }
                field(IsCheckDeposit; Rec.IsCheckDeposit)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'IsCheckDeposit';
                }
                field(ReversedFromCRM; Rec.ReversedFromCRM)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'ReversedFromCRM';
                }
                field(EditCharge; Rec."Edit Charge")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'EditCharge';
                }
                field(DeleteCharge; Rec."Delete Charge")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'DeleteCharge';
                }
                field(EditPayment; Rec."Edit Payment")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'EditPayment';
                }
                field(DeletePayment; Rec."Delete Payment")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'DeeltePayment';
                }
                field(EditDiscount; Rec."Edit Discount")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'EditDiscount';
                }
                field(DeleteDiscount; Rec."Delete Discount")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'DeleteDiscount';
                }
                field(CheckNSF; Rec."Check NSF")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'CheckNSF';
                }
                field(deposited; Rec.sr_Deposited)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'deposited';
                }
                field(PaymentStatusFailureCode; Rec."Payment Status Failure Code")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'PaymentStatusFailureCode';
                }
                field(PaymentStatusFailureReason; Rec."Payment Status Failure Reason")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'PaymentStatusFailureReason';
                }
                field(ModifiedDate; Rec.ModifiedDate)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'ModifiedDate';
                }
                field(AccountLedgerID; Rec."CRM AccountLedger ID")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'AccountLedgerID';
                }
                //SRBC-370-Start
                field(OpeningBalance; Rec."Opening Balance")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'OpeningBalance';
                }
                //SRBC-370-end
                //SRBC-328 Start
                field(stripePaymentStatus; Rec."Stripe Payment Status")
                {
                    Caption = 'Stripe Payment Status';
                }
                //SRBC-328 End
            }
        }
    }
}
