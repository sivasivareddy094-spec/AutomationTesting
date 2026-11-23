//SRBC-290 - 20250319 - NU - Real Time Data Sync For Ledger Transactions- API and Virtual Tables
//SRBC-346 - 30042025 - SY - Added field StatusTxt on page
//         - 05052025 - SY - Added field - processingStatusTxt 
//SRBC-328 - AM - 01072025 - Added field - StripePaymentStatusTxt
//SRBC-346 - SY - 11072025 - Added field - moveOutTerminate
//         - AM - 04082025 - Added field - TransactionTypeTxt
//SRBC-428 - AM - 17092025 - Added new fields "Licensee Name","Studio Description","Loc Description","Charge/Payment Type"
//SRBC-439 - SY - 15102025 - Added field - "Edit Delete Failed", "Edit Delete Failure Reason"
//                         - Created procedure - FormatAmount
page 50035 "AccLedVirtualLedgerTable API"
{
    APIGroup = 'VirtualTable';
    APIPublisher = 'Dataverse';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'accountLedgerVirtualLedgerTable';
    DelayedInsert = true;
    EntityName = 'accountledgervirtualledgertable';
    EntitySetName = 'accountledgervirtualledgertables';
    PageType = API;
    SourceTable = "Cust. Ledger Entry";
    ODataKeyFields = SystemId;

    //SourceTableView = sorting(pos)
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(systemid; Rec.SystemId)
                {
                    Caption = 'SystemID';
                }
                field(EntryNo; Rec."Entry No.")
                {
                    Caption = 'Entry No.';
                }
                field(BCEntryNo; Rec."Entry No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'BCEntryNo';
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
                field(AgreementIDTxt; Rec.AgreementIDTxt)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'AgreementID';
                }
                field(CRMAccountLedgerIDTxt; Rec.CRMAccountLedgerIDTxt)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'AccountLedgerID';
                }
                field(IsBCGuid; Rec.IsBCGuid)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'IsBCGuid';
                }
                field(OpeningBalance; Rec."Opening Balance")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'OpeningBalance';
                }
                field(CRMAutochargeIDTxt; Rec.CRMAutochargeIDTxt)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'AutochargeID';
                }
                field(LicenseIDTxt; Rec.LicenseIDTxt)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'License';
                }
                //SRBC-346 Start
                field(SystemCreatedAt; Rec.SystemCreatedAt)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'CreatedAt';
                }
                field(SystemCreatedBy; Rec.SystemCreatedBy)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'CreatedBy';
                }
                field(SystemModifiedAt; Rec.SystemModifiedAt)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'ModifyAt';
                }
                field(SystemModifiedBy; Rec.SystemModifiedBy)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'ModifyBy';
                }
                // field(Status; Rec.Status)
                // {
                //     ApplicationArea = all;
                //     Editable = false;
                //     Caption = 'Status';
                // }
                //SRBC-346 Start
                field(StatusTxt; Rec.StatusTxt)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'Status';
                }
                field(processingStatusTxt; Rec.ProcessingStatusTxt)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'Processing Status';
                }
                //SRBC-346 End
                field(stripePaymentStatus; Rec.StripePaymentStatusTxt) //SRBC-328
                {
                    Caption = 'Stripe Payment Status Text';
                    ApplicationArea = all;
                }
                //SRBC-346 Start
                field(moveOutTerminate; Rec.MoveOutTerminate)
                {
                    Caption = 'MoveOutTerminate';
                    ApplicationArea = all;//SRBC-428
                }
                field(TransactionTypeTxt; Rec.TransactionTypeTxt)
                {
                    Caption = 'Transaction Type Text';
                    ApplicationArea = all;//SRBC-428
                }
                //SRBC-346 End
                //SRBC-428 Start
                field(licenseeName; Rec."Licensee Name")
                {
                    Caption = 'Licensee Name';
                    ApplicationArea = all;
                }
                field(locDescription; Rec."Loc Description")
                {
                    Caption = 'Loc Description';
                    ApplicationArea = all;
                }
                field(studioDescription; Rec."Studio Description")
                {
                    Caption = 'Studio Description';
                    ApplicationArea = all;
                }
                field("ChargePaymentType"; Rec."Charge/Payment Type")
                {
                    Caption = 'Charge/Payment Type';
                    ApplicationArea = all;
                }
                //SRBC-428 End

                //SRBC-439 Start
                field(editDeleteFailed; Rec."Edit Delete Failed")
                {
                    Caption = 'Edit Delete Failed';
                }
                field(editDeleteFailureReason; Rec."Edit Delete Failure Reason")
                {
                    Caption = 'Edit Delete Failure Reason';
                }
                field(formattedAmount; FormatAmount(Rec."Amount"))
                {
                    ApplicationArea = All;
                    Caption = 'Formatted Amount';
                }
                //SRBC-439 End 
            }
        }
    }

    trigger OnOpenPage()
    var
        myInt: Integer;
    begin
        //Rec.SetCurrentKey("Posting Date", "Entry No.");
    end;

    // trigger OnAfterGetRecord()
    // var
    //     myInt: Integer;
    // begin
    //     Rec.SetCurrentKey("Posting Date", "Entry No.");
    // end;

    // trigger OnAfterGetCurrRecord()
    // var
    //     myInt: Integer;
    // begin
    //     Rec.SetCurrentKey("Posting Date", "Entry No.");
    // end;

    //SRBC-439 Start
    //Formatting the amount field
    procedure FormatAmount(Amount: Decimal): Text
    var
        FormattedText: Text;
    begin
        if Amount < 0 then
            FormattedText := StrSubstNo('($%1)', Format(Abs(Amount), 0, '<Precision,2><Standard Format,0>'))
        else
            FormattedText := StrSubstNo('$%1', Format(Amount, 0, '<Precision,2><Standard Format,0>'));
        exit(FormattedText);
    end;
    //SRBC-439 End
}
