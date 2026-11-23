//SRBC-480-SY-01042026-Created this codeunit for updates CLE fields-Payment Status, Status, Processing Status, Transaction Type on single place
//SRBC-480-AM 13042026 - Did changes in the procedure HandleCLEStatusOnBeforeInsert
//SRBC-483 - AM - 22042026 - Did changes in the procedure HandleCLEStatusOnBeforeModify to update the Status, Payment Status, Processing status, Transaction type and Reversed of CLE for Disput lost
//SRBC-352 - AM - 28042026 - Created a new procedure UpdateFreqOnJournalOnBeforeInsert and called it on the event onBeforeInsert of Gen Jnl line.
//SRBC-553 - SY - 19112026 - Did changes in the procedure HandleCLEStatusOnBeforeInsert to update the status on entries created through Agreement transfre
codeunit 50130 CustLedgerEntryStatusHandler
{
    trigger OnRun()
    begin

    end;

    var

    //OnAfterInsertEvent-CLE
    procedure UpdateCLEStatusfields(var CustLedgEntry_vRec: Record "Cust. Ledger Entry")
    begin
        if (CustLedgEntry_vRec."Document Type" = CustLedgEntry_vRec."Document Type"::Invoice) and (CustLedgEntry_vRec.Reversed = false) then begin
            CustLedgEntry_vRec.CalcFields(Amount, "Remaining Amount");
            if not CustLedgEntry_vRec.Open then
                CustLedgEntry_vRec.Validate("Payment Status", CustLedgEntry_vRec."Payment Status"::Paid)
            else
                if CustLedgEntry_vRec."Remaining Amount" = CustLedgEntry_vRec.Amount then
                    if CustLedgEntry_vRec."Returned Payment" then
                        CustLedgEntry_vRec.Validate("Payment Status", CustLedgEntry_vRec."Payment Status"::"Unpaid(Returned)")
                    else
                        CustLedgEntry_vRec.Validate("Payment Status", CustLedgEntry_vRec."Payment Status"::Unpaid)
                else
                    CustLedgEntry_vRec.Validate("Payment Status", CustLedgEntry_vRec."Payment Status"::"Partial Payment");
            CustLedgEntry_vRec.Validate("Processing Status", CustLedgEntry_vRec."Processing Status"::Processed);
            CustLedgEntry_vRec.Validate(Status, CustLedgEntry_vRec.Status::Processed);
        end;
    end;

    //OnAfterInsertEvent-CLE
    procedure MarkPaymentAsDepositInProgress(var Rec: Record "Cust. Ledger Entry")
    var
        UpdateCLE: Record "Cust. Ledger Entry";
    begin
        UpdateCLE.Reset();
        UpdateCLE.SetRange("Entry No.", Rec."Entry No.");
        UpdateCLE.SetRange("Document Type", UpdateCLE."Document Type"::Payment);
        UpdateCLE.SetFilter("Charge/Payment Type", '%1|%2|%3', 'CHECK', 'CASHIERS C', 'MONEY ORDE');
        UpdateCLE.SetFilter("Payment Method Code", '%1|%2|%3', 'CHECK', 'CASHIERS C', 'MONEY ORDE');
        UpdateCLE.SetRange(sr_Deposited, false);
        UpdateCLE.SetRange("Check NSF", false);
        UpdateCLE.SetRange(Reversed, false);
        if UpdateCLE.FindFirst() then begin
            Rec.Validate("Processing Status", Rec."Processing Status"::"Payment Deposit In Progress");
            Rec.Validate(Status, Rec.Status::Initiated);
            Rec.Validate("Payment Status", Rec."Payment Status"::Undeposited);
        end;
    end;

    //OnBeforeInsertEvent
    procedure HandleCLEStatusOnBeforeInsert(var Rec: Record "Cust. Ledger Entry")
    var
        SalonSetup: Record "Salon Republic Setup"; //SRBC-553
    begin
        if not SalonSetup.Get() then //SRBC-553
            exit;
        if (Rec."Recipient Bank Account" <> '') or (Rec."Recipient Bank Account Portal" <> '') then begin
            if (Rec."Document Type" = Rec."Document Type"::Payment) and (Rec."Payment Method Code" = 'E-PAYMENT') and
            (not Rec.Reversed) and (Rec."Charge/Payment Type" = 'E-PAYMENT') and (not Rec."Stripe Invoice Created") and
            (Rec."Epayment Schedule") and not IsNullGuid(Rec."Banking Account Info") then begin//05052025
                Rec.Validate(Status, Rec.Status::Initiated);
                Rec.Validate("Processing Status", Rec."Processing Status"::"Sent From CRM To BC");//05052025
            end;//05052025
        end;
        if (Rec."Document Type" = Rec."Document Type"::Refund) and (Rec."Charge/Payment Type" = 'CHECK') and (Rec."Payment Method Code" = 'CHECK') then begin
            if (not Rec."Edit Charge") and (not Rec."Edit Payment") and (not Rec."Edit Discount") and (not Rec."Delete Charge") and (not Rec."Delete Payment") and (not Rec."Delete Discount") then begin //SRBC-480 AM 13042026
                Rec.Validate("Payment Status", Rec."Payment Status"::"Pending Settlement");
                Rec.Validate("Processing Status", Rec."Processing Status"::"Check Refund In Progress");
                Rec.Validate(Status, Rec.Status::Initiated);
            end; //SRBC-480 AM 13042026
        end;
        if (Rec."Document Type" = Rec."Document Type"::Refund) and (Rec."Payment Method Code" = 'E-PAYMENT') and (Rec."Charge/Payment Type" = 'E-PAYMENT') then begin
            if (not Rec."Edit Charge") and (not Rec."Edit Payment") and (not Rec."Edit Discount") and (not Rec."Delete Charge") and (not Rec."Delete Payment") and (not Rec."Delete Discount") then begin //SRBC-480 AM 13042026
                Rec.Validate("Payment Status", Rec."Payment Status"::"Submission Pending");
                Rec.Validate(Status, Rec.Status::Initiated);
                Rec.Validate("Processing Status", Rec."Processing Status"::"Sent From CRM To BC");
            end; //SRBC-480 AM 13042026
        end;
        if Rec."Document Type" = Rec."Document Type"::"Credit Memo" then begin
            if (not Rec."Edit Charge") and (not Rec."Edit Payment") and (not Rec."Edit Discount") and (not Rec."Delete Charge") and (not Rec."Delete Payment") and (not Rec."Delete Discount") then begin //SRBC-480 AM 13042026
                Rec.Validate("Payment Status", Rec."Payment Status"::Settled);
                Rec.Validate("Processing Status", Rec."Processing Status"::Processed);
                Rec.Validate(Status, Rec.Status::Processed);
            end; //SRBC-480 AM 13042026
        end;
        if (Rec."Document Type" = Rec."Document Type"::Refund) and (Rec."Charge/Payment Type" = 'DOCUSIGN CREDIT/DEBIT') and (Rec."Payment Method Code" = 'DOCUSIGN') then
            if (not Rec."Edit Charge") and (not Rec."Edit Payment") and (not Rec."Edit Discount") and (not Rec."Delete Charge") and (not Rec."Delete Payment") and (not Rec."Delete Discount") then //SRBC-480 AM 13042026
                Rec.Validate("Payment Status", Rec."Payment Status"::"Pending Settlement");
        if (Rec."Document Type" = Rec."Document Type"::Payment) and (Rec."Charge/Payment Type" = 'E-PAYMENT') and (Rec."Payment Method Code" = 'E-PAYMENT') then begin
            if not Rec.IsBCGuid then
                Rec.Validate("Processing Status", Rec."Processing Status"::"Sent From CRM To BC")
            else
                if (not Rec."Edit Charge") and (not Rec."Edit Payment") and (not Rec."Edit Discount") and (not Rec."Delete Charge") and (not Rec."Delete Payment") and (not Rec."Delete Discount") then
                    Rec.Validate("Processing Status", Rec."Processing Status"::"BC Payment");
            if (not Rec."Edit Charge") and (not Rec."Edit Payment") and (not Rec."Edit Discount") and (not Rec."Delete Charge") and (not Rec."Delete Payment") and (not Rec."Delete Discount") then
                Rec.Validate(Status, Rec.Status::Initiated);
            if (not Rec."Edit Charge") and (not Rec."Edit Payment") and (not Rec."Edit Discount") and (not Rec."Delete Charge") and (not Rec."Delete Payment") and (not Rec."Delete Discount") then
                Rec.Validate("Payment Status", Rec."Payment Status"::"Submission Pending");
        end;
        if (Rec."Document Type" = Rec."Document Type"::Payment) and (Rec."Charge/Payment Type" = 'DOCUSIGN CREDIT/DEBIT') and (Rec."Payment Method Code" = 'DOCUSIGN') then begin
            if (not Rec."Edit Charge") and (not Rec."Edit Payment") and (not Rec."Edit Discount") and (not Rec."Delete Charge") and (not Rec."Delete Payment") and (not Rec."Delete Discount") then begin //SRBC-480 AM 13042026
                Rec.Validate("Payment Status", Rec."Payment Status"::Settled);
                Rec.Validate("Processing Status", Rec."Processing Status"::Processed);
                Rec.Validate(Status, Rec.Status::Processed);
            end; //SRBC-480 AM 13042026
        end;
        //SRBC-553 Start
        if (Rec."Document Type" = Rec."Document Type"::Payment) or (Rec."Document Type" = Rec."Document Type"::Refund) or (Rec."Document Type" = Rec."Document Type"::"Credit Memo") then begin
            if (Rec."Charge/Payment Type" = SalonSetup."Balance Transfer CR") or (Rec."Charge/Payment Type" = SalonSetup."Balance Transfer DR") then begin
                Rec.Validate("Payment Status", Rec."Payment Status"::Settled);
                Rec.Validate("Processing Status", Rec."Processing Status"::Processed);
                Rec.Validate(Status, Rec.Status::Processed);
            end;
        end;
        //SRBC-553 End
    end;

    //OnBeforeModifyEvent
    procedure HandleCLEStatusOnBeforeModify(var Rec: Record "Cust. Ledger Entry")
    var
        RefundCLE: Record "Cust. Ledger Entry";//SRBC-483
        PaymentCLE: Record "Cust. Ledger Entry";//SRBC-483
    begin
        // if (Rec."Document Type" = Rec."Document Type"::Payment) and (Rec."Payment Method Code" = 'E-PAYMENT') and (Rec."Charge/Payment Type" = 'E-PAYMENT') then begin //SRBC-483
        if (Rec."Document Type" = Rec."Document Type"::Payment) and (Rec."Payment Method Code" = 'E-PAYMENT') and (Rec."Charge/Payment Type" = 'E-PAYMENT') and (Rec."Stripe Payment Status" <> Rec."Stripe Payment Status"::dispute_lost) then begin //SRBC-483
            if Rec."Stripe Payment Status" = Rec."Stripe Payment Status"::pending then begin
                Rec.Validate("Payment Status", Rec."Payment Status"::"Pending Settlement");
                Rec.Validate("Processing Status", Rec."Processing Status"::"Payment In Progress At Stripe");
                Rec.Validate(Status, Rec.Status::Processing);
            end else
                if Rec."Stripe Payment Status" = Rec."Stripe Payment Status"::succeeded then begin
                    Rec.Validate("Payment Status", Rec."Payment Status"::Settled);
                    Rec.Validate("Processing Status", Rec."Processing Status"::Processed);
                    Rec.Validate(Status, Rec.Status::Processed);
                end else
                    if Rec."Stripe Payment Status" = Rec."Stripe Payment Status"::failed then begin
                        Rec.Validate("Processing Status", Rec."Processing Status"::Failed);
                        Rec.Validate(Status, Rec.Status::Failed);
                        if Rec."Reversed by Entry No." <> 0 then
                            Rec.Validate("Payment Status", Rec."Payment Status"::Returned)
                        else if Rec."Reversed Entry No." <> 0 then
                            Rec.Validate("Payment Status", Rec."Payment Status"::"Returned Payment");
                    end;
        end;
        // SRBC-483 Start
        if (Rec."Document Type" = Rec."Document Type"::Payment) and (Rec."Stripe Payment Status" = Rec."Stripe Payment Status"::dispute_lost) and (Rec.Reversed) then begin
            Rec.Validate("Payment Status", Rec."Payment Status"::Returned);
            Rec.Validate(Status, Rec.Status::Failed);
            Rec.Validate("Processing Status", Rec."Processing Status"::Failed);
            Rec.Validate("Transaction Type", Rec."Transaction Type"::Payment);
        end;
        //SY 28042026 Start
        if (Rec."Document Type" = Rec."Document Type"::Refund) and (Rec."Dispute Lost Payment Entry No." <> 0) then
            if PaymentCLE.Get(Rec."Dispute Lost Payment Entry No.") then
                if (PaymentCLE."Document Type" = PaymentCLE."Document Type"::Payment) or (PaymentCLE."Stripe Payment Status" = PaymentCLE."Stripe Payment Status"::dispute_lost) then
                    if not PaymentCLE.Open then
                        if not Rec.Reversed then
                            Rec.Validate(Reversed, true);
        //SY 28042026 End
        if (Rec."Document Type" = Rec."Document Type"::Refund) and (Rec."Payment Method Code" = 'E-PAYMENT') and (Rec."Charge/Payment Type" = 'E-PAYMENT') and (Rec."Stripe Payment Status" <> Rec."Stripe Payment Status"::dispute_lost) then begin
            // SRBC-483 End
            if Rec."Stripe Refund Status" = 'pending' then begin
                Rec.Validate("Payment Status", Rec."Payment Status"::"Pending Settlement");
                Rec.Validate("Processing Status", Rec."Processing Status"::"Payment In Progress At Stripe");
                Rec.Validate(Status, Rec.Status::Processing);
            end else if Rec."Stripe Refund Status" = 'succeeded' then begin
                Rec.Validate("Payment Status", Rec."Payment Status"::Settled);
                Rec.Validate("Processing Status", Rec."Processing Status"::Processed);
                Rec.Validate(Status, Rec.Status::Processed);
            end else
                if Rec."Stripe Refund Status" = 'failed' then begin
                    Rec.Validate("Payment Status", Rec."Payment Status"::Returned);
                    Rec.Validate("Processing Status", Rec."Processing Status"::Failed);
                    Rec.Validate(Status, Rec.Status::Failed);
                end;
        end;
        // if (Rec."Document Type" = Rec."Document Type"::Refund) and (Rec."Payment Method Code" = 'CHECK') and (Rec."Charge/Payment Type" = 'CHECK') then begin //SRBC-483
        if (Rec."Document Type" = Rec."Document Type"::Refund) and (Rec."Payment Method Code" = 'CHECK') and (Rec."Charge/Payment Type" = 'CHECK') and (Rec."Stripe Payment Status" <> Rec."Stripe Payment Status"::dispute_lost) then begin //SRBC-483
            if Rec."Payment Status" = Rec."Payment Status"::Settled then begin
                Rec.Validate("Processing Status", Rec."Processing Status"::Processed);
                Rec.Validate(Status, Rec.Status::Processed);
            end else
                if Rec."Payment Status" = Rec."Payment Status"::"Pending Settlement" then begin
                    Rec.Validate("Processing Status", Rec."Processing Status"::"Check Refund In Progress");
                    Rec.Validate(Status, Rec.Status::Initiated);
                end;
        end;
    end;

    procedure SetReversedCLEAsProcessedAdjustment(var CustLedgerEntry: Record "Cust. Ledger Entry")
    begin
        CustLedgerEntry.Validate("Transaction Type", CustLedgerEntry."Transaction Type"::Adjustment);
        CustLedgerEntry.Validate("Payment Status", CustLedgerEntry."Payment Status"::Adjustment);
        CustLedgerEntry.Validate(Status, CustLedgerEntry.Status::Processed);
        CustLedgerEntry.Validate("Processing Status", CustLedgerEntry."Processing Status"::Processed);
    end;
    //SRBC-352 Start 
    procedure UpdateFreqOnJournalOnBeforeInsert(var Rec: Record "Gen. Journal Line")
    var
        FreqMappingSetup: Record "Frequency Mapping Setup";
    begin
        FreqMappingSetup.Reset();
        FreqMappingSetup.SetRange("Template Name", Rec."Journal Template Name");
        FreqMappingSetup.SetRange("Batch Name", Rec."Journal Batch Name");
        if FreqMappingSetup.FindFirst() then begin
            if Rec."Frequency" = Rec."Frequency"::" " then
                Rec.Validate(Frequency, FreqMappingSetup.Frequency);
        end;
    end;
    //SRBC-352 End
}