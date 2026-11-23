//SRBC-422-SY-05022026-Created codeunit before reverse
//SRBC-483-SY-14042026-Created procedure-ProcessStripeDisputeLostRefundJournal, CreateReturnedPaymentFeeJournalLine for create refund and Invoice Journal and post
//SRBC-483-SY-14042026-Created procedure-PostRefundForStripeDisputeLost, PostReturnPaymentJouranl for post refund and invoice Journal after create both Journal Refund & Invoice
//SRBC-483-SY-28042026-Added evnts-OnAfterCopyCustLedgerEntryFromCVLedgEntryBuffer, OnApplyCustLedgEntryOnBeforeCopyFromCVLedgEntryBuffer for update reversed boolean of payment entry
//SRBC-483-SY-29042026-Did changes on prcedure-CreateRefunJounalDisputLost, PostRefundForStripeDisputeLost for flow template or batch name from salon setup
codeunit 50127 "Reconcile Bank Acc Ledg Entry"
{
    // procedure FindBankAccountLedgerEntry(Rec: Record "Cust. Ledger Entry")
    // var
    //     BankAccLedgEntry: Record "Bank Account Ledger Entry";
    //     BankAccStatement: Record "Bank Account Statement";
    //     BankAccStatementLine: Record "Bank Account Statement Line";
    // begin
    //     CustLedgEntry := Rec;
    //     if (CustLedgEntry."Document Type" = CustLedgEntry."Document Type"::Payment) and (CustLedgEntry."Bal. Account Type" = CustLedgEntry."Bal. Account Type"::"Bank Account") then begin
    //         BankAccLedgEntry.Reset();
    //         SetFiltersOnBankAccLedgEntry(BankAccLedgEntry);
    //         if BankAccLedgEntry.FindFirst() then begin
    //             BankAccStatement.Reset();
    //             BankAccStatement.SetRange("Bank Account No.", BankAccLedgEntry."Bank Account No.");
    //             BankAccStatement.SetRange("Statement No.", BankAccLedgEntry."Statement No.");
    //             if BankAccStatement.FindFirst() then
    //                 UndoReconcileBankStatement(BankAccStatement);
    //         end;
    //     end;
    // end;

    // procedure SetFiltersOnBankAccLedgEntry(var BankAccountLedgerEntry: Record "Bank Account Ledger Entry")
    // begin
    //     BankAccountLedgerEntry.SetRange("Document Type", CustLedgEntry."Document Type");
    //     BankAccountLedgerEntry.SetRange("Document No.", CustLedgEntry."Document No.");
    //     BankAccountLedgerEntry.SetRange("Transaction No.", CustLedgEntry."Transaction No.");
    //     BankAccountLedgerEntry.SetRange(Open, false);
    // end;

    // procedure UndoReconcileBankStatement(var BankAccountStatement: Record "Bank Account Statement")
    // var
    //     BankAccReconciliation: Record "Bank Acc. Reconciliation";
    //     StatementNo: Code[20];
    //     UndoBankStatement: Codeunit "Undo Bank Statement (Yes/No)";
    // begin
    //     StatementNo := UndoBankStatement.UndoBankAccountStatement(BankAccountStatement);
    //     DeleteReconcileBankStatement(BankAccountStatement, StatementNo);
    // end;

    // procedure DeleteReconcileBankStatement(BankAccountStatement: Record "Bank Account Statement"; StatementNo: Code[20])
    // var
    //     BankAccReconciliation: Record "Bank Acc. Reconciliation";
    //     BankAccReconciliationLine: Record "Bank Acc. Reconciliation Line";
    // begin
    //     if BankAccReconciliation.Get(BankAccReconciliation."Statement Type"::"Bank Reconciliation", BankAccountStatement."Bank Account No.", StatementNo) then
    //         BankAccReconciliation.Delete(true);
    // end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Reversal-Post", OnRunOnBeforeCheckEntries, '', false, false)]
    // local procedure "Reversal-Post_OnRunOnBeforeCheckEntries"(var ReversalEntry: Record "Reversal Entry")
    // var
    //     CustLedgEntry: Record "Cust. Ledger Entry";
    //     SingleInstanceMgmt: Codeunit "Single Instance Mgt.";
    // begin
    //     if SingleInstanceMgmt.CheckSkipReconcileBankAccLedgEntry() then begin
    //         CustLedgEntry.Reset();
    //         CustLedgEntry.SetRange("Transaction No.", ReversalEntry."Transaction No.");
    //         if CustLedgEntry.FindFirst() then
    //             FindBankAccountLedgerEntry(CustLedgEntry);
    //     end;
    // end;

    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Undo Bank Statement (Yes/No)", OnUndoBankAccountLedgerEntryOnBeforeBankAccountLedgerEntryModify, '', false, false)]
    // local procedure "Undo Bank Statement (Yes/No)_OnUndoBankAccountLedgerEntryOnBeforeBankAccountLedgerEntryModify"(var BankAccountLedgerEntry: Record "Bank Account Ledger Entry")
    // var
    //     BankAccReconcileLine_lRec: Record "Bank Acc. Reconciliation Line";
    //     BankAccReconciliationLinePage: Page "Bank Acc. Reconciliation Lines";
    // begin
    //     BankAccReconcileLine_lRec.Reset();
    //     BankAccReconcileLine_lRec.SetRange("Statement Type", BankAccReconcileLine_lRec."Statement Type"::"Bank Reconciliation");
    //     BankAccReconcileLine_lRec.SetRange("Bank Account No.", BankAccountLedgerEntry."Bank Account No.");
    //     BankAccReconcileLine_lRec.SetRange("Statement No.", BankAccountLedgerEntry."Statement No.");
    //     if BankAccReconcileLine_lRec.FindFirst() then begin
    //         BankAccReconciliationLinePage.SetRecord(BankAccReconcileLine_lRec);
    //         BankAccReconciliationLinePage.LookupMode(true);
    //         BankAccReconciliationLinePage.Editable(true);
    //         BankAccReconciliationLinePage.Update();
    //     end;
    // end;
    //SRBC-483 Start
    procedure ProcessStripeDisputeLostRefundJournal(CustLedgerEntry: Record "Cust. Ledger Entry")
    var
        GenJnlBatch: Record "Gen. Journal Batch";
        SRSetup: Record "Salon Republic Setup";
        NoSeriesMgt: Codeunit "No. Series";
        LineNo: Integer;
        DocumentNo: Code[20];
        CheckNSFAndEpayReverse: codeunit "Check NSF & Epay Reverse";
        JnlCreated: Boolean;
        JnlPosted: Boolean;
        ReturnedInvoice: Boolean;
        UnApplyCLE: Codeunit "UnApply Entries";
        UnAppliedCLE: Boolean;
        SingleIntance: Codeunit "Single Instance Mgt.";
    begin
        SingleIntance.SetRefundGenCreationforDisputeLost(true);
        UnApplyCLE.UnApplyCustLedEntries(CustLedgerEntry);
        //Insert Refund Jnl
        JnlCreated := CreateRefunJounalDisputLost(CustLedgerEntry);
        //Insert Invoice Jnl
        ReturnedInvoice := CreateReturnedInvoiceJournal(CustLedgerEntry);
        Commit();
        // Post journal
        if JnlCreated then
            JnlPosted := PostRefundForStripeDisputeLost(CustLedgerEntry."Journal Templ. Name", CustLedgerEntry."Journal Batch Name", CustLedgerEntry."Entry No.");
        if JnlPosted and ReturnedInvoice then
            PostInvoiceForStripeDisputeLost();
        SingleIntance.SetRefundGenCreationforDisputeLost(false);
    end;

    [TryFunction]
    procedure CreateRefunJounalDisputLost(CustLedgerEntry: Record "Cust. Ledger Entry")
    var
        GenJnlBatch: Record "Gen. Journal Batch";
        SRSetup: Record "Salon Republic Setup";
        NoSeriesMgt: Codeunit "No. Series";
        LineNo: Integer;
        DocumentNo: Code[20];
        CheckNSFAndEpayReverse: codeunit "Check NSF & Epay Reverse";
    begin
        SRSetup.Get();
        DocumentNo := '';
        if CustLedgerEntry."Stripe Payment Status" <> CustLedgerEntry."Stripe Payment Status"::dispute_lost then
            exit;
        GenJnlLine.Reset();
        GenJnlLine.SetRange("Journal Template Name", SRSetup."Refund Template");
        GenJnlLine.SetRange("Journal Batch Name", SRSetup."Refund Batch");
        if GenJnlLine.FindLast() then
            LineNo := GenJnlLine."Line No." + 10000
        else
            LineNo := 10000;
        GenJnlBatch.Get(SRSetup."Refund Template", SRSetup."Refund Batch");
        GenJnlBatch.TestField("No. Series");
        DocumentNo := NoSeriesMgt.GetNextNo(GenJnlBatch."No. Series", WorkDate(), false);
        // Create Refund Journal Line 
        GenJnlLine.Init();
        GenJnlLine.Validate("Journal Template Name", SRSetup."Refund Template");
        GenJnlLine.Validate("Journal Batch Name", SRSetup."Refund Batch");
        GenJnlLine.Validate("Line No.", LineNo);
        if CustLedgerEntry."Stripe Payment Status Date" <> 0D then
            GenJnlLine.Validate("Posting Date", CustLedgerEntry."Stripe Payment Status Date")
        else
            GenJnlLine.Validate("Posting Date", Today);
        GenJnlLine.Validate("Document Type", GenJnlLine."Document Type"::Refund);
        GenJnlLine.Validate("Document No.", DocumentNo);
        GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::Customer);
        GenJnlLine.Validate("Account No.", CustLedgerEntry."Customer No.");
        GenJnlLine.Validate(Description, CustLedgerEntry.Description);
        GenJnlLine.Validate("External Document No.", CustLedgerEntry."External Document No.");
        GenJnlLine.Validate("Payment Method Code", CustLedgerEntry."Payment Method Code");
        GenJnlLine.Validate("Recipient Bank Account", CustLedgerEntry."Recipient Bank Account");
        GenJnlLine.Validate("Banking Account Info", CustLedgerEntry."Banking Account Info");
        GenJnlLine.Validate("Payment Intent ID", CustLedgerEntry."Payment Intent ID");
        CustLedgerEntry.CalcFields(Amount);
        GenJnlLine.Validate(Amount, Abs(CustLedgerEntry.Amount));
        GenJnlLine.Validate("Applies-to Doc. Type", GenJnlLine."Applies-to Doc. Type"::Payment);
        GenJnlLine.Validate("Applies-to Doc. No.", CustLedgerEntry."Document No.");
        GenJnlLine.Validate("Bal. Account Type", GenJnlBatch."Bal. Account Type");
        GenJnlLine.Validate("Bal. Account No.", GenJnlBatch."Bal. Account No.");
        GenJnlLine.Validate("Dispute Lost Payment Entry No.", CustLedgerEntry."Entry No.");
        GenJnlLine.Insert(true);
    end;

    [TryFunction]
    procedure CreateReturnedInvoiceJournal(CLE: Record "Cust. Ledger Entry")
    var
        SalonRepubliSetup_lRec: Record "Salon Republic Setup";
        GJLineRec_lRec: Record "Gen. Journal Line";
        TempGJLineRec_lRec: Record "Gen. Journal Line" temporary;
        LineNo_lInt: Integer;
        // CLE_lRec: Record "Cust. Ledger Entry";
        NoSeries_lCdu: Codeunit "No. Series";
        GenJnlBatch_lRec: Record "Gen. Journal Batch";
        NoSeriesBatch: Codeunit "No. Series - Batch";
        NextDocNo_lCod: Code[20];
        CustNo_lCod: Code[20];
        BalAccNo_lCod: Code[20];
        Customer_lRec: Record Customer;
        GenJnlPostBatch_lCdu: Codeunit "Gen. Jnl.-Post Batch";
        Lbl_1: Label 'Returned payment fee for ';
        // Lbl_2: Label 'Returned Payment Fee ';
        // Lbl_3: Label 'Sales Journal Line is Created';
        GenJnlBatchPostErrorHandling: Codeunit "Gen Batch Post Error Handling";
        GenJnlBatch: Record "Gen. Journal Batch";
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
    // SICU: Codeunit "Single Instance Mgt.";
    begin
        SalonRepubliSetup_lRec.Get();
        SalonRepubliSetup_lRec.TestField("Return Fee Template");
        SalonRepubliSetup_lRec.TestField("Return Fee Batch");
        GenJnlBatch_lRec.Get(SalonRepubliSetup_lRec."Return Fee Template", SalonRepubliSetup_lRec."Return Fee Batch");
        Customer_lRec.Reset();
        Customer_lRec.get(CLE."Customer No.");
        CustNo_lCod := Customer_lRec."No.";
        GJLineRec_lRec.Reset();
        GJLineRec_lRec.SetRange("Journal Template Name", SalonRepubliSetup_lRec."Return Fee Template");
        GJLineRec_lRec.SetRange("Journal Batch Name", SalonRepubliSetup_lRec."Return Fee Batch");
        if GJLineRec_lRec.FindLast() then begin
            LineNo_lInt := GJLineRec_lRec."Line No." + 10000;
            NextDocNo_lCod := NoSeriesBatch.SimulateGetNextNo(GenJnlBatch_lRec."No. Series", TODAY, GJLineRec_lRec."Document No.");
        end else
            LineNo_lInt := 10000;

        if GenJnlBatch_lRec.Get(SalonRepubliSetup_lRec."Return Fee Template", SalonRepubliSetup_lRec."Return Fee Batch") then
            BalAccNo_lCod := GenJnlBatch_lRec."Bal. Account No.";
        if NextDocNo_lCod = '' then
            NextDocNo_lCod := NoSeries_lCdu.GetNextNo(GenJnlBatch_lRec."No. Series", TODAY);
        NewGJLine_lRec.Init();
        NewGJLine_lRec.Validate("Journal Template Name", SalonRepubliSetup_lRec."Return Fee Template");
        NewGJLine_lRec.Validate("Journal Batch Name", SalonRepubliSetup_lRec."Return Fee Batch");
        NewGJLine_lRec.Validate("Line No.", LineNo_lInt);
        if CLE."Stripe Payment Status Date" <> 0D then
            NewGJLine_lRec.Validate("Posting Date", CLE."Stripe Payment Status Date")
        else
            NewGJLine_lRec.Validate("Posting Date", Today);
        NewGJLine_lRec.Validate("Document Type", NewGJLine_lRec."Document Type"::Invoice);
        NewGJLine_lRec.Validate("Document No.", NextDocNo_lCod);
        NewGJLine_lRec.Validate("Account Type", NewGJLine_lRec."Account Type"::Customer);
        NewGJLine_lRec.Validate("Account No.", CustNo_lCod);
        NewGJLine_lRec.Validate(Sr_Description, (Lbl_1 + CLE."External Document No."));  //SRBC-210
        if CLE."Stripe Payment Method Type" = CLE."Stripe Payment Method Type"::"Bank Account" then begin
            if SalonRepubliSetup_lRec."Return Fee Amt - Bank Account" = 0 then
                exit;
            if SalonRepubliSetup_lRec."Return Fee - Bank Account" then
                NewGJLine_lRec.Validate(Amount, SalonRepubliSetup_lRec."Return Fee Amt - Bank Account")
            else
                exit;
        end else begin
            if CLE."Stripe Payment Method Type" = CLE."Stripe Payment Method Type"::Card then begin
                if SalonRepubliSetup_lRec."Return Fee Amount - Card" = 0 then
                    exit;
                if SalonRepubliSetup_lRec."Return Fee - Card" then
                    NewGJLine_lRec.Validate(Amount, SalonRepubliSetup_lRec."Return Fee Amount - Card")
                else
                    exit;
            end;
        end;
        NewGJLine_lRec.Validate("Bal. Account Type", NewGJLine_lRec."Bal. Account Type"::"G/L Account");
        NewGJLine_lRec.Validate("Bal. Account No.", BalAccNo_lCod);
        NewGJLine_lRec.Validate("Agreement ID", CLE."Agreement ID");
        NewGJLine_lRec.Validate(License, CLE.License);
        NewGJLine_lRec.Validate("Charge Payment Type", SalonRepubliSetup_lRec."RETURNED PAYMENT FEE");
        NewGJLine_lRec.Validate("Dispute Lost Payment Entry No.", CLE."Entry No.");
        NewGJLine_lRec.Insert(true);
    end;

    procedure PostRefundForStripeDisputeLost(TemplateName: Code[20]; JournalBatchName: Code[20]; EntryNo: Integer): Boolean
    var
        GenJnlLine: Record "Gen. Journal Line";
        GenJnlBatch: Record "Gen. Journal Batch";
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
        CustomBatchPost: Codeunit "Gen Batch Post Error Handling";
        PostResult: Dictionary of [Integer, Text];
        _SalesGenJnlPost_bool: Boolean;
        _CustLedgEntry: Record "Cust. Ledger Entry";
        SalonRepubliSetup_lRec: Record "Salon Republic Setup";
        IsHandled: Boolean;
    begin
        SalonRepubliSetup_lRec.Get();
        GenJnlLine.Reset();
        GenJnlLine.SetRange("Journal Template Name", SalonRepubliSetup_lRec."Refund Template");
        GenJnlLine.SetRange("Journal Batch Name", SalonRepubliSetup_lRec."Refund Batch");
        if GenJnlLine.FindFirst() then
            if GenJnlBatch.Get(SalonRepubliSetup_lRec."Refund Template", SalonRepubliSetup_lRec."Refund Batch") then
                if GenJnlBatch."Skip Error lines" then begin
                    // Custom posting
                    CustomBatchPost.GenJnlPostProcess(GenJnlLine, false, GenJnlPostBatch);
                    _CustLedgEntry.Reset();
                    _CustLedgEntry.SetRange("Document Type", _CustLedgEntry."Document Type"::Refund);
                    _CustLedgEntry.SetRange("Dispute Lost Payment Entry No.", EntryNo);
                    if _CustLedgEntry.FindFirst() then
                        exit(true)
                    else
                        exit(false);
                end else begin
                    // Standard posting
                    if GenJnlPostBatch.Run(GenJnlLine) then;
                    _CustLedgEntry.Reset();
                    _CustLedgEntry.SetRange("Document Type", _CustLedgEntry."Document Type"::Refund);
                    _CustLedgEntry.SetRange("Dispute Lost Payment Entry No.", EntryNo);
                    if _CustLedgEntry.FindFirst() then
                        exit(true)
                    else
                        exit(false);
                end;
    end;

    procedure PostInvoiceForStripeDisputeLost()
    var
        SalonRepubliSetup_lRec: Record "Salon Republic Setup";
        GenJnlBatch: Record "Gen. Journal Batch";
        CustomBatchPost: Codeunit "Gen Batch Post Error Handling";
        IsHandled: Boolean;
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";
    begin
        SalonRepubliSetup_lRec.Get();
        if SalonRepubliSetup_lRec."Auto Post Return Fee" then begin
            Clear(GenJnlBatch);
            if GenJnlBatch.Get(NewGJLine_lRec."Journal Template Name", NewGJLine_lRec."Journal Batch Name") then
                if GenJnlBatch."Skip Error lines" then
                    CustomBatchPost.PostGenJnlBatch(NewGJLine_lRec, IsHandled, GenJnlPostBatch)
                else
                    if not GenJnlPostBatch.Run(NewGJLine_lRec) then;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnApplyCustLedgEntryOnBeforeCopyFromCVLedgEntryBuffer, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnApplyCustLedgEntryOnBeforeCopyFromCVLedgEntryBuffer"(var OldCVLedgEntryBuf: Record "CV Ledger Entry Buffer"; AppliedAmount: Decimal; GenJournalLine: Record "Gen. Journal Line")
    var
        PaymentCLE: Record "Cust. Ledger Entry";
        RefundCLE: Record "Cust. Ledger Entry";
    begin
        if (GenJournalLine."Document Type" = GenJournalLine."Document Type"::Refund) and (GenJournalLine."Applies-to Doc. Type" = GenJournalLine."Applies-to Doc. Type"::Payment)
        and (GenJournalLine."Applies-to Doc. No." <> '') and (GenJournalLine."Dispute Lost Payment Entry No." <> 0) then
            if PaymentCLE.Get(GenJournalLine."Dispute Lost Payment Entry No.") then
                if (PaymentCLE."Document Type" = PaymentCLE."Document Type"::Payment) and (PaymentCLE."Stripe Payment Status" = PaymentCLE."Stripe Payment Status"::dispute_lost) then begin
                    SICU.ApplyRefundOnPayment(true);
                end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Cust. Ledger Entry", OnAfterCopyCustLedgerEntryFromCVLedgEntryBuffer, '', false, false)]
    local procedure T21_OnAfterCopyCustLedgerEntryFromCVLedgEntryBuffer(var CustLedgerEntry: Record "Cust. Ledger Entry"; CVLedgerEntryBuffer: Record "CV Ledger Entry Buffer");
    begin
        if SICU.CheckApplyRefundOnPayment() then
            if (CustLedgerEntry."Document Type" = CustLedgerEntry."Document Type"::Payment) and (CustLedgerEntry."Stripe Payment Status" = CustLedgerEntry."Stripe Payment Status"::dispute_lost) then begin
                CustLedgerEntry.Validate(Reversed, true);
                SendStripeMandateEmail(CustLedgerEntry);
                CustLedgerEntry.Validate("Email Sent", true);
                SICU.ApplyRefundOnPayment(false);
            end;
    end;

    procedure SendStripeMandateEmail(var CLE_lRec: Record "Cust. Ledger Entry")
    var
        TempEmailItem: Record "Email Item";
        Email: Codeunit Email;
        EmailMessage: Codeunit "Email Message";
        Receipent: List of [Text];
        EmailScenario: Enum "Email Scenario";
        SRSETUP: Record "Salon Republic Setup";
        EmailBody: Text;
        Subject: Text;
    begin
        SRSETUP.Get();
        AddEmailHeaderLine(EmailBody, SRSETUP, Subject);
        AddEmailBodyForStripeInvoiceFailure(CLE_lRec, EmailBody);
        EmailMessage.Create(SRSETUP."Alert Email Recipient", ' Stripe Payment Status Dispute Lost ' + '', EmailMessage.GetBody(), TRUE);
        EmailMessage.AppendToBody(StrSubstNo(EmailBody, UserId));
        Email.Send(EmailMessage);
    end;

    local procedure AddEmailHeaderLine(var EmailBody: Text; SalonSetup: Record "Salon Republic Setup"; Subject: Text)
    var
        myInt: Integer;
    begin
        EmailBody += 'Hi Team<b>' + '<b>,</br></br>';
        EmailBody += '<tr>';
        EmailBody += '<th> ' + '' + ' </th>';
        EmailBody += '</tr>';
    end;

    local procedure AddEmailBodyForStripeInvoiceFailure(CLE: Record "Cust. Ledger Entry"; var EmailBody: Text)
    var
        envoirmentinfor: Codeunit "Environment Information";
        Cust: Record Customer;
        StrLength: Integer;
        Contacts: Record Contact;
    begin
        Contacts.Reset();
        Contacts.SetRange("CRM Contact ID", CLE.License);
        if Contacts.FindFirst() then;
        EmailBody += '<table border ="1" style="border-collapse: collapse;" >';
        EmailBody += '<tr>';
        EmailBody += '<th style="text-align: left;"> BC Entry No.</th>';
        EmailBody += '<td style="font-weight: normal;">' + Format(CLE."Entry No.") + '</td>';
        EmailBody += '</tr>';
        EmailBody += '<tr>';
        EmailBody += '<th style="text-align: left;"> Agreement Name</th>';
        EmailBody += '<td style="font-weight: normal;">' + CLE."Customer Name" + '</td>';
        EmailBody += '</tr>';
        EmailBody += '<tr>';
        EmailBody += '<th style="text-align: left;"> Strip Customer ID</th>';
        EmailBody += '<td style="font-weight: normal;">' + Contacts."Stripe Customer ID" + '</td>';
        EmailBody += '</tr>';
        EmailBody += '<tr>';
        EmailBody += '<th style="text-align: left;"> License ID</th>';
        EmailBody += '<td style="font-weight: normal;">' + CLE.License + '</td>';
        EmailBody += '</tr>';
        EmailBody += '<tr>';
        EmailBody += '<th style="text-align: left;"> License Name</th>';
        EmailBody += '<td style="font-weight: normal;">' + Contacts.Name + '</td>';
        EmailBody += '</tr>';
        EmailBody += '<tr>';
        EmailBody += '<th style="text-align: left;"> Payment Method#</th>';
        EmailBody += '<td style="font-weight: normal;">' + CLE."Payment Method Code" + '</td>';
        EmailBody += '</tr>';
        EmailBody += '<tr>';
        EmailBody += '<th style="text-align: left;"> Payment Failure Code</th>';
        EmailBody += '<td style="white-space: nowrap; font-weight: normal;">' + CLE."Payment Status Failure Code" + '</td>';
        EmailBody += '</tr>';
        EmailBody += '<tr>';
        EmailBody += '<th style="text-align: left;"> Payment Failure Reason</th>';
        EmailBody += '<td style="white-space: nowrap; font-weight: normal;">' + CLE."Payment Status Failure Reason" + '</td>';
        EmailBody += '</tr>';
        EmailBody += '<tr>';
        EmailBody += '<th style="text-align: left;"> Environment</th>';
        EmailBody += '<td style="font-weight: normal;">' + envoirmentinfor.GetEnvironmentName() + '</td>';
        EmailBody += '</tr>';
        EmailBody += '</table>';
        EmailBody += '</br>';
    end;

    var
        CustLedgEntry: Record "Cust. Ledger Entry";
        GenJnlLine: Record "Gen. Journal Line";
        NewGJLine_lRec: Record "Gen. Journal Line";
        SICU: Codeunit "Single Instance Mgt.";
    //SRBC-483 End
}