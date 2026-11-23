//SRBC-438 AM 27102025 - Created this codeunit to make a refund
//SRBC-467 AM 31122025 - Did chagnges in the procedure CheckContact, CreatePurchaseInvoice,OnAfterCopyVendLedgerEntryFromGenJnlLine and added a event OnAfterCopyGenJnlLineFromPurchHeader
//SRBC-490 SY 01062025 - Did changes on event-OnAfterCode added filter of "Account Type" as customer
//SRBC-490 SY 02062026 - Created procedure-CreateVendorPurchaeInvoice for create Purchase Invoice for vendor
//SRBC-490 SY 10062026 - Did changes on procedure-CreatePurchaseInvoice vendor's field blocked should not be all and CLE field Dimension 1 or 2 code must have value
codeunit 50122 "Refund Epay Account"
{
    var
        VendorNo: Code[20];
        SingleInstacte: Codeunit "Single Instance Mgt.";
        CustLedgerEntryNo: Integer;
        ContactCard: Page "Contact Card";
        SICU: Codeunit "Single Instance Mgt.";

    [TryFunction]
    procedure CheckContact()
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
        Contact: Record Contact;
        Vendor: Record Vendor;
        VendorLedEntry: Record "Vendor Ledger Entry";
        GenJnlLine: Record "Gen. Journal Line";
        SalonSetup: Record "Salon Republic Setup";
        PurchaseHeader2: Record "Purchase Header";//SRBC-467
    begin
        SalonSetup.Get();//SRBC-467 JSG 08012026
        SalonSetup.TestField("Check Refund");//SRBC-467 JSG 08012026
        Clear(CustLedgerEntryNo);
        CustLedgerEntry.Reset();
        CustLedgerEntry.SetRange("Document Type", CustLedgerEntry."Document Type"::Refund);
        CustLedgerEntry.SetRange("Purch. Inv Created", false);
        CustLedgerEntry.SetFilter("Payment Method Code", '%1', 'CHECK');
        CustLedgerEntry.SetRange("Journal Batch Name", SalonSetup."Check Refund");//SRBC-467 JSG 08012026
        CustLedgerEntry.SetRange(Reversed, false);//24112025
        if CustLedgerEntry.FindSet() then
            repeat
                if not IsNullGuid(CustLedgerEntry.License) then begin
                    //SRBC-467 Start
                    VendorLedEntry.Reset();
                    VendorLedEntry.SetRange("CLE No.", CustLedgerEntry."Entry No.");
                    if not VendorLedEntry.FindFirst() then begin
                        PurchaseHeader2.Reset();
                        PurchaseHeader2.SetRange("CLE No.", CustLedgerEntry."Entry No.");
                        if not PurchaseHeader2.FindFirst() then begin
                            Contact.Reset();
                            Contact.SetRange("CRM Contact ID", CustLedgerEntry.License);
                            if Contact.FindFirst() then begin
                                CustLedgerEntryNo := CustLedgerEntry."Entry No.";
                                CheckVendor(Contact);
                                CreatePurchaseInvoice(CustLedgerEntry, Contact);
                            end;
                        end;
                    end;
                    //SRBC-467 End
                end;
            until CustLedgerEntry.Next() = 0;
    end;
    // end;

    [TryFunction]
    procedure CheckVendor(Contact: Record Contact)
    var
        ContBusRel: Record "Contact Business Relation";
        LinkType: Enum "Contact Business Relation Link To Table";
    begin
        Clear(VendorNo);
        ContBusRel.Reset();
        ContBusRel.SetCurrentKey("Link to Table", "Contact No.");
        ContBusRel.SetRange("Link to Table", LinkType::Vendor);
        ContBusRel.SetRange("Contact No.", Contact."No.");
        if ContBusRel.FindFirst() then
            VendorNo := ContBusRel."No."
        else
            Contact.CreateVendor();
    end;
    //SRBC-467 Start
    [TryFunction]
    procedure CreatePurchaseInvoice(CustLedgerEntry: Record "Cust. Ledger Entry"; Contact: Record Contact)
    var
        SalonSetup: Record "Salon Republic Setup";
        LineNo: Integer;
        Vendor: Record Vendor;
        SICU: Codeunit "Single Instance Mgt.";
        ContBusRel: Record "Contact Business Relation";
        LinkType: Enum "Contact Business Relation Link To Table";
        PurchaseHeader: Record "Purchase Header";
        PurchaseLine: Record "Purchase Line";
        PurchaseLine2: Record "Purchase Line";
        PurchInvoiceCreated: Boolean;
    begin
        Clear(VendorNo);
        ContBusRel.Reset();
        ContBusRel.SetCurrentKey("Link to Table", "Contact No.");
        ContBusRel.SetRange("Link to Table", LinkType::Vendor);
        ContBusRel.SetRange("Contact No.", Contact."No.");
        if ContBusRel.FindFirst() then
            VendorNo := ContBusRel."No.";
        CustLedgerEntry.CalcFields(Amount);
        PurchaseHeader.Reset();
        PurchaseLine.Reset();
        PurchaseLine2.Reset();
        SalonSetup.Reset();
        SalonSetup.Get();
        //SRBC-490 Start
        Vendor.Reset();
        if Vendor.get(VendorNo) then
            if Vendor.Blocked = Vendor.Blocked::All then
                exit;
        if CustLedgerEntry."Global Dimension 1 Code" = '' then
            exit;
        if CustLedgerEntry."Global Dimension 2 Code" = '' then
            exit;
        //SRBC-490 End
        PurchaseHeader.Init();
        PurchaseHeader.Validate("Document Type", PurchaseHeader."Document Type"::Invoice);
        PurchaseHeader.Validate("No.", '');
        PurchaseHeader.Insert(true); //SRBC-467 AM 0801202
        PurchaseHeader.Validate("Buy-from Vendor No.", VendorNo);
        PurchaseHeader.Validate("Posting Date", CustLedgerEntry."Posting Date");
        PurchaseHeader.Validate("Vendor Invoice No.", CustLedgerEntry."Document No.");
        PurchaseHeader.Validate("CLE No.", CustLedgerEntry."Entry No.");
        //SRBC-467 AM 08012026 Start
        PurchaseHeader.Validate("Payment Method Code", CustLedgerEntry."Payment Method Code");
        PurchaseHeader.Validate("Shortcut Dimension 1 Code", CustLedgerEntry."Global Dimension 1 Code");
        PurchaseHeader.Validate("Shortcut Dimension 2 Code", CustLedgerEntry."Global Dimension 2 Code");
        //SRBC-467 AM 08012026 End
        PurchaseHeader.Validate("Agreement ID", CustLedgerEntry."Agreement ID");
        PurchaseHeader.Validate(License, Contact."CRM Contact ID");
        PurchaseHeader.Modify();

        PurchaseLine2.SetRange("Document Type", PurchaseLine2."Document Type"::Invoice);
        PurchaseLine2.SetRange("Document No.", PurchaseHeader."No.");
        PurchaseLine.Init();
        PurchaseLine.Validate("Document Type", PurchaseLine."Document Type"::Invoice);
        PurchaseLine.Validate("Document No.", PurchaseHeader."No.");
        PurchaseLine.Validate("Line No.", GetLineNo(PurchaseLine2));
        PurchaseLine.Insert();
        PurchaseLine.Validate(Type, PurchaseLine.Type::"G/L Account");
        PurchaseLine.Validate("No.", SalonSetup."Purch. Inv GL Acc No.");
        PurchaseLine.Validate(Description, CustLedgerEntry.Description);
        PurchaseLine.Validate(Quantity, 1);
        PurchaseLine.Validate("Direct Unit Cost", CustLedgerEntry.Amount);
        PurchaseLine.Modify();
        if SalonSetup."Auto Post Purchase Invoice" then
            Codeunit.Run(Codeunit::"Purch.-Post", PurchaseHeader);
    end;

    procedure GetLineNo(PurchaseLine: Record "Purchase Line") LineNo: Integer
    begin
        if PurchaseLine.FindLast() then
            LineNo := PurchaseLine."Line No." + 10000
        else
            LineNo := 10000;
    end;

    //SRBC-467 End

    [EventSubscriber(ObjectType::Table, Database::Contact, OnBeforeCheckCompanyNo, '', false, false)]
    local procedure Contact_OnBeforeCheckCompanyNo(var Contact: Record Contact; var IsHandled: Boolean)
    begin
        // if SingleInstacte.CheckSkipExternalDocNo() then
        if GetSalonSetup then
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::Contact, OnBeforeVendorInsert, '', false, false)]
    local procedure Contact_OnBeforeVendorInsert(var Sender: Record Contact; var Vend: Record Vendor; var Contact: Record Contact; VendorTemplateCode: Code[20])
    begin
        if SingleInstacte.CheckSkipExternalDocNo() then
            if GetSalonSetup then
                Contact.Type := Contact.Type::Company;
    end;

    [EventSubscriber(ObjectType::Table, Database::Contact, OnBeforeCreateCompanyContactVendor, '', false, false)]
    local procedure Contact_OnBeforeCreateCompanyContactVendor(var Contact: Record Contact; var VendorNo: Code[20]; HideValidationDialog: Boolean; var VendorCreated: Boolean; var IsHandled: Boolean)
    begin
        if SingleInstacte.CheckSkipExternalDocNo() then
            if GetSalonSetup then
                IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CustVendBank-Update", OnAfterUpdateVendor, '', false, false)]
    local procedure "CustVendBank-Update_OnAfterUpdateVendor"(var Vendor: Record Vendor; Contact: Record Contact; var ContBusRel: Record "Contact Business Relation")
    begin
        if SingleInstacte.CheckSkipExternalDocNo() then
            if GetSalonSetup() then begin
                Vendor."License ID" := Contact."CRM Contact ID";
                VendorNo := Vendor."No.";
            end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnBeforeCheckPurchExtDocNoProcedure, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnBeforeCheckPurchExtDocNoProcedure"(var GenJnlLine: Record "Gen. Journal Line"; var IsHandled: Boolean)
    begin
        // if SingleInstacte.CheckSkipExternalDocNo() then
        if GenJnlLine."CLE No." <> 0 then
            IsHandled := true;
    end;

    [EventSubscriber(ObjectType::Table, Database::"Vendor Ledger Entry", OnAfterCopyVendLedgerEntryFromGenJnlLine, '', false, false)]
    local procedure "Vendor Ledger Entry_OnAfterCopyVendLedgerEntryFromGenJnlLine"(var VendorLedgerEntry: Record "Vendor Ledger Entry"; GenJournalLine: Record "Gen. Journal Line")
    var
        CustLedgEntry: Record "Cust. Ledger Entry";
    begin
        // if SingleInstacte.CheckSkipExternalDocNo() then
        if GetSalonSetup() then begin
            if GenJournalLine."CLE No." <> 0 then begin
                VendorLedgerEntry.Validate("CLE No.", GenJournalLine."CLE No.");
                VendorLedgerEntry.Validate("Agreement ID", GenJournalLine."Agreement ID");
                VendorLedgerEntry.Validate("License ID", GenJournalLine.License);
                //SRBC-467 AM 08012026 Start
                // CustLedgEntry.Reset();
                // CustLedgEntry.SetRange("Entry No.", GenJournalLine."CLE No.");
                // if CustLedgEntry.FindFirst() then begin
                //     CustLedgEntry."Purch. Inv Created" := true;
                //     CustLedgEntry.Modify();
                // End;

            end;
        end;
    end;

    procedure GetSalonSetup(): Boolean
    var
        SalonSetup: Record "Salon Republic Setup";
    begin
        SalonSetup.Get();
        if SalonSetup."Create Purch. Inv Refund" then
            exit(true)
        else
            exit(false);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Batch", OnAfterCode, '', false, false)]
    local procedure "Gen. Jnl.-Post Batch_OnAfterCode"(var GenJournalLine: Record "Gen. Journal Line"; PreviewMode: Boolean)
    var
        Srsetup: Record "Salon Republic Setup";
    //  RefundEpayAccount: Codeunit "Refund Epay Account";//SRBC-490
    begin
        //SRBC-490 Start
        // Srsetup.Get();
        // if (GenJournalLine."Account Type" = GenJournalLine."Account Type"::Customer) and
        // (GenJournalLine."Document Type" = GenJournalLine."Document Type"::Refund) and
        // (GenJournalLine."Payment Method Code" = 'CHECK') and (GenJournalLine."Journal Batch Name" = Srsetup."Check Refund") then
        CreatePurchaeInvoice();
    end;
    //SRBC-490 End
    [EventSubscriber(ObjectType::Table, Database::Contact, OnShowResultForVendorOnBeforeShowrelatedRecordisCreatedMsg, '', false, false)]
    local procedure Contact_OnShowResultForVendorOnBeforeShowrelatedRecordisCreatedMsg(var Vendor: Record Vendor; var IsHandled: Boolean)
    begin
        if SICU.CheckVendorCreatedMsg() then
            IsHandled := true;
    end;

    //SRBC-467 Start
    [EventSubscriber(ObjectType::Table, Database::"Gen. Journal Line", OnAfterCopyGenJnlLineFromPurchHeader, '', false, false)]
    local procedure "Gen. Journal Line_OnAfterCopyGenJnlLineFromPurchHeader"(PurchaseHeader: Record "Purchase Header"; var GenJournalLine: Record "Gen. Journal Line")
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
    begin
        GenJournalLine.Validate("CLE No.", PurchaseHeader."CLE No.");
        GenJournalLine.Validate("Agreement ID", PurchaseHeader."Agreement ID");
        GenJournalLine.Validate(License, PurchaseHeader.License);
        CustLedgerEntry.Reset();
        CustLedgerEntry.SetRange("Entry No.", PurchaseHeader."CLE No.");
        if CustLedgerEntry.FindFirst() then
            GenJournalLine.Validate(Description, CustLedgerEntry.Description);
    end;
    //SRBC-467 End

    //SRBC-490 Start
    [TryFunction]
    procedure CreatePurchaeInvoice()
    var
        Srsetup: Record "Salon Republic Setup";
        RefundEpayAccount: Codeunit "Refund Epay Account";
    begin
        Srsetup.Get();
        if Srsetup."Create Purch. Inv Refund" then begin
            SICU.SkipExternalDocNo(True);
            SICU.SkipVendorCreatedMsg(true);
            RefundEpayAccount.CheckContact();
            SICU.SkipVendorCreatedMsg(false);
            SICU.SkipExternalDocNo(false);
        end;
    end;
    //SRBC-490 End
}
