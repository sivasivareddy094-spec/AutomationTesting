/// <summary>
/// Report Discount Detail (ID 50003).
/// </summary>
report 50003 "Discount Detail"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    RDLCLayout = './Layout/DiscountDetail.rdl';
    dataset
    {
        dataitem("Cust. Ledger Entry"; "Cust. Ledger Entry")
        {
            RequestFilterFields = "Entry No.";
            DataItemTableView = where("Transaction Type" = filter(Discount));
            column(Entry_No_; "Entry No.") { }
            Column(Payment_Status; "Payment Status") { }
            column(Posting_Date; "Posting Date") { }
            column(External_Document_No_; "External Document No.") { }
            column(Original_Amount; "Original Amount") { }
            column(Original_Remaining_Amt; Abs("Original Amount" - "Remaining Amount")) { }
            column(Remaining_Amount; "Remaining Amount") { }
            column(SystemModifiedAt; SystemModifiedAt) { }
            column(Description; Description) { }
            column(CompInfo_Picture; CompInfo.Picture) { }
            column(CompInfo_Name; CompInfo.Name) { }
            column(CompInfo_Address; CompInfo.Address) { }
            column(CompInfo_Address2; CompInfo."Address 2") { }
            column(CompInfo_City; CompInfo.City) { }
            column(CompInfo_Country; CompInfo."Country/Region Code") { }
            column(CompInfo_State; CompInfo.County) { }
            column(CompInfo_PostCode; CompInfo."Post Code") { }
            column(GeneralLedgerSetup_Curr; GeneralLedgerSetup."Local Currency Symbol") { }
            //1
            column(Contact_Name; Contact_lRec[1].Name) { }
            column(Contact_Address; Contact_lRec[1].Address) { }
            column(Contact_Add2; Contact_lRec[1]."Address 2") { }
            column(Contact_City; Contact_lRec[1].City) { }
            column(Contact_ZIPCode; Contact_lRec[1]."Post Code") { }
            column(Contact_Country; Contact_lRec[1]."Country/Region Code") { }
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
            dataitem("G/L Entry"; "G/L Entry")
            {
                DataItemTableView = sorting("Entry No.") where("Bal. Account Type" = filter(Customer));
                DataItemLinkReference = "Cust. Ledger Entry";
                DataItemLink = "Document No." = field("Document No."), "Posting Date" = field("Posting Date"), "Bal. Account No." = field("Customer No.");
                column(G_L_Account_No_; "G/L Account No.") { }
                column(G_L_Account_Name; "G/L Account Name") { }
                column(GLAcc_No_Name; "G/L Account No." + ' - ' + "G/L Account Name") { }
            }
            trigger OnPreDataItem()
            begin
                CompInfo.Get();
                CompInfo.CalcFields(Picture);
                GeneralLedgerSetup.Get();
            end;

            trigger OnAfterGetRecord()
            var
                Agreements_lRec: Record Agreements;
            begin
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
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(GroupName) { }
            }
        }
        actions
        {
            area(processing)
            {
                action(ActionName)
                {
                    ApplicationArea = All;
                    ToolTip = 'Executes the ActionName action.';
                }
            }
        }
    }
    labels
    {
        chargehistory = 'Charge History';
        status = 'Status';
        date = 'Date';
        ref = 'Ref #';
        account = 'Account';
        amount = 'Amount';
        amountpaid = 'Amount Paid';
        amountdue = 'Amount Due';
        lastmodifyby = 'Last Modify By';
        action = 'Action';
        comments = 'Comments';
    }
    var
        GLEntry: Record "G/L Entry";
        GLAccNo: Code[20];
        GLAccName: Text[100];
        GLAcc_No_Name: Text[150];
        CompInfo: Record "Company Information";
        GeneralLedgerSetup: Record "General Ledger Setup";
        Contact_lRec: array[8] of Record Contact;

}