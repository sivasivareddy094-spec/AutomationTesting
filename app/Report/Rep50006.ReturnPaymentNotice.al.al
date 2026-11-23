report 50006 "Return Payment Notice"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    PreviewMode = PrintLayout;
    Caption = 'Return Payment Notice';
    RDLCLayout = './Layout/ReturnPaymentNotice.rdl';
    dataset
    {
        dataitem("Cust. Ledger Entry"; "Cust. Ledger Entry")
        {
            RequestFilterFields = "Entry No.";
            DataItemTableView = where("Document Type" = filter(Payment | Refund));
            //DataItemTableView = where("Document Type" = filter(Payment | Refund), Reversed = filter(true), "Reversed Entry No." = filter(<> 0));
            //DataItemTableView = sorting("Entry No.") where(Reversed = filter(true), "Reversed Entry No." = filter(<> 0), "Document Type" = filter(Payment));
            column(Document_Type; "Document Type") { }
            column(Entry_No_; "Entry No.") { }
            column(Customer_No_; "Customer No.") { }
            column(CompInfo_Picture; CompInfo.Picture) { }
            column(CompInfo_Name; CompInfo.Name) { }
            column(CompInfo_Address; CompInfo.Address) { }
            column(CompInfo_Address2; CompInfo."Address 2") { }
            column(CompInfo_City; CompInfo.City) { }
            column(CompInfo_State; CompInfo.County) { }
            column(CompInfo_ZipCode; CompInfo."Post Code") { }
            column(Today; Today) { }
            column(Customer_Name; "Customer Name") { }
            column(Global_Dimension_2_Code; "Global Dimension 2 Code") { }
            //column(User_ID; "User ID") { }
            column(User_ID; CRMUserID_gVar) { }
            column(Amount_; Amount) { }
            column(Description; Description) { }
            column(GeneralLedgerSetup_Curr; GeneralLedgerSetup."Local Currency Symbol") { }
            dataitem(CustLedgerEntry1; "Cust. Ledger Entry")
            {
                DataItemLink = "Entry No." = field("Entry No.");
                DataItemLinkReference = "Cust. Ledger Entry";
                DataItemTableView = sorting("Entry No.") where(Reversed = filter(true), "Reversed Entry No." = filter(<> 0), "Document Type" = filter(Payment));
                column(Entry_No_1; "Entry No.") { }
                dataitem(CustLedgerEntry2; "Cust. Ledger Entry")
                {
                    DataItemTableView = sorting("Entry No.");
                    DataItemLink = "Entry No." = field("Reversed Entry No.");
                    DataItemLinkReference = CustLedgerEntry1;
                    column(Entry_No1; "Entry No.") { }
                    column(Document_No_; "Document No.") { }
                    column(Document_Date; "Document Date") { }
                    column(ChargePayment; "Charge/Payment Type") { }
                    column(Posting_Date; "Posting Date") { }
                    column(External_Document_No_; "External Document No.") { }
                    column(DtldCLE_Posting_Date; DetailCustLedgEnt."Posting Date") { }
                    column(DtldCLE_CLE_No; DetailCustLedgEnt."Cust. Ledger Entry No.") { }
                    column(DtldCLE_Amt; DetailCustLedgEnt.Amount) { }
                    dataitem("Detailed Cust. Ledg. Entry"; "Detailed Cust. Ledg. Entry")
                    {
                        DataItemTableView = sorting("Entry No.") where("Entry Type" = filter(Application));
                        DataItemLinkReference = CustLedgerEntry2;
                        DataItemLink = "Applied Cust. Ledger Entry No." = field("Entry No.");
                        dataitem(DetailedCustLedgEntry; "Detailed Cust. Ledg. Entry")
                        {
                            DataItemLinkReference = "Detailed Cust. Ledg. Entry";
                            DataItemTableView = sorting("Entry No.") where("Initial Document Type" = filter(<> Payment), "Source Code" = filter(<> 'UNAPPSALES'));
                            DataItemLink = "Applied Cust. Ledger Entry No." = field("Applied Cust. Ledger Entry No.");
                            column(Amount; Amount) { }
                            column(Cust__Ledger_Entry_No_; "Cust. Ledger Entry No.") { }
                            column(Posting_Date1; "Posting Date") { }
                            dataitem(CustLedgerEntry; "Cust. Ledger Entry")
                            {
                                DataItemLinkReference = DetailedCustLedgEntry;
                                DataItemTableView = sorting("Entry No.");
                                DataItemLink = "Entry No." = field("Cust. Ledger Entry No.");
                                column(Posting_Date2; "Posting Date") { }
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
                }
            }
            dataitem(CustLedgerEntry3; "Cust. Ledger Entry")
            {
                DataItemLinkReference = "Cust. Ledger Entry";
                DataItemTableView = sorting("Entry No.") where("Document Type" = filter(Refund));
                DataItemLink = "Entry No." = field("Entry No.");
                column(EntryNo1; "Entry No.") { }
                column(ChargePaymentType; "Charge/Payment Type") { }
                column(CustomerLedgerEntry_CustNo; CustomerLedgerEntry."Customer No.") { }
                column(PostingDate3; "Posting Date") { }
                column(Customer_No_3; "Customer No.") { }
                column(External_Document_No_3; "External Document No.") { }
                column(Amount_3; Amount) { }
                column(Description_3; Description) { }
                dataitem("Detailed Cust. Ledg. Entry3"; "Detailed Cust. Ledg. Entry")
                {
                    DataItemTableView = sorting("Entry No.") where("Entry Type" = filter(Application));
                    DataItemLinkReference = CustLedgerEntry3;
                    DataItemLink = "Cust. Ledger Entry No." = field("Entry No.");
                    dataitem(DetailedCustLedgEntry3; "Detailed Cust. Ledg. Entry")
                    {
                        DataItemLinkReference = "Detailed Cust. Ledg. Entry3";
                        DataItemTableView = sorting("Entry No.") where("Initial Document Type" = filter(<> Refund));
                        DataItemLink = "Applied Cust. Ledger Entry No." = field("Applied Cust. Ledger Entry No.");
                        column(Cust__Ledger_Entry_No_3; "Cust. Ledger Entry No.") { }
                        dataitem(DetailedCustLedgEntry4; "Detailed Cust. Ledg. Entry")
                        {
                            DataItemTableView = sorting("Entry No.") where("Initial Document Type" = filter(<> Payment), "Source Code" = filter(<> 'UNAPPSALES'));
                            DataItemLink = "Applied Cust. Ledger Entry No." = field("Cust. Ledger Entry No.");
                            DataItemLinkReference = DetailedCustLedgEntry3;
                            column(Cust__Ledger_Entry_No; "Cust. Ledger Entry No.") { }
                            column(Amount3; Amount) { }
                            column(Posting_Date_3; "Posting Date") { }
                            dataitem(CustLedgerEntry4; "Cust. Ledger Entry")
                            {
                                DataItemLinkReference = DetailedCustLedgEntry4;
                                DataItemTableView = sorting("Entry No.");
                                DataItemLink = "Entry No." = field("Cust. Ledger Entry No.");
                                column(Posting_Date_4; "Posting Date") { }
                                column(Original_Amount_4; "Original Amount") { }
                                dataitem("G/L Entry4"; "G/L Entry")
                                {
                                    DataItemTableView = sorting("Entry No.") where("Bal. Account Type" = filter(Customer));
                                    DataItemLinkReference = CustLedgerEntry4;
                                    DataItemLink = "Document No." = field("Document No."), "Posting Date" = field("Posting Date"), "Bal. Account No." = field("Customer No.");
                                    column(G_L_Account_No_4; "G/L Account No.") { }
                                    column(G_L_Account_Name_4; "G/L Account Name") { }
                                    column(GLAcc_No_Name4; "G/L Account No." + ' - ' + "G/L Account Name") { }
                                }
                            }
                        }
                    }
                }
            }
            trigger OnPreDataItem()
            begin
                CompInfo.Get();
                CompInfo.CalcFields(Picture);
                if GeneralLedgerSetup.Get() then;
            end;
        }
    }
    requestpage
    {
        layout
        {
            area(Content)
            {
                group(General)
                {
                    field(CRMUserID_gVar; CRMUserID_gVar)
                    {
                        ApplicationArea = all;
                        Caption = 'CRM UserID';
                    }
                }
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
        From = 'From';
        Date = 'Date';
        To = 'To';
        Dear = 'Dear';
        L11 = 'Your bank has returned your';
        L12 = 'for the amount of';
        L13 = 'for';
        L14 = 'The';
        L15 = 'was deposited on';
        L16 = 'The transaction reference is #';
        L20 = 'In addition, this makes your payment late, Which makes your rent subject to a late charge. There is a returned check fee for any payment that is returned for insufficient funds, as stated in your license agreement.';
        L30 = 'If you fail to make payment before the start of the next rent week, this matter may be referred to collections and evictions proceedings may be initiated.';
        L31 = 'Please make immediately arrangements within the next 24 hours to bring your account current by sending us certified funds (money order or certified check). The total amount now due is:';
        Charges = 'Charges';
        Account = 'Account';
        AmountOwed = 'Amount Owed';
        AmountPaid = 'Amount Paid';
        AppliedDate = 'Applied Date';
        Thankyoufrom = 'Thank you for your prompt cooperation.';
        Sincerely = 'Sincerely,';
        ComOwner = 'Excelle De Wet';
        Fromvalue = 'Salon Republic Santa Monica 5th';
    }

    var
        CompInfo: Record "Company Information";
        CustomerLedgerEntry: Record "Cust. Ledger Entry";
        DetailCustLedgEnt: Record "Detailed Cust. Ledg. Entry";
        EntNo: Integer;
        GeneralLedgerSetup: Record "General Ledger Setup";
        CRMUserID_gVar: Code[100];

    procedure GetCRMUserID(userid_iCod: Code[100])
    begin
        CRMUserID_gVar := userid_iCod;
    end;
    
}