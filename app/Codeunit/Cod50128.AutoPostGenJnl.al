//SRBC-479 13022026 SY Created this codeunit
codeunit 50128 "Auto Post Gen. Jnl."
{
    Permissions = tabledata "No. Series Line" = rimd, tabledata "Gen. Journal Line" = rimd, tabledata "Salon Republic Setup" = rimd, tabledata "Edit Delete Transactions Queue" = rimd;
    trigger OnRun()
    begin

    end;

    var
        APILogManagement: Codeunit "API Log Management";
        myInt: Integer;
        IsPreview: Boolean;
        SICU: Codeunit "Single Instance Mgt.";
        Temp_GenJnlLine: Record "Gen. Journal Line" temporary;
        Temp_NoSeriesLine_gRec: Record "No. Series Line" temporary;
        GeneralJournalBatch: Record "Gen. Journal Batch";
        NoSeriesLine: Record "No. Series Line";
        GenJnlLine_gRec: Record "Gen. Journal Line";
        Renumber_IsHandled: Boolean;
        SingleIstanceCU: Codeunit "Single Instance Mgt.";
        GenJnlBatch: Record "Gen. Journal Batch";
        TempGenJnlLine: Record "Gen. Journal Line" temporary;
        TempGeneralJournalLine: Record "Gen. Journal Line" temporary;

    procedure GenJnlPostProcess(GenJnlLine_: Record "Gen. Journal Line"; Bool: Boolean; GenBatchPost: Codeunit "Gen. Jnl.-Post Batch") _ReturnTxt: Dictionary of [Integer, Text]
    begin
        Clear(_ReturnTxt);
        IsPreview := SICU.IsPreview(false);
        _ReturnTxt := PostGenJnlBatch(GenJnlLine_, Bool, GenBatchPost);
    end;


    procedure PostGenJnlBatch(var GenJnl_Line: Record "Gen. Journal Line"; var IsHandled: Boolean; var GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch") _returnValue: Dictionary of [Integer, Text]
    var
        GJLINE: Record "Gen. Journal Line";
        GenJnlPostBatch2: Codeunit "Gen. Jnl.-Post Batch";
        NextDocNo: Code[20];
        FilterTempGJLINEDocNo: Record "Gen. Journal Line" temporary;
        GJLINErenumber: Record "Gen. Journal Line";
        OldDocumentNo: Code[20];
        GenJnlLine: Record "Gen. Journal Line";
        CustLedgEntry: Record "Cust. Ledger Entry";
        CLEQueueEntryNo: Integer;
    begin
        NextDocNo := '';
        if not SICU.IsPreviewCheck() then begin
            IsHandled := true;
            Clear(TempGeneralJournalLine);
            CleareTempGenJnlLine();
            GenJnlLine.Reset();
            GenJnlLine.SetCurrentKey("Journal Template Name", "Journal Batch Name", "Line No.");
            GenJnlLine.SetRange("Journal Template Name", GenJnl_Line."Journal Template Name");
            GenJnlLine.SetRange("Journal Batch Name", GenJnl_Line."Journal Batch Name");
            if GenJnlLine.findset then begin
                repeat
                    if (GenJnlLine."Queue Table Entry No." <> 0) and (GenJnl_Line."Schedule Charges And Payment") then begin
                        CLEQueueEntryNo := 0;
                        CustLedgEntry.Reset();
                        CustLedgEntry.SetLoadFields("Customer No.", "Charge/Payment Type", "Queue Table Entry No.");
                        CustLedgEntry.SetRange("Customer No.", GenJnlLine."Account No.");
                        CustLedgEntry.SetRange("Charge/Payment Type", GenJnlLine."Charge Payment Type");
                        CustLedgEntry.SetRange("Queue Table Entry No.", GenJnlLine."Queue Table Entry No.");
                        if not CustLedgEntry.FindFirst() then begin
                            OldDocumentNo := GenJnlLine."Document No.";
                            GetLastDocumentNo(GenJnlLine);
                            Clear(GenJnlPostBatch2);
                            GJLINE.Reset();
                            GJLINE.SetCurrentKey("Journal Template Name", "Journal Batch Name", "Line No.");
                            GJLINE.SetRange("Journal Template Name", GenJnlLine."Journal Template Name");
                            GJLINE.SetRange("Journal Batch Name", GenJnlLine."Journal Batch Name");
                            if GenJnlLine."Account Type" <> GenJnlLine."Account Type"::"G/L Account" then
                                GJLINE.SetRange("Line No.", GenJnlLine."Line No.")
                            else
                                GJLINE.SetRange("Document No.", GenJnlLine."Document No.");
                            if GJLINE.FindFirst() then begin
                                if GJLINE."Line No." < GenJnlLine."Line No." then
                                    GJLINE.copy(GenJnlLine);
                                FilterTempGJLINEDocNo.Reset();
                                FilterTempGJLINEDocNo.DeleteAll();
                                FilterTempGJLINEDocNo.Init();
                                FilterTempGJLINEDocNo.TransferFields(GJLINE);
                                FilterTempGJLINEDocNo.Insert();
                                CLEQueueEntryNo := GJLINE."Queue Table Entry No.";//SY-16022026
                                if not GenJnlPostBatch2.RUN(GJLINE) then begin
                                    GJLINE.Validate("Error Message", CopyStr(GetLastErrorText(), 1, MaxStrLen(GJLINE."Error Message")));
                                    APILogManagement.LogErrorDetails(GJLINE);
                                    Clear(_returnValue);
                                    _returnValue.Add(1, 'true');
                                    _returnValue.Add(2, GetLastErrorText());
                                    if GJLINE."Account Type" <> GJLINE."Account Type"::"G/L Account" then
                                        UpdateGeneralJournalDocNo(GJLINE, '');
                                    if not Temp_GenJnlLine.get(GJLINE."Journal Template Name", GJLINE."Journal Batch Name", GJLINE."Line No.") then begin
                                        Temp_GenJnlLine.Init();
                                        Temp_GenJnlLine.TransferFields(GJLINE);
                                        Temp_GenJnlLine.Insert();
                                    end;
                                    Renumber_IsHandled := true;
                                    GenJnlLine_gRec.copy(GenJnlLine);
                                end else begin
                                    UpdateQueueGnlPosted(CLEQueueEntryNo);
                                    if FilterTempGJLINEDocNo.FindLast() then
                                        NextDocNo := FilterTempGJLINEDocNo."Document No.";
                                end;
                            end;
                        end else begin
                            TempGenJnlLine.Init();
                            TempGenJnlLine.TransferFields(GenJnlLine);
                            TempGenJnlLine.Insert();
                        end;
                    end else begin
                        TempGeneralJournalLine.Init();
                        TempGeneralJournalLine.TransferFields(GenJnlLine);
                        TempGeneralJournalLine.Insert();
                    end;
                until GenJnlLine.Next() = 0;
                if NextDocNo <> '' then begin
                    GeneralJournalBatch.Reset();
                    GeneralJournalBatch.SetRange("Journal Template Name", GenJnlLine."Journal Template Name");
                    GeneralJournalBatch.SetRange(Name, GenJnlLine."Journal Batch Name");
                    if GeneralJournalBatch.FindFirst() then begin
                        NoSeriesLine.Reset();
                        NoSeriesLine.SetRange("Series Code", GeneralJournalBatch."No. Series");
                        if NoSeriesLine.FindFirst() then begin
                            if NoSeriesLine."Last No. Used" <> NextDocNo then begin
                                NoSeriesLine.Validate("Last No. Used", NextDocNo);
                                NoSeriesLine.Modify();
                            end;
                        end;
                    end;
                end;
                if Temp_GenJnlLine.FindSet() then begin
                    GJLINErenumber.copy(Temp_GenJnlLine);
                    GJLINErenumber.RenumberDocumentNo();
                end;
                if not Temp_GenJnlLine.IsEmpty then
                    UpdateErroredGenJnlLine
                else begin
                    Clear(_returnValue);
                    _returnValue.Add(1, 'false');
                    _returnValue.Add(2, '');
                end;
                ModifyGenJnlLine();
                UpdateGenJnlLine();
            end;
        end;
        SICU.IsPreview(false);
    end;

    procedure UpdateGenJnlLine()
    var
        GeneralJournalLine: Record "Gen. Journal Line";
    begin
        Clear(GeneralJournalLine);
        if TempGeneralJournalLine.FindSet() then begin
            repeat
                GeneralJournalLine.Reset();
                GeneralJournalLine.SetRange("Journal Template Name", TempGeneralJournalLine."Journal Template Name");
                GeneralJournalLine.SetRange("Journal Batch Name", TempGeneralJournalLine."Journal Batch Name");
                GeneralJournalLine.SetRange("Line No.", TempGeneralJournalLine."Line No.");
                if GeneralJournalLine.FindFirst() then begin
                    GeneralJournalLine.Validate("Error Message", 'Queue Table Entry No. must have value & Schedule Charges And Payment must be true');
                    GeneralJournalLine.Modify();
                end;
            until TempGeneralJournalLine.Next() = 0;
            SentEmail(GeneralJournalLine);
        end;
    end;

    procedure ModifyGenJnlLine()
    var
        GeneralJournalLine: Record "Gen. Journal Line";
    begin
        Clear(GeneralJournalLine);
        if TempGenJnlLine.FindSet() then begin
            repeat
                GeneralJournalLine.Reset();
                GeneralJournalLine.SetRange("Journal Template Name", TempGenJnlLine."Journal Template Name");
                GeneralJournalLine.SetRange("Journal Batch Name", TempGenJnlLine."Journal Batch Name");
                GeneralJournalLine.SetRange("Line No.", TempGenJnlLine."Line No.");
                if GeneralJournalLine.FindFirst() then begin
                    GeneralJournalLine.Validate("Error Message", 'Queue entry no. is already exist in customer ledger entry.');
                    GeneralJournalLine.Modify();
                end;
            until TempGenJnlLine.Next() = 0;
            SentEmail(GeneralJournalLine);
        end;
    end;

    procedure UpdateErroredGenJnlLine()
    var
        GenJnlLine: Record "Gen. Journal Line";
        EmailMgmt: Codeunit "Automation Management";
        SRSETUP: Record "Salon Republic Setup";
    begin
        if Temp_GenJnlLine.FindSet() then begin
            repeat
                GenJnlLine.Reset();
                GenJnlLine.SetRange("Journal Template Name", Temp_GenJnlLine."Journal Template Name");
                GenJnlLine.SetRange("Journal Batch Name", Temp_GenJnlLine."Journal Batch Name");
                GenJnlLine.SetRange("Line No.", Temp_GenJnlLine."Line No.");
                if GenJnlLine.FindFirst() then begin
                    GenJnlLine.Validate("Error Message", Temp_GenJnlLine."Error Message");
                    GenJnlLine.Modify();
                end;
            until Temp_GenJnlLine.Next() = 0;
            SRSETUP.Get();
            if SRSETUP."Send Batch Error Alert Email" then
                if not GenJnlLine.IsEmpty then
                    EmailMgmt.SendBactchErrorInTabularFormat(GenJnlLine);
            CleareTempGenJnlLine();
        end;
    end;

    procedure SentEmail(GeneralJournalLine: Record "Gen. Journal Line")
    var
        SRSETUP: Record "Salon Republic Setup";
        EmailMgmt: Codeunit "Automation Management";
    begin
        SRSETUP.Get();
        if SRSETUP."Send Batch Error Alert Email" then
            if not GeneralJournalLine.IsEmpty then
                EmailMgmt.SendBactchErrorInTabularFormat(GeneralJournalLine);
    end;

    procedure CleareTempGenJnlLine()
    begin
        Temp_GenJnlLine.Reset();
        Temp_GenJnlLine.DeleteAll();
    end;

    procedure ClearTempNoSeriesLine()
    begin
        Temp_NoSeriesLine_gRec.Reset();
        Temp_NoSeriesLine_gRec.DeleteAll();
    end;

    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", OnBeforeSkipRenumberDocumentNo, '', false, false)]
    local procedure "Gen. Journal Line_OnBeforeSkipRenumberDocumentNo"(var Sender: Record "Gen. Journal Line"; GenJournalLine: Record "Gen. Journal Line"; var Result: Boolean; var IsHandled: Boolean)
    begin
        if not SICU.IsPreviewCheck() then
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Preview", OnBeforeRunPreview, '', false, false)]
    local procedure "Gen. Jnl.-Post Preview_OnBeforeRunPreview"(Subscriber: Variant; RecVar: Variant)
    begin
        IsPreview := SICU.IsPreview(true);
    end;

    procedure GetLastDocumentNo(var Rec: Record "Gen. Journal Line")
    var
        GetNextNo_lTxt: Text;
    begin
        Clear(GeneralJournalBatch);
        clear(NoSeriesLine);
        GetNextNo_lTxt := '';
        GeneralJournalBatch.Reset();
        GeneralJournalBatch.SetRange("Journal Template Name", Rec."Journal Template Name");
        GeneralJournalBatch.SetRange(Name, Rec."Journal Batch Name");
        if GeneralJournalBatch.FindFirst() then begin
            NoSeriesLine.Reset();
            NoSeriesLine.SetRange("Series Code", GeneralJournalBatch."No. Series");
            if NoSeriesLine.FindFirst() then begin
                if NoSeriesLine."Last No. Used" <> '' then
                    GetNextNo_lTxt := IncStr(NoSeriesLine."Last No. Used")
                else
                    GetNextNo_lTxt := NoSeriesLine."Starting No.";
                UpdateGenJnlLine(Rec, GetNextNo_lTxt);
            end;
        end;
    end;

    procedure UpdateGenJnlLine(var Rec: Record "Gen. Journal Line"; DocNumber: Code[20])
    var
        GenJnlLine: Record "Gen. Journal Line";
        _UpdateDocNoGenJnlLine: Record "Gen. Journal Line";
        _CopyGenJnlLine: Record "Gen. Journal Line";
        _IsCopy: Boolean;
        _LastDocNo: Code[20];
    begin
        _IsCopy := false;
        if DocNumber <> Rec."Document No." then begin
            GenJnlLine.Reset();
            GenJnlLine.SetRange("Journal Template Name", Rec."Journal Template Name");
            GenJnlLine.SetRange("Journal Batch Name", Rec."Journal Batch Name");
            if Rec."Account Type" = Rec."Account Type"::"G/L Account" then
                GenJnlLine.SetRange("Document No.", Rec."Document No.")
            else
                GenJnlLine.SetRange("Line No.", Rec."Line No.");
            if GenJnlLine.FindSet() then begin
                repeat
                    _LastDocNo := '';
                    if GenJnlLine."Line No." >= Rec."Line No." then begin
                        _LastDocNo := GenJnlLine."Document No.";
                        GenJnlLine.Validate("Document No.", DocNumber);
                        GenJnlLine.Modify();
                        _UpdateDocNoGenJnlLine.Reset();
                        _UpdateDocNoGenJnlLine.SetRange("Journal Template Name", GenJnlLine."Journal Template Name");
                        _UpdateDocNoGenJnlLine.SetRange("Journal Batch Name", GenJnlLine."Journal Batch Name");
                        _UpdateDocNoGenJnlLine.SetFilter("Document Type", '<>%1', GenJnlLine."Document Type");
                        _UpdateDocNoGenJnlLine.SetRange("Applies-to Doc. Type", GenJnlLine."Document Type");
                        _UpdateDocNoGenJnlLine.SetRange("Applies-to Doc. No.", _LastDocNo);
                        if _UpdateDocNoGenJnlLine.FindSet() then
                            repeat
                                if _UpdateDocNoGenJnlLine."Applies-to Doc. No." <> DocNumber then begin
                                    _UpdateDocNoGenJnlLine.Validate("Applies-to Doc. No.", DocNumber);
                                    _UpdateDocNoGenJnlLine.Modify();
                                end;
                            until _UpdateDocNoGenJnlLine.Next() = 0;
                        if not _IsCopy then begin
                            _IsCopy := true;
                            _CopyGenJnlLine.copy(GenJnlLine);
                        end;
                    end;
                until GenJnlLine.Next() = 0;
            end;
            Rec.Validate("Document No.", _CopyGenJnlLine."Document No.");
            Commit();
        end;
    end;

    [EventSubscriber(ObjectType::Page, Page::"General Journal", 'OnBeforeActionEvent', Post, false, false)]
    local procedure MyProcedure_GeneralJournal(var Rec: Record "Gen. Journal Line")
    begin
        Clear(SingleIstanceCU);
        IsPreview := SingleIstanceCU.IsPreview(false);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Sales Journal", 'OnBeforeActionEvent', Post, false, false)]
    local procedure MyProcedure_SalesJournal(var Rec: Record "Gen. Journal Line")
    begin
        Clear(SingleIstanceCU);
        IsPreview := SingleIstanceCU.IsPreview(false);
    end;

    [EventSubscriber(ObjectType::Page, Page::"Cash Receipt Journal", 'OnBeforeActionEvent', Post, false, false)]
    local procedure MyProcedure_CashReceiptJournal(var Rec: Record "Gen. Journal Line")
    begin
        Clear(SingleIstanceCU);
        IsPreview := SingleIstanceCU.IsPreview(false);
    end;

    procedure UpdateGeneralJournalDocNo(Rec_: Record "Gen. Journal Line"; DocNumber: Code[20])
    var
        GJLine_lRec: Record "Gen. Journal Line";
    begin
        if GJLine_lRec.Get(Rec_."Journal Template Name", Rec_."Journal Batch Name", Rec_."Line No.") then begin
            GJLine_lRec.Validate("Document No.", '');
            GJLine_lRec.Modify();
            Commit();
        end;
    end;

    procedure UpdateQueueGnlPosted(Entry_No: Integer)
    var
        EditDeleteTransQueue: Record "Edit Delete Transactions Queue";
        IsHandled: Boolean;
        CLE: Record "Cust. Ledger Entry";
        SRSetup: Record "Salon Republic Setup";
    begin
        //Updating Gen. posted boolean to true for all records
        SRSetup.Get();
        EditDeleteTransQueue.Reset();
        EditDeleteTransQueue.SetRange("Gnl. Posted", false);
        EditDeleteTransQueue.SetRange("Schedule Charges And Payment", true);
        EditDeleteTransQueue.SetRange("Entry No.", Entry_No);
        EditDeleteTransQueue.SetRange("Gnl. Creation", true);
        if EditDeleteTransQueue.FindFirst() then begin
            CLE.Reset();
            CLE.SetLoadFields("Queue Table Entry No.");
            CLE.SetRange("Queue Table Entry No.", EditDeleteTransQueue."Entry No.");
            if CLE.FindSet() then begin
                repeat
                    IsHandled := false;
                    if CLE."Charge/Payment Type" = EditDeleteTransQueue."Charge Payment Type" then begin
                        if not EditDeleteTransQueue."Gnl. Posted" then begin
                            EditDeleteTransQueue.Validate("Gnl. Posted", true);
                            IsHandled := true;
                        end;
                        if not EditDeleteTransQueue.Exclude then begin
                            EditDeleteTransQueue.Validate(Exclude, true);
                            IsHandled := true;
                        end;
                    end;
                    if CLE."Charge/Payment Type" = SRSetup."CONVENIENCE FEE TYPE" then
                        if not EditDeleteTransQueue."Conv. Fee Gnl. Posted" then begin
                            EditDeleteTransQueue.Validate("Conv. Fee Gnl. Posted", true);
                            IsHandled := true;
                        end;
                    if IsHandled then begin
                        EditDeleteTransQueue.Modify();
                        Commit();
                    end;
                until CLE.Next() = 0;
            end;
        end;
    end;
}