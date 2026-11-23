//SRBC-438 - SY - 30102025 Created this report to update CLE from VLE
//SRBC-467 - AM - 08012026 Did changes in the event OnPreReport
//SRBC-490 - SY - 02062026 Did changes on trigger OnPreReport for trigger procedrue-CreatePurchaeInvoice of codeunit-"Refund Epay Account"
report 50028 "Update CLE From VLE"
{
    Permissions = tabledata "Cust. Ledger Entry" = rm, tabledata "Vendor Ledger Entry" = rm;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    dataset { }
    trigger OnPreReport()
    var
        CustLedEntry: Record "Cust. Ledger Entry";
        VendLedEntry_Payment: Record "Vendor Ledger Entry";
        RefundEpayAccount: Codeunit "Refund Epay Account";//SRBC-490
    begin
        VendLedgEntryInv.Reset();
        VendLedgEntryInv.SetAutoCalcFields(Amount, "Remaining Amount");
        VendLedgEntryInv.SetFilter("Document Type", '%1', VendLedgEntryInv."Document Type"::Invoice);
        VendLedgEntryInv.SetFilter("CLE No.", '<>%1', 0);
        VendLedgEntryInv.SetRange("Updated CLE", false);
        if VendLedgEntryInv.FindSet() then
            repeat
                Clear(AppliedVLENo);
                if VendLedgEntryInv.Amount <> VendLedgEntryInv."Remaining Amount" then begin
                    FindApplnEntriesDtldtLedgEntry();
                    if AppliedVLENo <> 0 then begin
                        VendLedEntry_Payment.Reset();
                        if VendLedEntry_Payment.Get(AppliedVLENo) then begin
                            CustLedEntry.Reset();
                            if CustLedEntry.Get(VendLedgEntryInv."CLE No.") then begin
                                //SRBC-467 Start
                                if ((VendLedEntry_Payment."Payment Reference" <> '') OR (CustLedEntry."External Document No." <> CopyStr(VendLedEntry_Payment."Payment Reference", 1, 35))) OR
                                (CustLedEntry."Payment Status" <> CustLedEntry."Payment Status"::Settled) then begin
                                    CustLedEntry."External Document No." := CopyStr(VendLedEntry_Payment."Payment Reference", 1, 35);
                                    CustLedEntry."Payment Status" := CustLedEntry."Payment Status"::Settled;
                                    CustLedEntry."Purch. Inv Created" := true;
                                    CustLedEntry.Modify();
                                    VendLedgEntryInv."Updated CLE" := true;
                                    VendLedgEntryInv.Modify();
                                end;
                                //SRBC-467 End
                            end;
                        end;
                    end;
                end;
            until VendLedgEntryInv.Next() = 0;
        RefundEpayAccount.CreatePurchaeInvoice();//SRBC-490
    end;

    local procedure FindApplnEntriesDtldtLedgEntry()
    var
        DtldVendLedgEntry1: Record "Detailed Vendor Ledg. Entry";
        DtldVendLedgEntry2: Record "Detailed Vendor Ledg. Entry";
        CreateVendLedgEntry: Record "Vendor Ledger Entry";
    begin
        DtldVendLedgEntry1.SetCurrentKey("Vendor Ledger Entry No.");
        DtldVendLedgEntry1.SetRange("Vendor Ledger Entry No.", VendLedgEntryInv."Entry No.");
        DtldVendLedgEntry1.SetRange(Unapplied, false);
        if DtldVendLedgEntry1.Find('-') then
            repeat
                if DtldVendLedgEntry1."Vendor Ledger Entry No." =
                   DtldVendLedgEntry1."Applied Vend. Ledger Entry No."
                then begin
                    DtldVendLedgEntry2.Init();
                    DtldVendLedgEntry2.SetCurrentKey("Applied Vend. Ledger Entry No.", "Entry Type");
                    DtldVendLedgEntry2.SetRange(
                      "Applied Vend. Ledger Entry No.", DtldVendLedgEntry1."Applied Vend. Ledger Entry No.");
                    DtldVendLedgEntry2.SetRange("Entry Type", DtldVendLedgEntry2."Entry Type"::Application);
                    DtldVendLedgEntry2.SetRange(Unapplied, false);
                    if DtldVendLedgEntry2.Find('-') then
                        repeat
                            if DtldVendLedgEntry2."Vendor Ledger Entry No." <>
                               DtldVendLedgEntry2."Applied Vend. Ledger Entry No."
                            then begin
                                CreateVendLedgEntry.SetCurrentKey("Entry No.");
                                CreateVendLedgEntry.SetRange("Entry No.", DtldVendLedgEntry2."Vendor Ledger Entry No.");
                                if CreateVendLedgEntry.Find('-') then
                                    AppliedVLENo := CreateVendLedgEntry."Entry No.";
                            end;
                        until DtldVendLedgEntry2.Next() = 0;
                end else begin
                    CreateVendLedgEntry.SetCurrentKey("Entry No.");
                    CreateVendLedgEntry.SetRange("Entry No.", DtldVendLedgEntry1."Applied Vend. Ledger Entry No.");
                    if CreateVendLedgEntry.Find('-') then
                        AppliedVLENo := CreateVendLedgEntry."Entry No.";
                end;
            until DtldVendLedgEntry1.Next() = 0;
    end;

    var
        CreateCustLedgEntry: Record "Cust. Ledger Entry";
        AppliedVLENo: Integer;
        VendLedgEntryInv: Record "Vendor Ledger Entry";
}