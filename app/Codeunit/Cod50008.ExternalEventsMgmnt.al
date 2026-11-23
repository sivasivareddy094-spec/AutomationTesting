enumextension 50101 MyEnumExtension extends EventCategory
{
    value(50101; "Sales1")
    {
    }
}
codeunit 50008 "External Events Mgmnt"
{
    //Agreement Balance 
    [ExternalBusinessEvent('JournalPostedBusinessEvent', 'OnAfterJournalPostEvent', 'This Business Event is triggered from Flow when Journals are posted',
     EventCategory::Sales1)]
    local procedure SalesPostedBusinessEvent(SystemID: GUID; DocNo: Code[20]; CustomerCode: code[20])
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Batch", OnAfterPostGenJournalLine, '', false, false)]
    local procedure CU13_OnAfterPostGenJournalLine(var GenJournalLine: Record "Gen. Journal Line"; var Result: Boolean);
    var
        cust: Record Customer;
    begin
        if GenJournalLine."Account Type" = GenJournalLine."Account Type"::Customer then begin
            cust.reset;
            cust.get(GenJournalLine."Account No.");
            //SalesPostedBusinessEvent(GenJournalLine.SystemId, GenJournalLine."Document No.", GenJournalLine."Account No.");
            SalesPostedBusinessEvent(cust.SystemId, GenJournalLine."Document No.", cust."No.");

        end;
    end;


    //Account Ledger on DCLE Update
    [ExternalBusinessEvent('OnAfterModifyDetailedCustLedgerEntry', 'Detailed Cust. Leger Entries Modify Event', 'This Business Event is triggered from Flow when DCLE is modified/inserted', EventCategory::Sales1)]
    local procedure OnAfterModifyDetailedCustLedgerEntry(SystemID: GUID; CustomerCode: code[20]; BCEntryNo: Integer)
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Detailed Cust. Ledg. Entry", 'OnAfterModifyEvent', '', false, false)]
    local procedure T379_OnAfterModifyEvent(var Rec: Record "Detailed Cust. Ledg. Entry")
    begin
        OnAfterModifyDetailedCustLedgerEntry(Rec.SystemId, Rec."Customer No.", Rec."Cust. Ledger Entry No.");
    end;


    //CLE Onafterinsertevent
    [ExternalBusinessEvent('OnAfterInsertCustLedgerEntry', 'Cust. Leger Entries Insert Event', 'This Business Event is triggered from Flow when CLE is inserted', EventCategory::Sales1)]
    local procedure OnAfterInsertCustLedgerEntry(SystemID: GUID; CustomerCode: code[20]; BCEntryNo: Integer)
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Cust. Ledger Entry", 'OnAfterInsertEvent', '', false, false)]
    local procedure T379_OnAfterInsertEvent(var Rec: Record "Cust. Ledger Entry")
    begin

        if Rec.IsTemporary then
            exit;

        OnAfterInsertCustLedgerEntry(Rec.SystemId, Rec."Customer No.", Rec."Entry No.");
    end;

    //CLE Onaftermodifyevent

    [ExternalBusinessEvent('OnAfterModifyCustLedgerEntry', 'Cust. Leger Entries Modify Event', 'This Business Event is triggered from Flow when CLE is modified', EventCategory::Sales1)]
    local procedure OnAfterModifyCustLedgerEntry(SystemID: GUID; CustomerCode: code[20]; BCEntryNo: Integer)
    begin
    end;

    [EventSubscriber(ObjectType::Table, Database::"Cust. Ledger Entry", 'OnAfterModifyEvent', '', false, false)]
    local procedure T379_OnAfterModifyEvent1(var Rec: Record "Cust. Ledger Entry")
    begin
        if Rec.IsTemporary then
            exit;
        OnAfterModifyCustLedgerEntry(Rec.SystemId, Rec."Customer No.", Rec."Entry No.");
    end;

    //Account Ledger On Reverse
    [ExternalBusinessEvent('OnReverseCustLedgEntryOnAfterInsertCustLedgEntry', 'Cust. Leger Entries On Reverse Event', 'This Business Event is triggered from Flow when CLE is Reversed', EventCategory::Sales1)]
    local procedure OnReverseCustLedgEntryOnAfterInsertCustLedgEntry(SystemID: GUID; CustomerCode: code[20]; NewBCEntryNo: Integer; OldBCEntryNo: Integer)
    begin
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Reverse", OnReverseCustLedgEntryOnAfterInsertCustLedgEntry, '', false, false)]
    local procedure "Gen. Jnl.-Post Reverse_OnReverseCustLedgEntryOnAfterInsertCustLedgEntry"(var NewCustLedgerEntry: Record "Cust. Ledger Entry"; CustLedgerEntry: Record "Cust. Ledger Entry"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line")
    begin
        OnReverseCustLedgEntryOnAfterInsertCustLedgEntry(NewCustLedgerEntry.SystemId, NewCustLedgerEntry."Customer No.", NewCustLedgerEntry."Entry No.", CustLedgerEntry."Entry No.")
    end;


    //Account Ledger On after post apply
    [ExternalBusinessEvent('OnAfterPostApplyCustLedgEntry', 'Cust. Leger Entries On After Post Apply Event', 'This Business Event is triggered from Flow when CLE is Post applied', EventCategory::Sales1)]
    local procedure OnAfterPostApplyCustLedgEntry(SystemID: GUID; CustomerCode: code[20]; BCEntryNo: Integer)
    begin

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CustEntry-Apply Posted Entries", OnAfterPostApplyCustLedgEntry, '', false, false)]
    local procedure "CustEntry-Apply Posted Entries_OnAfterPostApplyCustLedgEntry"(GenJournalLine: Record "Gen. Journal Line"; CustLedgerEntry: Record "Cust. Ledger Entry"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line")
    begin
        OnAfterPostApplyCustLedgEntry(CustLedgerEntry.SystemId, CustLedgerEntry."Customer No.", CustLedgerEntry."Entry No.");
    end;

    //Account Ledger On after unapply
    [ExternalBusinessEvent('OnAfterUnApplyCustLedgEntry', 'Cust. Leger Entries On After UnApply Event', 'This Business Event is triggered from Flow when CLE is unapplied', EventCategory::Sales1)]
    local procedure OnAfterUnApplyCustLedgEntry(SystemID: GUID; CustomerCode: code[20]; BCEntryNo: Integer)
    begin

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CustEntry-Apply Posted Entries", OnAfterUnApplyCustomer, '', false, false)]
    local procedure "CustEntry-Apply Posted Entries_OnAfterUnApplyCustomer"(DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry")
    var
    begin
        OnAfterUnApplyCustLedgEntry(DtldCustLedgEntry.SystemId, DtldCustLedgEntry."Customer No.", DtldCustLedgEntry."Cust. Ledger Entry No.");
    end;


    var
        EventCategory: Enum EventCategory;
}
