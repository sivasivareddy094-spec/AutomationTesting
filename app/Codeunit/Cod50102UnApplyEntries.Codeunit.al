//SRBC-182 - 20241210 - SP - Refund Process change in BC - CRM
//                           - Created codeunit to auto unapply process
//SRBC-364 - 20250514 - AM - Added one more filter in InitiateUnApplyOperation to the Cust ledger entry on Document Type Credit memo
//SRBC-391 - 21072025 - SY - Did some changes in procedure - InitiateUnApplyOperation for skip posting date error
//SRBC-394 - 18082025 - SY - Created procedure - DeleteTransactions, UnApplyCustLedEntries, ReverseCLE, ReverseTransaction, UpdateTransAndPaymentStatus
//         - 21082025 - SY - Did changes on procedure - DeleteTransactions for skip Running Balance Calculation
//         - 28082025 - AM - Did Changes in procedure - UpdateTransAndPaymentStatus and remove the message call.
//SRBC-428 - SY - 19092025 - Did changes in procedure - ReverseTransaction, UpdateTransAndPaymentStatus for validate Transaction Type
//SRBC-446 - SY - 06112025 - Did changes on procedure - ReverseCLE and ReverseTransaction for skip posting future date
//SRBC-393 - SY - 03082026 - Added events-OnPrepareTempCustLedgEntryOnAfterSetFiltersByAppliesToId, OnPrepareTempCustLedgEntryOnAfterSetFilters for apply CLE
//SRBC-393 - SY - 09102026 - Did changes on OnPrepareTempCustLedgEntryOnAfterSetFiltersByAppliesToId, OnPrepareTempCustLedgEntryOnAfterSetFilters events, refund entry should apply on Credit Memo & Payment entry & it should not apply on those entry who have "Charge Category" Discount 
codeunit 50102 "UnApply Entries"
{
    Access = Public;
    Permissions = TableData "Cust. Ledger Entry" = rim, tabledata "Detailed Cust. Ledg. Entry" = rm,
    tabledata "G/L Entry" = rm, tabledata "Bank Account Ledger Entry" = rm;  //SRBC-394
    procedure InitiateUnApplyOperation(jsonPayload: Text): Text
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
        ReApplyEntries: Codeunit "ReApply Entries";
        EvalutedValue, JsonString : Text;
        EntryNo: Integer;
        JsonObject, JsonObject2 : JsonObject;
        JsonArray: JsonArray;
        JsonToken: JsonToken;
        JsontokenValu2, JsonTokenType2 : JsonToken;
        Error1Msg: Label 'Entry Number cannot be zero.';
        Error2Msg: Label 'Customer Ledger Entry not found.';
        ApplicationEntryNo_gInt: Integer;
        IsApplied_gBln: Boolean;
        CustEntryApplyPostedEntriesGlobal: Codeunit "CustEntry-Apply Posted Entries";
        SICU: Codeunit "Single Instance Mgt.";//SRBC-391
    begin
        if not JsonObject.ReadFrom(jsonPayload) then
            exit('Invalid JSON format.');

        JsonObject.Get('refundEntries', JsonToken);
        JsonString := DelChr(Format(JsonToken), '<>', '"');
        if JsonArray.ReadFrom(JsonString) then
            foreach JsontokenValu2 in JsonArray do begin
                JsonObject2 := JsontokenValu2.AsObject();
                JsonObject2.Get('entryNo', JsonTokenType2);
                EvalutedValue := DelChr(Format(JsonTokenType2), '<>', '"');

                Evaluate(EntryNo, EvalutedValue);

                if EntryNo <> 0 then
                    break;
            end;

        if EntryNo = 0 then
            exit(Error1Msg);

        Clear(CustLedgerEntry);
        if not CustLedgerEntry.Get(EntryNo) then
            exit(Error2Msg);
        if (CustLedgerEntry."Document Type" = CustLedgerEntry."Document Type"::Payment) or (CustLedgerEntry."Document Type" = CustLedgerEntry."Document Type"::"Credit Memo") then begin//SRBC-364 
            SICU.SkipCLEPostingDate(true);//SRBC-391
            ApplicationEntryNo_gInt := CustEntryApplyPostedEntriesGlobal.FindLastApplEntry(CustLedgerEntry."Entry No."); //Nishant
            if ApplicationEntryNo_gInt <> 0 then
                IsApplied_gBln := true;
            if IsApplied_gBln then
                OnBeforeUnApplyValidation(EntryNo, false);//SY-07012025
            APIResponse := ReApplyEntries.InitiateReApplyOperation(jsonPayload, EntryNo, IsApplied_gBln);

            SingleInstanceMgt.MultipleUnApply(false);
            SingleInstanceMgt.ClearAppliedEntryNo();
            SICU.SkipCLEPostingDate(false);//SRBC-391
            exit(APIResponse);
        end else
            exit('Entry No must of Document Type Payment or Credit Memo');//SRBC-364
    end;

    procedure OnBeforeUnApplyValidation(EntrtNo: Integer; Skip: Boolean)//SY-07012025 -2
    var
        CustEntryApplyPostedEntries: Codeunit "CustEntry-Apply Posted Entries";
        CustLedgerEntryNo, DtdCustEntryNo : Integer;
    begin
        SingleInstanceMgt.MultipleUnApply(false);
        SingleInstanceMgt.ClearAppliedEntryNo();
        Clear(CustLedgerEntryNo);
        Clear(DtdCustEntryNo);

        if not Skip then begin
            UnApplyPaymentBuffer.Reset();
            if UnApplyPaymentBuffer.FindSet() then
                UnApplyPaymentBuffer.DeleteAll();

            ClearIndexBuffer(); //SP
        end;

        CustLedgerEntryNo := EntrtNo;
        if not Skip then
            EntryNoInSequence := Format(CustLedgerEntryNo);

        repeat
            ClearIndexBuffer(); //SP
            SingleInstanceMgt.MultipleUnApply(true);

            CustEntryApplyPostedEntries.UnApplyCustLedgEntry(CustLedgerEntryNo);//SY-07012025 -3
            DtdCustEntryNo := SingleInstanceMgt.FetchAppliedEntryNo();

            if not Skip then
                StoreSequenceInBuffer(CustLedgerEntryNo, DtdCustEntryNo);
            CustLedgerEntryNo := FindNextCustLedgerEntryNo(DtdCustEntryNo, Skip);

            SingleInstanceMgt.ClearAppliedEntryNo();
        until CustLedgerEntryNo = 0;

        if not Skip then
            UnApplyMultipleEntries()
        else
            if (DtdCustEntryNo <> 0) then
                UnApplyPaymentBufferProcess(DtdCustEntryNo);

        Commit();
        AmountValidation();
    end;

    procedure FindNextCustLedgerEntryNo(InitialCustLedgerEntryNo: Integer; Skip: Boolean): Integer
    var
        DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
        CustLedgerEntryNoInt: Integer;
        BreakChain: Boolean;
    begin
        Clear(CustLedgerEntryNoInt);

        repeat
            DtldCustLedgEntry2.Reset();
            DtldCustLedgEntry2.SetRange("Entry No.", InitialCustLedgerEntryNo);
            if DtldCustLedgEntry2.FindFirst() then begin

                if DtldCustLedgEntry2."Transaction No." = 0 then begin
                    DtldCustLedgEntry.SetCurrentKey("Application No.", "Customer No.", "Entry Type");
                    DtldCustLedgEntry.SetRange("Application No.", DtldCustLedgEntry2."Application No.");
                end else begin
                    DtldCustLedgEntry.SetCurrentKey("Transaction No.", "Customer No.", "Entry Type");
                    DtldCustLedgEntry.SetRange("Transaction No.", DtldCustLedgEntry2."Transaction No.");
                end;

                DtldCustLedgEntry.SetRange("Customer No.", DtldCustLedgEntry2."Customer No.");
                DtldCustLedgEntry.SetFilter("Entry Type", '<>%1', DtldCustLedgEntry."Entry Type"::"Initial Entry");
                DtldCustLedgEntry.SetRange(Unapplied, false);
                if DtldCustLedgEntry.Find('-') then
                    repeat
                        if DtldCustLedgEntry."Transaction No." <> 0 then begin
                            CustLedgerEntryNoInt := CheckUnappliedEntries(DtldCustLedgEntry);

                            if (CustLedgerEntryNoInt <> 0) then begin
                                StoreEntryNo(CustLedgerEntryNoInt, Skip);
                                break;
                            end;
                        end;

                    until DtldCustLedgEntry.Next() = 0;

                BreakChain := true;
            end;

        until BreakChain = true;
        exit(CustLedgerEntryNoInt);
    end;

    procedure StoreEntryNo(CustLedgerEntryNoInt: Integer; Skip: Boolean)
    begin
        if not Skip then
            if EntryNoInSequence = '' then
                EntryNoInSequence := Format(CustLedgerEntryNoInt)
            else
                EntryNoInSequence += '|' + Format(CustLedgerEntryNoInt);
    end;

    local procedure CheckUnappliedEntries(DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry"): Integer
    var
        LastTransactionNo: Integer;
    begin
        if DtldCustLedgEntry."Entry Type" = DtldCustLedgEntry."Entry Type"::Application then begin
            LastTransactionNo := FindLastApplTransactionEntry(DtldCustLedgEntry."Cust. Ledger Entry No.");

            if (LastTransactionNo <> 0) and (LastTransactionNo <> DtldCustLedgEntry."Transaction No.") then
                exit(DtldCustLedgEntry."Cust. Ledger Entry No.");
        end;

        LastTransactionNo := FindLastTransactionNo(DtldCustLedgEntry."Cust. Ledger Entry No.");
        if (LastTransactionNo <> 0) and (LastTransactionNo <> DtldCustLedgEntry."Transaction No.") then
            exit(DtldCustLedgEntry."Cust. Ledger Entry No.");
    end;

    local procedure FindLastApplTransactionEntry(CustLedgEntryNo: Integer): Integer
    var
        DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        LastTransactionNo: Integer;
    begin
        DtldCustLedgEntry.SetCurrentKey("Cust. Ledger Entry No.", "Entry Type");
        DtldCustLedgEntry.SetRange("Cust. Ledger Entry No.", CustLedgEntryNo);
        DtldCustLedgEntry.SetRange("Entry Type", DtldCustLedgEntry."Entry Type"::Application);
        LastTransactionNo := 0;
        if DtldCustLedgEntry.Find('-') then
            repeat
                if (DtldCustLedgEntry."Transaction No." > LastTransactionNo) and not DtldCustLedgEntry.Unapplied then
                    LastTransactionNo := DtldCustLedgEntry."Transaction No.";
            until DtldCustLedgEntry.Next() = 0;
        exit(LastTransactionNo);
    end;

    local procedure FindLastTransactionNo(CustLedgEntryNo: Integer): Integer
    var
        DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        LastTransactionNo: Integer;
    begin
        DtldCustLedgEntry.SetCurrentKey("Cust. Ledger Entry No.", "Entry Type");
        DtldCustLedgEntry.SetRange("Cust. Ledger Entry No.", CustLedgEntryNo);
        DtldCustLedgEntry.SetRange(Unapplied, false);
        DtldCustLedgEntry.SetFilter(
            "Entry Type", '<>%1&<>%2',
            DtldCustLedgEntry."Entry Type"::"Unrealized Loss", DtldCustLedgEntry."Entry Type"::"Unrealized Gain");
        LastTransactionNo := 0;
        if DtldCustLedgEntry.FindSet() then
            repeat
                if LastTransactionNo < DtldCustLedgEntry."Transaction No." then
                    LastTransactionNo := DtldCustLedgEntry."Transaction No.";
            until DtldCustLedgEntry.Next() = 0;
        exit(LastTransactionNo);
    end;

    //SP
    procedure StoreSequenceInBuffer(CustLedEntryNo: Integer; DtdCustLedEntryNo: Integer)
    var
        IndexBufferLRec: Record "Index Buffer";
        IsHandled: Boolean;
    begin
        if NextIndex() > 1 then
            IsHandled := true;

        UnApplyPaymentBuffer.Reset();
        UnApplyPaymentBuffer.SetRange(Index, 1);
        if UnApplyPaymentBuffer.FindFirst() then begin
            if (UnApplyPaymentBuffer."Cust. Ledger Entry No." <> CustLedEntryNo) then begin
                UnApplyPaymentBuffer.Init();
                UnApplyPaymentBuffer.Index := NextIndex();
                UnApplyPaymentBuffer."Cust. Ledger Entry No." := CustLedEntryNo;
                UnApplyPaymentBuffer."Dtd. Cust. Led. Entry No." := DtdCustLedEntryNo;
                UnApplyPaymentBuffer.Insert();
            end;
        end else begin
            UnApplyPaymentBuffer.Init();
            UnApplyPaymentBuffer.Index := NextIndex();
            UnApplyPaymentBuffer."Cust. Ledger Entry No." := CustLedEntryNo;
            UnApplyPaymentBuffer."Dtd. Cust. Led. Entry No." := DtdCustLedEntryNo;
            UnApplyPaymentBuffer.Insert();
        end;

        if not IsHandled then begin
            IndexBufferLRec.Reset();
            if IndexBufferLRec.FindSet() then
                repeat

                    UnApplyPaymentBuffer.Reset();
                    UnApplyPaymentBuffer.SetRange(Index, 1);
                    if UnApplyPaymentBuffer.FindFirst() then begin
                        if (UnApplyPaymentBuffer."Cust. Ledger Entry No." <> IndexBufferLRec."Cust. Ledger Entry No.") then begin
                            UnApplyPaymentBuffer.Init();
                            UnApplyPaymentBuffer.Index := NextIndex();
                            UnApplyPaymentBuffer."Cust. Ledger Entry No." := IndexBufferLRec."Cust. Ledger Entry No.";
                            UnApplyPaymentBuffer."Dtd. Cust. Led. Entry No." := IndexBufferLRec."Dtd. Cust. Led. Entry No.";
                            UnApplyPaymentBuffer."Skip Unapply Process" := true;
                            UnApplyPaymentBuffer.Insert();
                        end;
                    end else begin
                        UnApplyPaymentBuffer.Init();
                        UnApplyPaymentBuffer.Index := NextIndex();
                        UnApplyPaymentBuffer."Cust. Ledger Entry No." := IndexBufferLRec."Cust. Ledger Entry No.";
                        UnApplyPaymentBuffer."Dtd. Cust. Led. Entry No." := IndexBufferLRec."Dtd. Cust. Led. Entry No.";
                        UnApplyPaymentBuffer."Skip Unapply Process" := true;
                        UnApplyPaymentBuffer.Insert();
                    end;
                until IndexBufferLRec.Next() = 0;

            ClearIndexBuffer();
        end;
    end;

    procedure ClearIndexBuffer()
    var
        IndexBuffer: Record "Index Buffer";
    begin
        IndexBuffer.Reset();
        if IndexBuffer.FindSet() then
            IndexBuffer.DeleteAll();
    end;

    procedure NextIndex(): Integer
    var
        UnApplyPaymentBufferLRec: Record "UnApply Payment Buffer";
    begin
        UnApplyPaymentBufferLRec.Reset();
        if UnApplyPaymentBufferLRec.FindLast() then
            exit(UnApplyPaymentBufferLRec.Index + 1)
        else
            exit(1);
    end;

    procedure UnApplyMultipleEntries()
    var
        UnApplyPaymentBufferLRec: Record "UnApply Payment Buffer";
        ApplyUnapplyParameters: Record "Apply Unapply Parameters";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
        CustEntryApplyPostedEntries: Codeunit "CustEntry-Apply Posted Entries";
    begin
        UnApplyPaymentBufferLRec.Reset();
        UnApplyPaymentBufferLRec.Ascending(false);
        UnApplyPaymentBufferLRec.SetRange("Skip Unapply Process", false);   //SP
        if UnApplyPaymentBufferLRec.FindSet() then
            repeat
                Clear(DtldCustLedgEntry2);
                DtldCustLedgEntry2.Get(UnApplyPaymentBufferLRec."Dtd. Cust. Led. Entry No.");

                if (DtldCustLedgEntry2.Unapplied = true) then begin
                    ApplyUnapplyParameters."Document No." := DtldCustLedgEntry2."Document No.";
                    ApplyUnapplyParameters."Posting Date" := DtldCustLedgEntry2."Posting Date";
                    CustEntryApplyPostedEntries.PostUnApplyCustomer(DtldCustLedgEntry2, ApplyUnapplyParameters);
                end;
            until UnApplyPaymentBufferLRec.Next() = 0;
    end;

    procedure UnApplyPaymentBufferProcess(DtdCustEntryNo: Integer)
    var
        ApplyUnapplyParameters: Record "Apply Unapply Parameters";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
        CustEntryApplyPostedEntries: Codeunit "CustEntry-Apply Posted Entries";
    begin
        Clear(DtldCustLedgEntry2);
        DtldCustLedgEntry2.Get(DtdCustEntryNo);

        ApplyUnapplyParameters."Document No." := DtldCustLedgEntry2."Document No.";
        ApplyUnapplyParameters."Posting Date" := DtldCustLedgEntry2."Posting Date";
        CustEntryApplyPostedEntries.PostUnApplyCustomer(DtldCustLedgEntry2, ApplyUnapplyParameters);
    end;

    procedure AmountValidation()
    var
        UnApplyPaymentBufferLRec: Record "UnApply Payment Buffer";
        CustLedgerEntry: Record "Cust. Ledger Entry";
    begin
        Clear(CustLedgerEntry);

        UnApplyPaymentBufferLRec.Reset();
        if UnApplyPaymentBufferLRec.FindFirst() then
            if CustLedgerEntry.Get(UnApplyPaymentBufferLRec."Cust. Ledger Entry No.") then begin
                CustLedgerEntry.CalcFields("Original Amt. (LCY)", "Remaining Amt. (LCY)");

                if (CustLedgerEntry."Original Amt. (LCY)" <> CustLedgerEntry."Remaining Amt. (LCY)") then
                    OnBeforeUnApplyValidation(CustLedgerEntry."Entry No.", true)
                else
                    APIResponse := 'Success';
            end;
    end;
    //SRBC-394 - Start
    procedure DeleteTransactions(CLE: Record "Cust. Ledger Entry")
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
        EditDeleteTranCU: Codeunit EditDeleteTransaction;
        UnapplyCLE: Boolean;
        ReverseCLE: Boolean;
        CustomCustLedgerEntry: Codeunit CustomCustLedgerEntry;//SRBC-394
        SICU: Codeunit "Single Instance Mgt.";//SRBC-394
    begin
        SingleInstanceMgt.SkipCLEPostingDate(true);
        EditDeleteTranCU.RemoveCLEEntryFromStripePaymentRequestList(CLE);
        UnapplyCLE := UnApplyCustLedEntries(CLE);
        if UnapplyCLE then
            if CustLedgerEntry.Get(CLE."Entry No.") then begin
                SICU.SkipRunningBalanceCalculation(true);//SRBC-394
                ReverseCLE := ReverseCLE(CustLedgerEntry);
                SICU.SkipRunningBalanceCalculation(false);//SRBC-394
                if ReverseCLE then
                    UpdateTransAndPaymentStatus(CustLedgerEntry);
            end;
        CustomCustLedgerEntry.RunningBalancePostingDateWise(CustLedgerEntry);//SRBC-394
        SingleInstanceMgt.SkipCLEPostingDate(false);
    end;

    [TryFunction]
    procedure UnApplyCustLedEntries(CLE: Record "Cust. Ledger Entry")
    var
        ApplicationEntryNo: Integer;
        CustEntryApplyPostedEntriesGlobal: Codeunit "CustEntry-Apply Posted Entries";
        IsApplied_gBln: Boolean;
        SingleInstanceMgt: Codeunit "Single Instance Mgt.";
    begin
        // SingleInstanceMgt.SkipCLEPostingDate(true);
        ApplicationEntryNo := CustEntryApplyPostedEntriesGlobal.FindLastApplEntry(CLE."Entry No."); //Nishant
        if ApplicationEntryNo <> 0 then
            IsApplied_gBln := true;
        if IsApplied_gBln then
            OnBeforeUnApplyValidation(CLE."Entry No.", false);
        SingleInstanceMgt.MultipleUnApply(false);
        SingleInstanceMgt.ClearAppliedEntryNo();
        // SingleInstanceMgt.SkipCLEPostingDate(false);
    end;

    [TryFunction]
    procedure ReverseCLE(CustLedEntry: Record "Cust. Ledger Entry")
    var
        ReversalEntry: Record "Reversal Entry";
        ReversePaymentRecJournal: Codeunit "Reverse Payment Rec. Journal";
        CalcRunningCustBalance: Codeunit "Calc. Running Cust. Balance";
        MODNewCLE_lRec: Record "Cust. Ledger Entry";
    begin
        ReversePaymentRecJournal.ErrorIfEntryIsNotReversable(CustLedEntry);
        ReversalEntry.SetHideWarningDialogs();
        ReversalEntry.ReverseTransaction(CustLedEntry."Transaction No.");
        Clear(CalcRunningCustBalance);
        if CustLedEntry."Posting Date" <= WorkDate() then//SRBC-446
            ReverseTransaction(CustLedEntry);
    end;

    procedure ReverseTransaction(var Rec: Record "Cust. Ledger Entry")
    var
        CLERec: Record "Cust. Ledger Entry";
        CLERec_lRec: Record "Cust. Ledger Entry";
        GLEntryRec: Record "G/L Entry";
        DetailCustLedgerEntryRec: Record "Detailed Cust. Ledg. Entry";
        BankAccountLedgerEntrRec: Record "Bank Account Ledger Entry";
    begin
        CLERec.Reset();
        CLERec.SetRange("Customer No.", Rec."Customer No.");
        CLERec.SetRange(Reversed, true);
        CLERec.SetRange("Reversed Entry No.", Rec."Entry No.");
        if CLERec.FindFirst() then begin
            GLEntryRec.Reset();
            GLEntryRec.SetRange("Transaction No.", CLERec."Transaction No.");
            if GLEntryRec.FindSet() then begin
                repeat
                    // GLEntryRec.Validate("Posting Date", CLERec."Posting Date");//SRBC-446
                    GLEntryRec.Validate("Posting Date", WorkDate());//SRBC-446
                    GLEntryRec.Modify();
                until GLEntryRec.Next() = 0;
            end;
            DetailCustLedgerEntryRec.Reset();
            DetailCustLedgerEntryRec.SetRange("Cust. Ledger Entry No.", CLERec."Entry No.");
            if DetailCustLedgerEntryRec.FindSet() then begin
                repeat
                    // DetailCustLedgerEntryRec.Validate("Posting Date", CLERec."Posting Date");//SRBC-446
                    DetailCustLedgerEntryRec.Validate("Posting Date", WorkDate());//SRBC-446
                    DetailCustLedgerEntryRec.Modify();
                until DetailCustLedgerEntryRec.Next() = 0;
            end;
            BankAccountLedgerEntrRec.Reset();
            BankAccountLedgerEntrRec.SetRange("Document No.", CLERec."Document No.");
            BankAccountLedgerEntrRec.SetRange("Transaction No.", CLERec."Transaction No.");
            if BankAccountLedgerEntrRec.FindFirst() then begin
                repeat
                    // BankAccountLedgerEntrRec.Validate("Posting Date", CLERec."Posting Date");//SRBC-446
                    BankAccountLedgerEntrRec.Validate("Posting Date", WorkDate());//SRBC-446
                    BankAccountLedgerEntrRec.Modify();
                until BankAccountLedgerEntrRec.Next() = 0;
            end;
            if GuiAllowed then
                Message('Entries have been unapplied, and reversal entries posted.');
        end;
    end;

    procedure UpdateTransAndPaymentStatus(CustomerLedgEntry: Record "Cust. Ledger Entry")
    var
        ModOriginalEntry: Record "Cust. Ledger Entry";
        ModReversalEntry: Record "Cust. Ledger Entry";
    begin
        ModOriginalEntry.Reset();
        if ModOriginalEntry.Get(CustomerLedgEntry."Entry No.") then begin
            ModOriginalEntry."Payment Status" := ModOriginalEntry."Payment Status"::Adjustment;
            ModOriginalEntry.Validate("Transaction Type", ModOriginalEntry."Transaction Type"::Adjustment);//SRBC-428
        end;

        ModReversalEntry.Reset();
        if ModReversalEntry.Get(ModOriginalEntry."Reversed by Entry No.") then begin
            ModReversalEntry."Payment Status" := ModReversalEntry."Payment Status"::Adjustment;
            ModReversalEntry.Validate("Transaction Type", ModReversalEntry."Transaction Type"::Adjustment);//SRBC-428
            if CustomerLedgEntry."Posting Date" <= WorkDate() then //SRBC-446
                ModReversalEntry.Validate("Posting Date", WorkDate());
        end;
        case CustomerLedgEntry."Document Type" of
            CustomerLedgEntry."Document Type"::Payment:
                begin
                    ModOriginalEntry.Validate("Delete Payment", true);
                    ModReversalEntry.Validate("Delete Payment", true);
                end;
            CustomerLedgEntry."Document Type"::"Credit Memo":
                begin
                    ModOriginalEntry.Validate("Delete Discount", true);
                    ModReversalEntry.Validate("Delete Discount", true);
                end;
            CustomerLedgEntry."Document Type"::Invoice:
                begin
                    ModOriginalEntry.Validate("Delete Charge", true);
                    ModReversalEntry.Validate("Delete Charge", true);
                end;
            CustomerLedgEntry."Document Type"::Refund:
                begin
                    ModOriginalEntry.Validate("Delete Payment", true);
                    ModReversalEntry.Validate("Delete Payment", true);
                end;
        end;
        ModOriginalEntry.Modify();
        ModReversalEntry.Modify();
        //SRBC-394 - AM Commented because message was populating multiple times
        // if GuiAllowed then
        //     Message('Entries have been unapplied, and reverse entries posted.');
    end;
    //SRBC-394 - End

    //SRBC-393 Start #Bitbucket
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnPrepareTempCustLedgEntryOnAfterSetFiltersByAppliesToId, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnPrepareTempCustLedgEntryOnAfterSetFiltersByAppliesToId"(var OldCustLedgerEntry: Record "Cust. Ledger Entry"; GenJournalLine: Record "Gen. Journal Line"; CVLedgerEntryBuffer: Record "CV Ledger Entry Buffer"; Customer: Record Customer)
    begin
        ApplyCustLedgerEntryFilters(OldCustLedgerEntry, GenJournalLine);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnPrepareTempCustLedgEntryOnAfterSetFilters, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnPrepareTempCustLedgEntryOnAfterSetFilters"(var OldCustLedgerEntry: Record "Cust. Ledger Entry"; GenJournalLine: Record "Gen. Journal Line"; CVLedgerEntryBuffer: Record "CV Ledger Entry Buffer"; var NextEntryNo: Integer)
    begin
        ApplyCustLedgerEntryFilters(OldCustLedgerEntry, GenJournalLine);
    end;

    local procedure ApplyCustLedgerEntryFilters(var OldCustLedgerEntry: Record "Cust. Ledger Entry"; GenJournalLine: Record "Gen. Journal Line")
    var
        AutoCharge: Record "Auto Charge";
    begin
        AutoCharge.Reset();
        AutoCharge.SetRange(Code, GenJournalLine."Charge Payment Type");
        if AutoCharge.FindFirst() then begin
            if AutoCharge."Charge Category" = AutoCharge."Charge Category"::"Security Deposit" then begin//Security Deposit charge
                if GenJournalLine."Document Type" = GenJournalLine."Document Type"::Invoice then begin
                    OldCustLedgerEntry.SetFilter("Document Type", '<>%1', OldCustLedgerEntry."Document Type"::"Credit Memo");
                end;
            end;
            if (AutoCharge."Charge Category" = AutoCharge."Charge Category"::"Discount") or (AutoCharge."Charge Category" = AutoCharge."Charge Category"::"Security Deposit") then begin
                if GenJournalLine."Document Type" = GenJournalLine."Document Type"::"Credit Memo" then
                    OldCustLedgerEntry.SetFilter("Charge Category", '<>%1', OldCustLedgerEntry."Charge Category"::"Security Deposit");
                if AutoCharge."Charge Category" = AutoCharge."Charge Category"::"Discount" then//SRBC-393 09102026
                    OldCustLedgerEntry.SetFilter("Document Type", '<>%1', OldCustLedgerEntry."Document Type"::Refund);//SRBC-393 09102026
            end;
        end;
        if (AutoCharge."Charge Category" <> AutoCharge."Charge Category"::"Security Deposit") and (AutoCharge."Charge Category" <> AutoCharge."Charge Category"::"Discount") then begin
            if GenJournalLine.Amount > 0 then begin
                if GenJournalLine."Document Type" <> GenJournalLine."Document Type"::Invoice then begin
                    if GenJournalLine."Document Type" <> GenJournalLine."Document Type"::Refund then
                        OldCustLedgerEntry.SetFilter("Charge Category", '<>%1', OldCustLedgerEntry."Charge Category"::"Security Deposit")
                    else begin
                        OldCustLedgerEntry.SetFilter("Document Type", '%1|%2', OldCustLedgerEntry."Document Type"::"Credit Memo", OldCustLedgerEntry."Document Type"::Payment);//SRBC-393 07102026
                        OldCustLedgerEntry.SetFilter("Charge Category", '<>%1', OldCustLedgerEntry."Charge Category"::Discount);//SRBC-393 07102026
                    end;
                end else
                    if AutoCharge."Charge Category" <> AutoCharge."Charge Category"::"Security Deposit" then
                        OldCustLedgerEntry.SetFilter(Amount, '<%1', 0);
            end;
            if GenJournalLine.Amount < 0 then begin
                OldCustLedgerEntry.SetFilter("Charge Category", '<>%1', OldCustLedgerEntry."Charge Category"::Discount);
                if GenJournalLine."Document Type" = GenJournalLine."Document Type"::Payment then
                    OldCustLedgerEntry.SetFilter("Document Type", '<>%1', OldCustLedgerEntry."Document Type"::"Credit Memo");
            end;
        end;
    end;

    //SRBC-393 End #Bitbucket
    var
        UnApplyPaymentBuffer: Record "UnApply Payment Buffer";
        SingleInstanceMgt: Codeunit "Single Instance Mgt.";
        EntryNoInSequence, APIResponse : Text;
}