/// <summary>
/// Report Payment Receipt (ID 50005).
/// </summary>
report 50005 "Payment Receipt"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    RDLCLayout = './Layout/PaymentReceipt.rdl';
    dataset
    {
        dataitem("Cust. Ledger Entry"; "Cust. Ledger Entry")
        {
            RequestFilterFields = "Entry No.";
            DataItemTableView = where("Document Type" = filter(Payment), "Transaction Type" = filter(Payment));
            column(Open; Open) { }
            column(Entry_No_; "Entry No.") { }
            column(Posting_Date; "Posting Date") { }
            column(Charge_Payment_Type; "Charge/Payment Type") { }
            column(External_Document_No_; "External Document No.") { }
            column(Original_Amount; "Original Amount") { }
            column(Description; Description) { }
            column(Customer_Name; "Customer Name") { }
            column(CompInfo; CompInfo.Picture) { }
            column(CompInfo_Name; CompInfo.Name) { }
            column(CompInfo_Address; CompInfo.Address) { }
            column(CompInfo_Address2; CompInfo."Address 2") { }
            column(CompInfo_City; CompInfo.City) { }
            column(CompInfo_State; CompInfo.County) { }
            column(CompInfo_ZipCode; CompInfo."Post Code") { }
            column(Cust_Address; Cust.Address) { }
            column(Cust_Address2; Cust."Address 2") { }
            column(Cust_City; Cust.City) { }
            column(Cust_State; Cust.County) { }
            column(Cust_ZipCode; Cust."Post Code") { }
            column(GeneralLedgerSetup_Curr; GeneralLedgerSetup."Local Currency Symbol") { }
            column(Contact_Name; Contact_lRec.Name) { }
            column(Contact_Address; Contact_lRec.Address) { }
            column(Contact_Add2; Contact_lRec."Address 2") { }
            column(Contact_City; Contact_lRec.City) { }
            column(Contact_PostCode; Contact_lRec."Post Code") { }
            column(Contact_CountryRegionCode; Contact_lRec."Country/Region Code") { }
            dataitem("Detailed Cust. Ledg. Entry"; "Detailed Cust. Ledg. Entry")
            {
                DataItemTableView = sorting("Entry No.") where("Entry Type" = filter(Application), Unapplied = filter(false));
                DataItemLinkReference = "Cust. Ledger Entry";
                DataItemLink = "Document No." = field("Document No."), "Posting Date" = field("Posting Date");
                dataitem(DetailedCustLedgEntry; "Detailed Cust. Ledg. Entry")
                {
                    DataItemLinkReference = "Detailed Cust. Ledg. Entry";
                    DataItemTableView = sorting("Entry No.") where("Initial Document Type" = filter(<> Payment));
                    DataItemLink = "Applied Cust. Ledger Entry No." = field("Applied Cust. Ledger Entry No.");
                    column(Amount; Amount) { }
                    column(Cust__Ledger_Entry_No_; "Cust. Ledger Entry No.") { }
                    column(Posting_Date1; "Posting Date") { }
                    dataitem(CustLedgerEntry; "Cust. Ledger Entry")
                    {
                        DataItemLinkReference = DetailedCustLedgEntry;
                        DataItemTableView = sorting("Entry No.");
                        DataItemLink = "Entry No." = field("Cust. Ledger Entry No.");
                        column(Posting_Date_; "Posting Date") { }
                        column(Original_Amount_; "Original Amount") { }
                        dataitem("G/L Entry"; "G/L Entry")
                        {
                            DataItemTableView = sorting("Entry No.") where("Bal. Account Type" = filter(Customer));
                            DataItemLinkReference = CustLedgerEntry;
                            DataItemLink = "Document No." = field("Document No."), "Posting Date" = field("Posting Date"), "Bal. Account No." = field("Customer No.");
                            column(G_L_Account_No_; "G/L Account No.") { }
                            column(G_L_Account_Name; "G/L Account Name") { }
                            column(GLAcc_No_Name; "G/L Account No." + ' - ' + "G/L Account Name") { }
                        }
                    }
                }
            }
            trigger OnAfterGetRecord()
            begin
                CompInfo.Get();
                CompInfo.CalcFields(Picture);
                GeneralLedgerSetup.Get();
                if Cust.Get("Cust. Ledger Entry"."Customer No.") then;

                Contact_lRec.Reset();
                Contact_lRec.SetRange("CRM Contact ID", "Cust. Ledger Entry".License);
                if Contact_lRec.FindFirst() then;
            end;
        }
    }
    labels
    {
        PaymentReceipt = 'Payment Receipt';
        ReceivedFrom = 'Received From:';
        PaymentInfo = 'Payment Information';
        Date = 'Date';
        PaymentType = 'Payment Type';
        Reference = 'Reference #';
        Amt = 'Amount';
        Comments = 'Comments';
        AppliedCharges = 'Applied Charges';
        Account = 'Account';
        AmountOwed = 'Amount Owed';
        AmountPaid = 'Amount Paid';
        AppliedDate = 'Applied Date';
        CustomerName = 'Cust. Name';
        PurchaseOrder = 'Purchase Order';
        Thankyoufrom = 'Thank you for your payment.';
    }
    var
        CompInfo: Record "Company Information";
        Cust: Record Customer;
        DtldCLE: Record "Detailed Cust. Ledg. Entry";
        AmountDtldCst: Decimal;
        GeneralLedgerSetup: Record "General Ledger Setup";
        Contact_lRec: Record Contact;
}