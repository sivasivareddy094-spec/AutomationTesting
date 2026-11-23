/// <summary>
/// Report Print Charge Details (ID 50004).
/// </summary>
report 50004 "Print Charge Details"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    RDLCLayout = './Layout/PrintChargeDetails.rdl';
    dataset
    {
        dataitem("Cust. Ledger Entry"; "Cust. Ledger Entry")
        {
            RequestFilterFields = "Entry No.";
            DataItemTableView = where("Transaction Type" = filter(Charge));
            column(Entry_No_; "Entry No.") { }
            column(StatusText; StatusText) { }
            column(ShowHideColum; ShowHideColum) { }
            column(Open; Open) { }
            column(Payment_Status; "Payment Status") { }
            column(Posting_Date; "Posting Date") { }
            column(External_Document_No_; "External Document No.") { }
            column(Original_Amount; "Original Amount") { }
            column(Remaining_Amount; "Remaining Amount") { }
            column(Description; Description) { }
            column(SystemModifiedAt; SystemModifiedAt) { }
            column(CompInfo_Picture; CompInfo.Picture) { }
            column(CompInfo_Name; CompInfo.Name) { }
            column(CompInfo_Address; CompInfo.Address) { }
            column(CompInfo_Address2; CompInfo."Address 2") { }
            column(CompInfo_City; CompInfo.City) { }
            column(CompInfo_Country; CompInfo."Country/Region Code") { }
            column(CompInfo_State; CompInfo.County) { }
            column(CompInfo_PostCode; CompInfo."Post Code") { }
            column(Amount_; Abs(Amount)) { }
            column(AppliedCustryEntryNo1; AppliedCustryEntryNo1) { }
            column(GLNo_Name; GLNo_Name) { }
            column(ShowHide; ShowHide) { }
            column(G_L_Account_No_; GLEntry1."G/L Account No.") { }
            column(G_L_Account_Name; GLEntry1."G/L Account Name") { }
            column(GLNum_Name; GLEntry1."G/L Account No." + ' - ' + GLEntry1."G/L Account Name") { }
            column(GeneralLedgerSet_Currency; GeneralLedgerSetup."Local Currency Symbol") { }
            //1
            column(Contact_Name; Contact_lRec[1].Name) { }
            column(Contact_Address; Contact_lRec[1].Address) { }
            column(Contact_Add2; Contact_lRec[1]."Address 2") { }
            column(Contact_City; Contact_lRec[1].City) { }
            column(Contact_ZIPCode; Contact_lRec[1]."Post Code") { }
            column(Contact_CountryRegion; Contact_lRec[1]."Country/Region Code") { }
            //2
            column(Contact_Name2; Contact_lRec[2].Name) { }
            column(Contact_Address2; Contact_lRec[2].Address) { }
            column(Contact_Add22; Contact_lRec[2]."Address 2") { }
            column(Contact_City2; Contact_lRec[2].City) { }
            column(Contact_ZIPCode2; Contact_lRec[2]."Post Code") { }
            column(Contact_CountryRegion2; Contact_lRec[2]."Country/Region Code") { }
            //3
            column(Contact_Name3; Contact_lRec[3].Name) { }
            column(Contact_Address3; Contact_lRec[3].Address) { }
            column(Contact_Add3; Contact_lRec[3]."Address 2") { }
            column(Contact_City3; Contact_lRec[3].City) { }
            column(Contact_ZIPCode3; Contact_lRec[3]."Post Code") { }
            column(Contact_CountryRegion3; Contact_lRec[3]."Country/Region Code") { }
            //4
            column(Contact_Name4; Contact_lRec[4].Name) { }
            column(Contact_Address4; Contact_lRec[4].Address) { }
            column(Contact_Add4; Contact_lRec[4]."Address 2") { }
            column(Contact_City4; Contact_lRec[4].City) { }
            column(Contact_ZIPCode4; Contact_lRec[4]."Post Code") { }
            column(Contact_CountryRegion4; Contact_lRec[4]."Country/Region Code") { }
            //5
            column(Contact_Name5; Contact_lRec[5].Name) { }
            column(Contact_Address5; Contact_lRec[5].Address) { }
            column(Contact_Add5; Contact_lRec[5]."Address 2") { }
            column(Contact_City5; Contact_lRec[5].City) { }
            column(Contact_ZIPCode5; Contact_lRec[5]."Post Code") { }
            column(Contact_CountryRegion5; Contact_lRec[5]."Country/Region Code") { }
            //6
            column(Contact_Name6; Contact_lRec[6].Name) { }
            column(Contact_Address6; Contact_lRec[6].Address) { }
            column(Contact_Add6; Contact_lRec[6]."Address 2") { }
            column(Contact_City6; Contact_lRec[6].City) { }
            column(Contact_ZIPCode6; Contact_lRec[6]."Post Code") { }
            column(Contact_CountryRegion6; Contact_lRec[6]."Country/Region Code") { }
            //7
            column(Contact_Name7; Contact_lRec[7].Name) { }
            column(Contact_Address7; Contact_lRec[7].Address) { }
            column(Contact_Add7; Contact_lRec[7]."Address 2") { }
            column(Contact_City7; Contact_lRec[7].City) { }
            column(Contact_ZIPCode7; Contact_lRec[7]."Post Code") { }
            column(Contact_CountryRegion7; Contact_lRec[7]."Country/Region Code") { }
            //8
            column(Contact_Name8; Contact_lRec[8].Name) { }
            column(Contact_Address8; Contact_lRec[8].Address) { }
            column(Contact_Add8; Contact_lRec[8]."Address 2") { }
            column(Contact_City8; Contact_lRec[8].City) { }
            column(Contact_ZIPCode8; Contact_lRec[8]."Post Code") { }
            column(Contact_CountryRegion8; Contact_lRec[8]."Country/Region Code") { }
            dataitem("Detailed Cust. Ledg. Entry"; "Detailed Cust. Ledg. Entry")
            {
                DataItemLinkReference = "Cust. Ledger Entry";
                DataItemTableView = sorting("Entry No.") where(Unapplied = filter(false), "Entry Type" = filter(Application));
                DataItemLink = "Cust. Ledger Entry No." = field("Entry No.");
                column(Cust__Ledger_Entry_No_; "Cust. Ledger Entry No.") { }
                column(Applied_Cust__Ledger_Entry_No_; "Applied Cust. Ledger Entry No.") { }
                column(AmountDtld; Abs(Amount)) { }
                dataitem(CustLedgerEntry; "Cust. Ledger Entry")
                {
                    DataItemLink = "Entry No." = field("Applied Cust. Ledger Entry No.");
                    DataItemLinkReference = "Detailed Cust. Ledg. Entry";
                    DataItemTableView = sorting("Entry No.");
                    column(Entry_No_1; "Entry No.") { }
                    column(Posting_Date1; "Posting Date") { }
                    column(Charge_Payment_Type1; "Charge/Payment Type") { }
                    column(External_Document_No1; "External Document No.") { }
                    column(Payment_Status1; "Payment Status") { }
                    trigger OnAfterGetRecord()
                    begin
                        GLNo_Name := '';
                        CustPostingGroup.SetRange(Code, CustLedgerEntry."Customer Posting Group");
                        if CustPostingGroup.FindFirst() then begin
                            GLAccount.Reset();
                            GLAccount.SetRange("No.", CustPostingGroup."Receivables Account");
                            if GLAccount.FindFirst() then
                                GLNo_Name := GLAccount."No." + ' - ' + GLAccount.Name;
                        end;
                    end;
                }
            }
            trigger OnAfterGetRecord()
            var
                GLEntry: Record "G/L Entry";
                GLName: Text[100];
                Agreements_lRec: Record Agreements;
            begin
                GeneralLedgerSetup.Get();
                CompInfo.Get();
                CompInfo.CalcFields(Picture);

                if Agreements_lRec.Get("Cust. Ledger Entry"."Agreement ID") then begin
                    Contact_lRec[1].Reset();
                    Contact_lRec[1].SetRange("CRM Contact ID", Agreements_lRec."Licensee 1");
                    if Contact_lRec[1].FindFirst() then;
                    Contact_lRec[2].Reset();
                    Contact_lRec[2].SetRange("CRM Contact ID", Agreements_lRec."Licensee 2");
                    if Contact_lRec[2].FindFirst() then;

                    Contact_lRec[3].Reset();
                    Contact_lRec[3].SetRange("CRM Contact ID", Agreements_lRec."Licensee 3");
                    if Contact_lRec[3].FindFirst() then;

                    Contact_lRec[4].Reset();
                    Contact_lRec[4].SetRange("CRM Contact ID", Agreements_lRec."Licensee 4");
                    if Contact_lRec[4].FindFirst() then;

                    Contact_lRec[5].Reset();
                    Contact_lRec[5].SetRange("CRM Contact ID", Agreements_lRec."Licensee 5");
                    if Contact_lRec[5].FindFirst() then;

                    Contact_lRec[6].Reset();
                    Contact_lRec[6].SetRange("CRM Contact ID", Agreements_lRec."Licensee 6");
                    if Contact_lRec[6].FindFirst() then;

                    Contact_lRec[7].Reset();
                    Contact_lRec[7].SetRange("CRM Contact ID", Agreements_lRec."Licensee 7");
                    if Contact_lRec[7].FindFirst() then;

                    Contact_lRec[8].Reset();
                    Contact_lRec[8].SetRange("CRM Contact ID", Agreements_lRec."Licensee 8");
                    if Contact_lRec[8].FindFirst() then;
                end;

                StatusText := '';
                if "Cust. Ledger Entry".Open = true then begin
                    StatusText := 'UNPAID';
                    if "Cust. Ledger Entry"."Original Amount" - "Cust. Ledger Entry"."Remaining Amount" <> 0 then begin
                        ShowHide := 0;
                        ShowHideColum := 1;
                    end else
                        ShowHide := 1;
                end;
                if "Cust. Ledger Entry".Open = false then begin
                    StatusText := 'PAID';
                    ShowHideColum := 1;
                end;
                GLEntry.Reset();
                GLEntry.SetRange("Document No.", "Cust. Ledger Entry"."Document No.");
                GLEntry.SetRange("Posting Date", "Cust. Ledger Entry"."Posting Date");
                GLEntry.SetFilter("Bal. Account Type", '%1', "Bal. Account Type"::Customer);
                GLEntry.SetRange("Bal. Account No.", "Cust. Ledger Entry"."Customer No.");
                if GLEntry.FindFirst() then begin
                    if GLEntry1.Get(GLEntry."Entry No.") then
                        GLEntry1.CalcFields("G/L Account Name");
                end else begin
                    Clear(GLEntry);
                    GLEntry.Reset();
                    GLEntry.SetRange("Document No.", "Cust. Ledger Entry"."Document No.");
                    GLEntry.SetRange("Posting Date", "Cust. Ledger Entry"."Posting Date");
                    GLEntry.SetRange("Bal. Account Type", GLEntry."Bal. Account Type"::"G/L Account");
                    GLEntry.SetRange("Bal. Account No.", '');
                    GLEntry.SetFilter("Document Type", '%1|%2', GLEntry."Document Type"::" ", GLEntry."Document Type"::Invoice);
                    GLEntry.SetFilter(Amount, '<%1', 0);
                    if GLEntry.FindFirst() then
                        if GLEntry1.Get(GLEntry."Entry No.") then
                            GLEntry1.CalcFields("G/L Account Name");
                end;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(General) { }
            }
        }
        actions
        {
            area(processing)
            {
                action(ActionName) { ApplicationArea = All; }
            }
        }
    }
    labels
    {
        Chargehistory = 'Charge History';
        Paymenthistory = 'Payment History';
        Status = 'Status';
        Date = 'Date';
        Ref = 'Ref #';
        Account = 'Account';
        Amount = 'Amount';
        AmountPaid = 'Amount Paid';
        AmountDue = 'Amount Due';
        Lastmodifiedby = 'Last Modified By';
        Action = 'Action';
        Comments = 'Comments';
        Unpaid = 'UNPAID';
        Paid = 'PAID';
        NoPay = 'No Payments';
        PaymentType = 'Payment Type';
    }
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
        StatusText: Text[10];
        CompInfo: Record "Company Information";
        De: Record "Detailed Cust. Ledg. Entry";
        CustP: Record "Customer Posting Group";
        DetailedCustLedgerEntry: Record "Detailed Cust. Ledg. Entry";
        Amount: Decimal;
        CustPostingGroup: Record "Customer Posting Group";
        GLAccount: Record "G/L Account";
        GLNo_Name: Text[120];
        ShowHide: Integer;
        AppliedCustryEntryNo1: Integer;
        GLAcc_No_Name: Text[120];
        GLEntry1: Record "G/L Entry";
        ShowHideColum: Integer;
        Contact_lRec: array[8] of Record Contact;
}