//SRBC-358 Created report after move out terminate this should be print
//SRBC-415 - SY - 26082025 - Added filter MoveOutTerminate
//SRBC-419 - SY - 03092025 - Did changes for Add Currency Symbol from GeneralLedgerSetup
report 50029 "New-Move Out"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './Layout/NewMoveOut.rdl';
    dataset
    {
        dataitem(Integer; Integer)
        {
            DataItemTableView = sorting(Number) where(Number = filter(1));
            dataitem("Temp Table"; "Temp Table")
            {
                DataItemTableView = sorting("Document No.", "Line No.");// where("Document No." = filter('<>SDH001'));
                DataItemLinkReference = Integer;
                column(Agreement_ID; Agreement_ID) { }
                column(Amount; Amount) { }
                column(Name; Name) { }
                column(Document_No_; "Document No.") { }
                column(Security_Deposit_Held; "Security Deposit Held") { }
                column(Security_Deposit_Refund; "Security Deposit Refund") { }
                column(Remaining_Amount; "Remaining Amount") { }
                column(Deduction_Security_Deposit_Amt; "Deduction Security Deposit Amt") { }
                column(Valid_Invalid; "Valid/Invalid") { }
                column(Posting_Date; "Posting Date") { }
                column(Location_Code; "Location Code") { }
                column(Account_Name; "Account Name") { }
                column(CompInfo_gRec_Name; CompInfo_gRec.Name) { }
                column(CompInfo_gRec_Picture; CompInfo_gRec.Picture) { }
                column(Contact_Name; ContactsName_gVar) { }
                column(today; Today) { }
                column(StudioNumber_gVar; StudioNumber_gVar) { }
                column(Contacts_address; Contacts_gRec[1].Address) { }
                column(Contacts_address2; Contacts_gRec[1]."Address 2") { }
                column(Contacts_city; Contacts_gRec[1].City) { }
                column(Contacts_country; Contacts_gRec[1]."Country/Region Code") { }
                column(Contacts_PostCode; Contacts_gRec[1]."Post Code") { }
                column(Contacts_address_2; Contacts_gRec[2].Address) { }
                column(Contacts_address2_2; Contacts_gRec[2]."Address 2") { }
                column(Contacts_city_2; Contacts_gRec[2].City) { }
                column(Contacts_country_2; Contacts_gRec[2]."Country/Region Code") { }
                column(Contacts_PostCode_2; Contacts_gRec[2]."Post Code") { }
                column(Contacts_address_3; Contacts_gRec[3].Address) { }
                column(Contacts_address2_3; Contacts_gRec[3]."Address 2") { }
                column(Contacts_city_3; Contacts_gRec[3].City) { }
                column(Contacts_country_3; Contacts_gRec[3]."Country/Region Code") { }
                column(Contacts_PostCode_3; Contacts_gRec[3]."Post Code") { }
                column(Contacts_address_4; Contacts_gRec[4].Address) { }
                column(Contacts_address2_4; Contacts_gRec[4]."Address 2") { }
                column(Contacts_city_4; Contacts_gRec[4].City) { }
                column(Contacts_country_4; Contacts_gRec[4]."Country/Region Code") { }
                column(Contacts_PostCode_4; Contacts_gRec[4]."Post Code") { }
                column(Contacts_address_5; Contacts_gRec[5].Address) { }
                column(Contacts_address2_5; Contacts_gRec[5]."Address 2") { }
                column(Contacts_city_5; Contacts_gRec[5].City) { }
                column(Contacts_country_5; Contacts_gRec[5]."Country/Region Code") { }
                column(Contacts_PostCode_5; Contacts_gRec[5]."Post Code") { }
                column(Contacts_address_6; Contacts_gRec[6].Address) { }
                column(Contacts_address2_6; Contacts_gRec[6]."Address 2") { }
                column(Contacts_city_6; Contacts_gRec[6].City) { }
                column(Contacts_country_6; Contacts_gRec[6]."Country/Region Code") { }
                column(Contacts_PostCode_6; Contacts_gRec[6]."Post Code") { }
                column(Contacts_address_7; Contacts_gRec[7].Address) { }
                column(Contacts_address2_7; Contacts_gRec[7]."Address 2") { }
                column(Contacts_city_7; Contacts_gRec[7].City) { }
                column(Contacts_country_7; Contacts_gRec[7]."Country/Region Code") { }
                column(Contacts_PostCode_7; Contacts_gRec[7]."Post Code") { }
                column(Contacts_address_8; Contacts_gRec[8].Address) { }
                column(Contacts_address2_8; Contacts_gRec[8]."Address 2") { }
                column(Contacts_city_8; Contacts_gRec[8].City) { }
                column(Contacts_country_8; Contacts_gRec[8]."Country/Region Code") { }
                column(Contacts_PostCode_8; Contacts_gRec[8]."Post Code") { }
                column(Contacts_address_9; Contacts_gRec[9].Address) { }
                column(Contacts_address2_9; Contacts_gRec[9]."Address 2") { }
                column(Contacts_city_9; Contacts_gRec[9].City) { }
                column(Contacts_country_9; Contacts_gRec[9]."Country/Region Code") { }
                column(Contacts_PostCode_9; Contacts_gRec[9]."Post Code") { }
                column(Contacts_address_10; Contacts_gRec[10].Address) { }
                column(Contacts_address2_10; Contacts_gRec[10]."Address 2") { }
                column(Contacts_city_10; Contacts_gRec[10].City) { }
                column(Contacts_country_10; Contacts_gRec[10]."Country/Region Code") { }
                column(Contacts_PostCode_10; Contacts_gRec[10]."Post Code") { }
                column(Security_Deposit_Description; "Security Deposit Description") { }
                column(SecurityDepositAmt; SecurityDepositAmt) { }
                column(ChairDepositAmt; ChairDepositAmt) { }
                column(AddSecurityDepositAmt_; AddSecurityDepositAmt) { }
                column(PaintDepositAmt; PaintDepositAmt) { }
                column(ConstractionDepositAmt; ConstractionDepositAmt) { }
                column(PetDepositAmt; PetDepositAmt) { }
                column(TotalDeductionSecurityDeposit_gVar; TotalDeductionSecurityDeposit_gVar) { }
                column(TotalSecurityDepositRefund_gVar; TotalSecurityDepositRefund_gVar) { }
                column(RemainingBalanceDue_gVar; RemainingBalanceDue_gVar) { }
                column(CRMUserID_gVar; CRMUserID_gVar) { }
                column(Local_Currency_Symbol; GeneralLedgerSetup."Local Currency Symbol") { }//SRBC-419
                trigger OnPreDataItem()
                var
                    TempTable: Record "Temp Table";
                    CLE: array[2] of Record "Cust. Ledger Entry";
                    MaxCLENo: Integer;
                begin
                    CLE[1].Reset();
                    CLE[1].SetRange("Agreement ID", AgreementID);
                    CLE[1].SetRange("Customer No.", CustomerNo);
                    CLE[1].SetRange(MoveOutTerminate, true);
                    if CLE[1].Find('+') then begin
                        MoveOutTerminateCLENo := CLE[1]."Entry No.";
                        AgreementID := CLE[1]."Agreement ID";
                        CustomerNo := CLE[1]."Customer No.";
                        CLE[1].SetRange(MoveOutTerminate);
                        if CLE[1].Find('+') then
                            MaxCLENo := CLE[1]."Entry No.";
                    end;
                    //Need to do some changes for findlast entry of moveout termiante & for that agreement
                    if (MoveOutTerminateCLENo <> 0) and (MaxCLENo <> 0) then begin
                        CLE[2].Reset();
                        CLE[2].SetRange("Entry No.", MoveOutTerminateCLENo, MaxCLENo);
                        CLE[2].SetRange("Agreement ID", AgreementID);
                        CLE[2].SetRange("Customer No.", CustomerNo);
                        CLE[2].SetAutoCalcFields(Amount);
                        if CLE[2].FindSet() then
                            repeat
                                if (CLE[2]."Document Type" = CLE[2]."Document Type"::Payment) and (CLE[2]."Payment Status" <> CLE[2]."Payment Status"::Adjustment) then begin
                                    TempTable_gRec.Init();
                                    TempTable_gRec."Document No." := 'SDH002';
                                    TempTable_gRec."Line No." := FindLastTempTableRec;
                                    TempTable_gRec."Posting Date" := CLE[2]."Posting Date";
                                    TempTable_gRec."Entry No." := CLE[2]."Entry No.";
                                    TempTable_gRec."Location Code" := CLE[2]."Charge/Payment Type";
                                    TempTable_gRec."Remaining Amount" := CLE[2].Amount;
                                    TempTable_gRec."Account Name" := CLE[2].Description;
                                    TempTable_gRec.Insert();
                                end;
                            until CLE[2].Next() = 0;
                    end;
                    TempTable.Reset();
                    TempTable.SetRange("Document No.", 'SDH006');
                    if TempTable.FindFirst() then
                        TempTable.DeleteAll();
                    GeneralLedgerSetup.Get();//SRBC-419
                    TotalDeductionSecurityDeposit_gVar := 0;
                    TotalSecurityDepositRefund_gVar := 0;
                    Clear(TempTable);
                    if TempTable.FindSet() then
                        repeat
                            TotalDeductionSecurityDeposit_gVar += TempTable."Deduction Security Deposit Amt";
                            TotalSecurityDepositRefund_gVar += TempTable."Security Deposit Refund";
                            RemainingBalanceDue_gVar += Abs(TempTable."Remaining Amount");
                        until TempTable.Next() = 0;
                end;
            }
            trigger OnAfterGetRecord()
            var
                TempTable_lRec: Record "Temp Table";
                TotalRemainingAmount_lVar: Decimal;
                TempTable2_lRec1: Record "Temp Table";
                IsHandled_lVar: Boolean;//SRBC-426
                IsHandled: Boolean;//SRBC-426
            begin
                Clear(TempTable_lRec);
                Clear(TempTable2_lRec1);
                Clear(TempTable_gRec);
                Clear(CustomerLedgerEntry_gRec);
                Clear(Agreement_gRec);
                Clear(CustomerLedgerEntry_gRec1);
                Clear(CustomerLedgerEntry_gRec2);

                CompInfo_gRec.Reset();
                CompInfo_gRec.Get();
                CompInfo_gRec.CalcFields(Picture);

                TempTable_lRec.Reset();
                TempTable_lRec.DeleteAll();
                if Agreement_gRec.Get(Agreement_ID) then begin
                    if Agreement_gRec.MoveoutTerminate then begin
                        //First Tab
                        CustomerLedgerEntry_gRec1.Reset();
                        CustomerLedgerEntry_gRec1.SetRange("Agreement ID", Agreement_ID);
                        CustomerLedgerEntry_gRec1.SetRange(MoveOutTerminate, true);
                        if CustomerLedgerEntry_gRec1.FindFirst() then;
                        CustomerLedgerEntry_gRec2.Reset();
                        CustomerLedgerEntry_gRec2.SetAutoCalcFields(Amount);
                        CustomerLedgerEntry_gRec2.SetRange("Agreement ID", Agreement_ID);
                        CustomerLedgerEntry_gRec2.SetRange("Customer No.", CustomerLedgerEntry_gRec1."Customer No.");
                        CustomerLedgerEntry_gRec2.SetFilter("Document Type", '%1', CustomerLedgerEntry_gRec2."Document Type"::"Credit Memo");
                        CustomerLedgerEntry_gRec2.SetFilter(Reversed, '%1', false);
                        CustomerLedgerEntry_gRec2.SetFilter("Charge/Payment Type", '%1|%2|%3|%4|%5|%6', 'PET DEPOSIT', 'LICENSE FEE SECURITY DEPOSIT', 'PAINT DEPOSIT', 'CHAIR DEPOSIT', 'STUDIO MODIFICATION DEPOSIT', 'ADDITIONAL SECURITY DEPOSIT');
                        if CustomerLedgerEntry_gRec2.FindSet() then begin
                            repeat
                                if CustomerLedgerEntry_gRec2."Charge/Payment Type" = 'PET DEPOSIT' then begin
                                    PetDepositAmt += Abs(CustomerLedgerEntry_gRec2.Amount);
                                end;
                                if CustomerLedgerEntry_gRec2."Charge/Payment Type" = 'LICENSE FEE SECURITY DEPOSIT' then begin
                                    SecurityDepositAmt += Abs(CustomerLedgerEntry_gRec2.Amount);
                                end;
                                if CustomerLedgerEntry_gRec2."Charge/Payment Type" = 'PAINT DEPOSIT' then begin
                                    PaintDepositAmt += Abs(CustomerLedgerEntry_gRec2.Amount);
                                end;
                                if CustomerLedgerEntry_gRec2."Charge/Payment Type" = 'CHAIR DEPOSIT' then begin
                                    ChairDepositAmt += Abs(CustomerLedgerEntry_gRec2.Amount);
                                end;
                                if CustomerLedgerEntry_gRec2."Charge/Payment Type" = 'STUDIO MODIFICATION DEPOSIT' then begin
                                    ConstractionDepositAmt += Abs(CustomerLedgerEntry_gRec2.Amount);
                                end;
                                if CustomerLedgerEntry_gRec2."Charge/Payment Type" = 'ADDITIONAL SECURITY DEPOSIT' then begin
                                    SecurityDepositAmt += Abs(CustomerLedgerEntry_gRec2.Amount);
                                end;
                            until CustomerLedgerEntry_gRec2.Next() = 0;
                        end;
                        //Forth Tab
                        //Remaining Balance Due
                        Clear(CustomerLedgerEntry_gRec2);
                        CustomerLedgerEntry_gRec2.Reset();
                        CustomerLedgerEntry_gRec2.SetAutoCalcFields("Remaining Amount");
                        CustomerLedgerEntry_gRec2.SetCurrentKey("Entry No.", "Posting Date");
                        CustomerLedgerEntry_gRec2.Ascending(false);
                        CustomerLedgerEntry_gRec2.SetFilter("Remaining Amount", '>%1', 0);
                        CustomerLedgerEntry_gRec2.SetRange("Customer No.", CustomerLedgerEntry_gRec1."Customer No.");
                        CustomerLedgerEntry_gRec2.SetFilter("Document Type", '<>%1', CustomerLedgerEntry_gRec2."Document Type"::Refund);//SRBC-419
                        if CustomerLedgerEntry_gRec2.FindSet() then
                            repeat
                                LineNo_gVar += 10000;
                                TempTable_gRec.Init();
                                TempTable_gRec."Document No." := 'SDH002';
                                TempTable_gRec."Line No." := FindLastTempTableRec;
                                TempTable_gRec."Posting Date" := CustomerLedgerEntry_gRec2."Posting Date";
                                TempTable_gRec."Entry No." := CustomerLedgerEntry_gRec2."Entry No.";
                                TempTable_gRec."Location Code" := CustomerLedgerEntry_gRec2."Charge/Payment Type";
                                TempTable_gRec."Remaining Amount" := CustomerLedgerEntry_gRec2."Remaining Amount";
                                TempTable_gRec."Account Name" := CustomerLedgerEntry_gRec2.Description;
                                TempTable_gRec.Insert();
                            until CustomerLedgerEntry_gRec2.Next() = 0;

                        //Second Tab
                        //Deductions From Security Deposit
                        Clear(CustomerLedgerEntry_gRec3);
                        CustomerLedgerEntry_gRec3.Reset();
                        CustomerLedgerEntry_gRec3.SetRange("Agreement ID", Agreement_ID);
                        CustomerLedgerEntry_gRec3.SetRange("Customer No.", CustomerLedgerEntry_gRec1."Customer No.");
                        CustomerLedgerEntry_gRec3.SetFilter("Document Type", '%1', CustomerLedgerEntry_gRec3."Document Type"::"Credit Memo");
                        CustomerLedgerEntry_gRec3.SetFilter(MoveOutTerminate, '%1', true);//SRBC-415 
                        if CustomerLedgerEntry_gRec3.FindSet() then
                            repeat
                                Clear(DetailedCustLedEntry);
                                DetailedCustLedEntry.Reset();
                                DetailedCustLedEntry.SetRange("Cust. Ledger Entry No.", CustomerLedgerEntry_gRec3."Entry No.");
                                DetailedCustLedEntry.SetRange(Unapplied, false);
                                DetailedCustLedEntry.SetRange("Entry Type", DetailedCustLedEntry."Entry Type"::Application);
                                if DetailedCustLedEntry.FindFirst() then begin
                                    if DetailedCustLedEntry."Cust. Ledger Entry No." = DetailedCustLedEntry."Applied Cust. Ledger Entry No." then begin
                                        DetailedCustLedEntry1.Reset();
                                        DetailedCustLedEntry1.SetCurrentKey("Applied Cust. Ledger Entry No.", "Entry Type");
                                        DetailedCustLedEntry1.SetRange("Applied Cust. Ledger Entry No.", DetailedCustLedEntry."Applied Cust. Ledger Entry No.");
                                        DetailedCustLedEntry1.SetFilter("Cust. Ledger Entry No.", '<>%1', DetailedCustLedEntry."Applied Cust. Ledger Entry No.");
                                        DetailedCustLedEntry1.SetRange("Entry Type", DetailedCustLedEntry1."Entry Type"::Application);
                                        DetailedCustLedEntry1.SetRange(Unapplied, false);
                                        if DetailedCustLedEntry1.FindSet() then
                                            repeat
                                                CustomerLedgerEntry_gRec4.Reset();
                                                if CustomerLedgerEntry_gRec4.Get(DetailedCustLedEntry1."Cust. Ledger Entry No.") then begin
                                                    TempTable_gRec.Init();
                                                    TempTable_gRec."Document No." := 'SDH003';
                                                    TempTable_gRec."Line No." := FindLastTempTableRec();
                                                    TempTable_gRec."Location Code" := CustomerLedgerEntry_gRec4."Charge/Payment Type";
                                                    TempTable_gRec."Deduction Security Deposit Amt" := Abs(DetailedCustLedEntry1.Amount);
                                                    TempTable_gRec."Account Name" := CustomerLedgerEntry_gRec4.Description;
                                                    TempTable_gRec."Entry No." := CustomerLedgerEntry_gRec4."Entry No.";
                                                    TempTable_gRec.Insert();
                                                end;
                                            until DetailedCustLedEntry1.Next() = 0;
                                    end;
                                end;
                            until CustomerLedgerEntry_gRec3.Next() = 0;
                        //SRBC-426 Start
                        //Third Tab
                        InsertSecurityDepositRefundsForfeits();

                        //SRBC-358 Start
                        Clear(CustomerLedgerEntry_gRec2);
                        CustomerLedgerEntry_gRec2.Reset();
                        CustomerLedgerEntry_gRec2.SetAutoCalcFields("Remaining Amount");
                        CustomerLedgerEntry_gRec2.SetRange(MoveOutTerminate, false); //SRBC-358
                        CustomerLedgerEntry_gRec2.SetRange("Customer No.", CustomerLedgerEntry_gRec1."Customer No.");
                        CustomerLedgerEntry_gRec2.SetFilter("Remaining Amount", '<%1', 0);
                        if CustomerLedgerEntry_gRec2.FindSet() then begin
                            Clear(TempTable2_lRec1);
                            TempTable2_lRec1.Init();
                            TempTable2_lRec1."Document No." := 'SDH001';
                            TempTable2_lRec1."Line No." := FindLastTempTableRec();
                            TempTable2_lRec1.Name := 'Open Payments to Refund';
                            TempTable2_lRec1."Security Deposit Description" := 'Open Payments to Refund';
                            repeat
                                TempTable2_lRec1."Security Deposit Refund" += Abs(CustomerLedgerEntry_gRec2."Remaining Amount");
                            until CustomerLedgerEntry_gRec2.Next() = 0;
                            TempTable2_lRec1.Insert();
                            Commit();
                        end;
                        ContactStudioDetails();
                    end;
                end;
            end;
        }
    }

    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group(GroupName)
                {
                    field(Agreement_ID; Agreement_ID)
                    {
                        ApplicationArea = all;
                        Caption = 'Agreement_ID';
                    }
                    field(CRMUserID_gVar; CRMUserID_gVar)
                    {
                        ApplicationArea = all;
                        Caption = 'User_ID';
                    }
                }
            }
        }
    }
    labels
    {
        securitydeposit = 'Security Deposit'; //One
        petdeposit = 'Pet Deposit'; //Two
        constructionmodificationamont = 'Construction/Modification Dep.';//Five
        paintwallpaperdepositamount = 'Paint/Wallpaper Deposit';//Three
        stylingchairdepositamount = 'Styling Chair Deposit'; //Four
        moveoutstatement = 'MOVE-OUT STATEMENT';
        date = 'Date';
        To = 'To:';
        salonrepublicLLC = 'Salon Republic, LLC';
        studio = 'Studio:';
        inaccordancewith = 'In accordance with Paragraph 5 of your License Agreement, your security deposit has been processed for refund/forfeit.';
        herewiththe = 'Herewith the details of amounts due on the ledger to which the Security Deposit has been applied (if any):';
        securtydepositheld = 'Security Deposits Held';
        totaldeposits = 'Total Deposits';
        deductionsfromsecuritydeposit = 'Deductions From Security Deposit';
        conveniencefee = 'Convenience Fee';
        rent = 'Rent';
        totaldeductions = 'Total Deductions';
        securitydepositrefunds = 'Security Deposit Refunds/Forfeits';
        comments = 'Comments';
        remanningbalancedue = 'Remaining Balance Due';
        forwardingaddress = 'Forwarding Address';
        anysecuritydepositsamount = 'Any Security Deposit amounts that may be refundable, will be mailed to the aforementioned forwarding address. Requests to change the forwarding address must be submitted to the Salon Manager within 24 hours.';
        anyremainingbalance = 'Any remaining balance is immediately due and payable to Salon Republic. Such balances must be settled in cashiers check or money order any may be mailed to Salon Republic (mailing address as stated above), or can be submitted in-person to the Salon Manager at the above mentioned Salon Republic address.';
        regards = 'Regards,';
        salonandproperymanager = 'Salon and Property Manager';
        totalrefunds = 'Total Refunds';
    }
    var
        SecurityDepositAmt: Decimal;
        PetDepositAmt: Decimal;
        ChairDepositAmt: Decimal;
        PaintDepositAmt: Decimal;
        AddSecurityDepositAmt: Decimal;
        ConstractionDepositAmt: Decimal;
        myInt: Integer;
        Agreement_ID: Guid;
        User_ID: Text;
        CustomerLedgerEntry_gRec: Record "Cust. Ledger Entry";
        CustomerLedgerEntry_gRec1: Record "Cust. Ledger Entry";
        CustomerLedgerEntry_gRec2: Record "Cust. Ledger Entry";
        CustomerLedgerEntry_gRec3: Record "Cust. Ledger Entry";
        CustomerLedgerEntry_gRec4: Record "Cust. Ledger Entry";
        CustomerLedgerEntry_gRec5: Record "Cust. Ledger Entry";

        TempTable_gRec: Record "Temp Table";
        TempTable_gRec1: Record "Temp Table";
        TempTable_gRec2: Record "Temp Table";
        TempTable_gRec3: Record "Temp Table";
        SalonBuilding_lRec: Record "Salon Building";
        TempTable_Temp: Record "Temp Table" temporary;
        LineNo_gVar: Integer;
        Agreement_gRec: Record Agreements;
        DetailedCustLedEntry: Record "Detailed Cust. Ledg. Entry";
        DetailedCustLedEntry1: Record "Detailed Cust. Ledg. Entry";
        TotalAmount_gVar: Decimal;
        ContactsName_gVar: Text[1000];
        StudioNumber_gVar: Code[100];
        TempBuffer_lRec: Record "Temp Table";
        Contacts_gRec: array[10] of Record Contact;
        CompInfo_gRec: Record "Company Information";
        TotalDeductionSecurityDeposit_gVar: Decimal;
        TotalSecurityDepositRefund_gVar: Decimal;
        RemainingBalanceDue_gVar: Decimal;
        CRMUserID_gVar: Text[100];
        //SRBC-419 Start
        GeneralLedgerSetup: Record "General Ledger Setup";//SRBC-419
        CustomerLedgerEnt_gRec: Record "Cust. Ledger Entry";
        MoveOutTerminate_gvar: Boolean;
        CheckRefundAmt: Decimal;
        DocusignRefundAmt: Decimal;
        EpaymentRefundAmt: Decimal;
        MoveOutTerminateRefundEntry_gVar: Boolean;
        IsHandled_gVar: Boolean;
        CreateCustLedgEntry: Record "Cust. Ledger Entry";
        CLE: Record "Cust. Ledger Entry";
        TempTable12: Record "Temp Table";
        TempTable123: Record "Temp Table";
        TempTable3: Record "Temp Table" temporary;
        RefundThrough_lTxt: Code[50];
        TempTable11: Record "Temp Table";
        MoveOutTerminateCLENo: Integer;
        AgreementID: Guid;
        CustomerNo: Code[20];

    //SRBC-419 End
    local procedure FindLastTempTableRec() LineNo: Integer
    var
        TempTable2_lRec: Record "Temp Table";
    begin
        Clear(TempTable2_lRec);
        TempTable2_lRec.SetCurrentKey("Line No.");
        TempTable2_lRec.Ascending(true);
        if TempTable2_lRec.FindLast() then
            LineNo := TempTable2_lRec."Line No." + 10000
        else
            LineNo := 10000;
    end;

    procedure ContactStudioDetails()
    var
        Contacts_gRec: array[10] of Record Contact;
        Studio_lRec: Record Studio;
    begin
        Contacts_gRec[1].Reset();
        Contacts_gRec[1].SetRange("CRM Contact ID", Agreement_gRec."Licensee 1");

        if Contacts_gRec[1].FindFirst() then begin
            if ContactsName_gVar = '' then
                ContactsName_gVar := Contacts_gRec[1].Name
            else
                ContactsName_gVar += ', ' + Contacts_gRec[1].Name;
        end;
        Contacts_gRec[2].SetRange("CRM Contact ID", Agreement_gRec."Licensee 2");
        if Contacts_gRec[2].FindFirst() then begin
            if ContactsName_gVar = '' then
                ContactsName_gVar := Contacts_gRec[2].Name
            else
                ContactsName_gVar += ', ' + Contacts_gRec[2].Name;
        end;
        Contacts_gRec[3].SetRange("CRM Contact ID", Agreement_gRec."Licensee 3");
        if Contacts_gRec[3].FindFirst() then begin
            if ContactsName_gVar = '' then
                ContactsName_gVar := Contacts_gRec[3].Name
            else
                ContactsName_gVar += ', ' + Contacts_gRec[3].Name;
        end;
        Contacts_gRec[4].SetRange("CRM Contact ID", Agreement_gRec."Licensee 4");
        if Contacts_gRec[4].FindFirst() then begin
            if ContactsName_gVar = '' then
                ContactsName_gVar := Contacts_gRec[4].Name
            else
                ContactsName_gVar += ', ' + Contacts_gRec[4].Name;
        end;
        Contacts_gRec[5].SetRange("CRM Contact ID", Agreement_gRec."Licensee 5");
        if Contacts_gRec[5].FindFirst() then begin
            if ContactsName_gVar = '' then
                ContactsName_gVar := Contacts_gRec[5].Name
            else
                ContactsName_gVar += ', ' + Contacts_gRec[5].Name;
        end;
        Contacts_gRec[6].SetRange("CRM Contact ID", Agreement_gRec."Licensee 6");
        if Contacts_gRec[6].FindFirst() then begin
            if ContactsName_gVar = '' then
                ContactsName_gVar := Contacts_gRec[6].Name
            else
                ContactsName_gVar += ', ' + Contacts_gRec[6].Name;
        end;
        Contacts_gRec[7].SetRange("CRM Contact ID", Agreement_gRec."Licensee 7");
        if Contacts_gRec[7].FindFirst() then begin
            if ContactsName_gVar = '' then
                ContactsName_gVar := Contacts_gRec[7].Name
            else
                ContactsName_gVar += ', ' + Contacts_gRec[7].Name;
        end;
        Contacts_gRec[8].SetRange("CRM Contact ID", Agreement_gRec."Licensee 8");
        if Contacts_gRec[8].FindFirst() then begin
            if ContactsName_gVar = '' then
                ContactsName_gVar := Contacts_gRec[8].Name
            else
                ContactsName_gVar += ', ' + Contacts_gRec[8].Name;
        end;
        Contacts_gRec[9].SetRange("CRM Contact ID", Agreement_gRec."Licensee 9");
        if Contacts_gRec[9].FindFirst() then begin
            if ContactsName_gVar = '' then
                ContactsName_gVar := Contacts_gRec[9].Name
            else
                ContactsName_gVar += ', ' + Contacts_gRec[9].Name;
        end;
        Contacts_gRec[10].SetRange("CRM Contact ID", Agreement_gRec."Licensee 10");
        if Contacts_gRec[10].FindFirst() then begin
            if ContactsName_gVar = '' then
                ContactsName_gVar := Contacts_gRec[10].Name
            else
                ContactsName_gVar += ', ' + Contacts_gRec[10].Name;
        end;
        Studio_lRec.Reset();
        Studio_lRec.SetRange(sr_StudioId, Agreement_gRec."Studio 1");
        if Studio_lRec.FindFirst() then begin
            if StudioNumber_gVar = '' then
                StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
            else
                StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
        end;
        Studio_lRec.SetRange(sr_StudioId, Agreement_gRec."Studio 2");
        if Studio_lRec.FindFirst() then begin
            if StudioNumber_gVar = '' then
                StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
            else
                StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
        end;
        Studio_lRec.SetRange(sr_StudioId, Agreement_gRec."Studio 3");
        if Studio_lRec.FindFirst() then begin
            if StudioNumber_gVar = '' then
                StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
            else
                StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
        end;
        Studio_lRec.SetRange(sr_StudioId, Agreement_gRec."Studio 4");
        if Studio_lRec.FindFirst() then begin
            if StudioNumber_gVar = '' then
                StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
            else
                StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
        end;
        Studio_lRec.SetRange(sr_StudioId, Agreement_gRec."Studio 5");
        if Studio_lRec.FindFirst() then begin
            if StudioNumber_gVar = '' then
                StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
            else
                StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
        end;
        Studio_lRec.SetRange(sr_StudioId, Agreement_gRec."Studio 6");
        if Studio_lRec.FindFirst() then begin
            if StudioNumber_gVar = '' then
                StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
            else
                StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
        end;
        Studio_lRec.SetRange(sr_StudioId, Agreement_gRec."Studio 7");
        if Studio_lRec.FindFirst() then begin
            if StudioNumber_gVar = '' then
                StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
            else
                StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
        end;
        Studio_lRec.SetRange(sr_StudioId, Agreement_gRec."Studio 8");
        if Studio_lRec.FindFirst() then begin
            if StudioNumber_gVar = '' then
                StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
            else
                StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
        end;
        Studio_lRec.SetRange(sr_StudioId, Agreement_gRec."Studio 9");
        if Studio_lRec.FindFirst() then begin
            if StudioNumber_gVar = '' then
                StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
            else
                StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
        end;
        Studio_lRec.SetRange(sr_StudioId, Agreement_gRec."Studio 10");
        if Studio_lRec.FindFirst() then begin
            if StudioNumber_gVar = '' then
                StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
            else
                StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
        end;
    end;

    procedure GetCRMUserID(userid_iCod: Text[100])
    begin
        CRMUserID_gVar := userid_iCod;
    end;

    procedure GetAgreementID(AgreementID_iGUID: Guid)
    begin
        Agreement_ID := AgreementID_iGUID;
    end;
    //SRBC-419 Start
    procedure ModifyTempTable(var TempRec: Record "Temp Table"; Amt: Decimal; var IsHandled: Boolean)
    var
        TempTable_lRec: Record "Temp Table";
    begin
        TempTable_lRec.Reset();
        TempTable_lRec.SetRange("Document No.", 'SDH002');
        TempTable_lRec.SetRange(Name, 'Refund_CLE');
        TempTable_lRec.SetRange("Location Code", TempRec."Location Code");
        if TempTable_lRec.FindFirst() then begin
            TempTable_lRec."Remaining Amount" := Abs(TempTable_lRec."Remaining Amount") + Amt;
            TempTable_lRec."Remaining Amount" := -TempTable_lRec."Remaining Amount";
            TempTable_lRec.Modify();
            IsHandled := true;
        end else
            TempRec."Remaining Amount" := Amt;
    end;
    //SRBC-419 End
    procedure InsertSecurityDepositRefundsForfeits()
    var
        TempTable1: Record "Temp Table";
        TempTable2: Record "Temp Table";
        CustomerLedgerEntry: Record "Cust. Ledger Entry";
        CustomerLedgerEntry2: Record "Cust. Ledger Entry";
        IsHandled: Boolean;
        IsHandled1: Boolean;
        AppliedAmountForRefund: Decimal;
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
        RefundAmt: Decimal;
        IsHandled_lVar: Boolean;
        Rec: Record "Cust. Ledger Entry";
    begin
        Clear(DetailedCustLedgEntry);
        Clear(TempTable1);
        IsHandled := false;
        IsHandled_lVar := false;
        AppliedAmountForRefund := 0;
        CustomerLedgerEntry.Reset();
        CustomerLedgerEntry.SetRange("Agreement ID", CustomerLedgerEntry_gRec1."Agreement ID");
        // CustomerLedgerEntry.SetRange("Customer No.", CustomerLedgerEntry_gRec1."Customer No.");
        CustomerLedgerEntry.SetFilter("Document Type", '%1|%2', CustomerLedgerEntry."Document Type"::"Credit Memo", CustomerLedgerEntry."Document Type"::Refund);
        CustomerLedgerEntry.SetAutoCalcFields(Amount, "Remaining Amount", RunningBalance);
        if CustomerLedgerEntry.FindSet() then
            repeat
                if CustomerLedgerEntry.MoveOutTerminate then
                    IsHandled := true;
                if IsHandled then begin
                    if CustomerLedgerEntry."Document Type" = CustomerLedgerEntry."Document Type"::"Credit Memo" then begin
                        //Case-I-Unapplied Entry
                        if CustomerLedgerEntry.Amount = CustomerLedgerEntry."Remaining Amount" then begin
                            TempTable1.Init();
                            TempTable1."Document No." := 'SDH001';
                            TempTable1."Line No." := FindLastTempTableRec;
                            TempTable1."Security Deposit Refund" := abs(CustomerLedgerEntry.Amount);
                            TempTable1.Name := CustomerLedgerEntry.Description;
                            TempTable1."Security Deposit Description" := CustomerLedgerEntry."Charge/Payment Type";
                            TempTable1.Insert();
                        end else begin
                            //Case-II-Fully Applied Entry
                            if CustomerLedgerEntry."Remaining Amount" = 0 then begin
                                RefundAmt := 0;
                                //Start Comment - 1
                                // DetailedCustLedgEntry.Reset();
                                // DetailedCustLedgEntry.SetRange("Cust. Ledger Entry No.", CustomerLedgerEntry."Entry No.");
                                // DetailedCustLedgEntry.SetRange(Unapplied, false);
                                // DetailedCustLedgEntry.SetRange("Entry Type", DetailedCustLedgEntry."Entry Type"::Application);
                                // if DetailedCustLedgEntry.FindSet() then begin
                                //     if DetailedCustLedgEntry."Document Type" = DetailedCustLedgEntry."Document Type"::Refund then begin
                                //         repeat
                                //             RefundAmt += Abs(DetailedCustLedgEntry.Amount);
                                //             //
                                //             CustomerLedgerEntry2.Reset();
                                //             if CustomerLedgerEntry2.Get(DetailedCustLedgEntry."Applied Cust. Ledger Entry No.") then begin
                                //                 RefundThrough_lTxt := '';
                                //                 TempTable3.Init();
                                //                 TempTable3."Document No." := 'SDH001';
                                //                 TempTable3."Line No." += 10000;
                                //                 TempTable3."Location Code" := 'Refund_Entry';
                                //                 TempTable3."Security Deposit Refund" := -DetailedCustLedgEntry.Amount;
                                //                 TempTable3.Name := CustomerLedgerEntry2.Description;
                                //                 TempTable3."Entry No." := CustomerLedgerEntry2."Entry No.";
                                //                 RefundThrough_lTxt := 'REFUND THROUGH ' + CustomerLedgerEntry2."Charge/Payment Type";
                                //                 TempTable3."Security Deposit Description" := RefundThrough_lTxt;
                                //                 TempTable3.Insert();
                                //             end;
                                //         //
                                //         until DetailedCustLedgEntry.Next() = 0;
                                //         TempTable1.Init();
                                //         TempTable1."Document No." := 'SDH001';
                                //         TempTable1."Line No." := FindLastTempTableRec;
                                //         TempTable1."Security Deposit Refund" := Abs(RefundAmt);
                                //         TempTable1.Name := CustomerLedgerEntry.Description;
                                //         TempTable1."Security Deposit Description" := CustomerLedgerEntry."Charge/Payment Type";
                                //         TempTable1.Insert();
                                //     end;
                                // end;
                                //End Comment - 1
                                Rec := CustomerLedgerEntry;
                                if Rec."Entry No." <> 0 then
                                    CreateCustLedgEntry := Rec;
                                DtldCustLedgEntry1.SetCurrentKey("Cust. Ledger Entry No.");
                                DtldCustLedgEntry1.SetRange("Cust. Ledger Entry No.", CreateCustLedgEntry."Entry No.");
                                DtldCustLedgEntry1.SetRange(Unapplied, false);
                                if DtldCustLedgEntry1.Find('-') then
                                    repeat
                                        if DtldCustLedgEntry1."Cust. Ledger Entry No." = DtldCustLedgEntry1."Applied Cust. Ledger Entry No." then begin
                                            DtldCustLedgEntry2.Init();
                                            DtldCustLedgEntry2.SetCurrentKey("Applied Cust. Ledger Entry No.", "Entry Type");
                                            DtldCustLedgEntry2.SetRange("Applied Cust. Ledger Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                                            DtldCustLedgEntry2.SetRange("Entry Type", DtldCustLedgEntry2."Entry Type"::Application);
                                            DtldCustLedgEntry2.SetRange(Unapplied, false);
                                            if DtldCustLedgEntry2.Find('-') then
                                                repeat
                                                    if DtldCustLedgEntry2."Cust. Ledger Entry No." <> DtldCustLedgEntry2."Applied Cust. Ledger Entry No." then begin
                                                        if (DtldCustLedgEntry2."Document Type" = DtldCustLedgEntry2."Document Type"::Refund) or
                                                        (DtldCustLedgEntry2."Document Type" = DtldCustLedgEntry2."Document Type"::"Credit Memo") then begin
                                                            Rec.SetCurrentKey("Entry No.");
                                                            Rec.SetRange("Entry No.", DtldCustLedgEntry2."Cust. Ledger Entry No.");
                                                            if Rec.Find('-') then begin
                                                                if (Rec."Document Type" = Rec."Document Type"::Refund) and (Rec."Document Type" = Rec."Document Type"::"Credit Memo") then begin
                                                                    RefundAmt += Abs(DtldCustLedgEntry2.Amount);
                                                                    RefundThrough_lTxt := '';
                                                                    TempTable3.Init();
                                                                    TempTable3."Document No." := 'SDH001';
                                                                    TempTable3."Line No." += 10000;
                                                                    TempTable3."Location Code" := 'Refund_Entry';
                                                                    TempTable3."Security Deposit Refund" := -DtldCustLedgEntry2.Amount;
                                                                    TempTable3.Name := Rec.Description;
                                                                    TempTable3."Entry No." := Rec."Entry No.";
                                                                    if (DtldCustLedgEntry2."Document Type" = DtldCustLedgEntry2."Document Type"::Refund) then
                                                                        RefundThrough_lTxt := 'REFUND THROUGH ' + Rec."Charge/Payment Type"
                                                                    else
                                                                        RefundThrough_lTxt := Rec."Charge/Payment Type";
                                                                    TempTable3."Security Deposit Description" := Rec."Charge/Payment Type";
                                                                    TempTable3.Insert();
                                                                end;
                                                            end;
                                                        end;
                                                    end;
                                                until DtldCustLedgEntry2.Next() = 0;
                                        end else begin
                                            if (DtldCustLedgEntry1."Document Type" = DtldCustLedgEntry1."Document Type"::Refund)
                                            or (DtldCustLedgEntry1."Document Type" = DtldCustLedgEntry1."Document Type"::"Credit Memo") then begin
                                                Rec.SetCurrentKey("Entry No.");
                                                Rec.SetRange("Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                                                if Rec.Find('-') then begin
                                                    if (Rec."Document Type" = Rec."Document Type"::Refund) and (Rec."Document Type" = Rec."Document Type"::"Credit Memo") then begin
                                                        RefundAmt += Abs(DtldCustLedgEntry1.Amount);
                                                        RefundThrough_lTxt := '';
                                                        TempTable3.Init();
                                                        TempTable3."Document No." := 'SDH001';
                                                        TempTable3."Line No." += 10000;
                                                        TempTable3."Location Code" := 'Refund_Entry';
                                                        TempTable3."Security Deposit Refund" := -DtldCustLedgEntry1.Amount;
                                                        TempTable3.Name := Rec.Description;
                                                        TempTable3."Entry No." := Rec."Entry No.";
                                                        TempTable3."Security Deposit Description" := Rec."Charge/Payment Type";
                                                        TempTable3.Insert();
                                                    end;
                                                end;
                                            end;
                                        end;
                                    until DtldCustLedgEntry1.Next() = 0;
                                if RefundAmt <> 0 then begin
                                    TempTable1.Init();
                                    TempTable1."Document No." := 'SDH001';
                                    TempTable1."Line No." := FindLastTempTableRec;
                                    TempTable1."Security Deposit Refund" := Abs(RefundAmt);
                                    TempTable1.Name := CustomerLedgerEntry.Description;
                                    TempTable1."Security Deposit Description" := CustomerLedgerEntry."Charge/Payment Type";
                                    TempTable1.Insert();
                                end;
                            end else begin
                                //Start Comment - 2
                                DetailedCustLedgEntry.Reset();
                                DetailedCustLedgEntry.SetRange("Cust. Ledger Entry No.", CustomerLedgerEntry."Entry No.");
                                DetailedCustLedgEntry.SetRange(Unapplied, false);
                                DetailedCustLedgEntry.SetRange("Entry Type", DetailedCustLedgEntry."Entry Type"::Application);
                                if DetailedCustLedgEntry.FindSet() then begin
                                    repeat
                                        if DetailedCustLedgEntry."Document Type" = DetailedCustLedgEntry."Document Type"::Refund then begin
                                            AppliedAmountForRefund += abs(DetailedCustLedgEntry.Amount);
                                            //
                                            CustomerLedgerEntry2.Reset();
                                            if CustomerLedgerEntry2.Get(DetailedCustLedgEntry."Applied Cust. Ledger Entry No.") then begin
                                                RefundThrough_lTxt := '';
                                                TempTable3.Init();
                                                TempTable3."Document No." := 'SDH001';
                                                TempTable3."Line No." += 10000;
                                                TempTable3."Location Code" := 'Refund_Entry';
                                                TempTable3."Security Deposit Refund" := -DetailedCustLedgEntry.Amount;
                                                TempTable3.Name := CustomerLedgerEntry2.Description;
                                                TempTable3."Entry No." := CustomerLedgerEntry2."Entry No.";
                                                RefundThrough_lTxt := 'REFUND THROUGH ' + CustomerLedgerEntry2."Charge/Payment Type";
                                                TempTable3."Security Deposit Description" := RefundThrough_lTxt;
                                                TempTable3.Insert();
                                            end;
                                            //
                                        end;
                                    until DetailedCustLedgEntry.Next() = 0;
                                    TempTable1.Init();
                                    TempTable1."Document No." := 'SDH001';
                                    TempTable1."Line No." := FindLastTempTableRec;
                                    TempTable1."Security Deposit Refund" := AppliedAmountForRefund + abs(CustomerLedgerEntry."Remaining Amount");
                                    TempTable1.Name := CustomerLedgerEntry.Description;
                                    TempTable1."Security Deposit Description" := CustomerLedgerEntry."Charge/Payment Type";
                                    TempTable1.Insert();
                                end;
                                //End Comment - 2
                                //Case-Partially Applied Entry
                            end;
                        end;
                    end else
                        if (CustomerLedgerEntry."Document Type" = CustomerLedgerEntry."Document Type"::Refund) then begin
                            if not IsHandled_lVar then begin
                                InsertAppliedEntry();
                                IsHandled_lVar := true;
                            end;
                            Clear(TempTable123);
                            TempTable123.Reset();
                            TempTable123.SetRange("Document No.", 'SDH006');
                            TempTable123.SetRange("Location Code", 'Refund_Entry');
                            TempTable123.SetRange("Entry No.", CustomerLedgerEntry."Entry No.");
                            if TempTable123.FindFirst() then
                                IsHandled1 := true
                            else
                                IsHandled1 := false;
                            RefundThrough_lTxt := '';
                            TempTable12.Init();
                            TempTable12."Document No." := 'SDH005';
                            TempTable12."Line No." := FindLastTempTableRec;
                            TempTable12."Posting Date" := CustomerLedgerEntry."Posting Date";
                            TempTable12."Entry No." := CustomerLedgerEntry."Entry No.";
                            RefundThrough_lTxt := 'REFUND THROUGH ' + CustomerLedgerEntry."Charge/Payment Type";
                            TempTable12."Location Code" := RefundThrough_lTxt;
                            if IsHandled1 then
                                TempTable12."Remaining Amount" := CustomerLedgerEntry.Amount - Abs(TempTable123."Deduction Security Deposit Amt")
                            else
                                TempTable12."Remaining Amount" := CustomerLedgerEntry.Amount;
                            TempTable12."Account Name" := CustomerLedgerEntry.Description;
                            TempTable12.Insert();
                        end;
                end;
            until CustomerLedgerEntry.Next() = 0;
        PrintPDFReport();
    end;

    procedure InsertAppliedEntry()
    var
        TempTable111: Record "Temp Table";
    begin
        if TempTable3.FindSet() then
            repeat
                TempTable12.Init();
                TempTable12."Document No." := 'SDH001';
                TempTable12."Line No." := FindLastTempTableRec;
                TempTable12."Location Code" := TempTable3."Location Code";
                TempTable12."Security Deposit Refund" := TempTable3."Security Deposit Refund";
                TempTable12.Name := TempTable3.Name;
                TempTable12."Security Deposit Description" := TempTable3."Security Deposit Description";
                TempTable12."Entry No." := TempTable3."Entry No.";
                TempTable11.Reset();
                TempTable11.SetRange("Document No.", 'SDH001');
                TempTable11.SetRange("Location Code", 'Refund_Entry');
                TempTable11.SetRange("Security Deposit Description", TempTable12."Security Deposit Description");
                if TempTable11.FindFirst() then begin
                    TempTable11."Security Deposit Refund" += TempTable3."Security Deposit Refund";
                    TempTable11.Modify();
                end else
                    TempTable12.Insert();
                TempTable111.Init();
                TempTable111.TransferFields(TempTable3);
                TempTable111."Document No." := 'SDH006';
                TempTable111."Line No." := FindLastTempTableRec;
                TempTable111."Deduction Security Deposit Amt" := TempTable3."Security Deposit Refund";
                TempTable111.Insert();
            until TempTable3.Next() = 0;
    end;

    procedure PrintPDFReport()
    var
        TempTable_: Record "Temp Table";
        TempTable_1: Record "Temp Table";
        TempTable_12: Record "Temp Table";
        TotalAmt: Decimal;
        TotalAmt1: Decimal;
        IsHandled: Boolean;
        IsHandled1: Boolean;
    begin
        TempTable_.Reset();
        TempTable_.SetRange("Document No.", 'SDH001');
        if TempTable_.CalcSums("Security Deposit Refund") then
            TotalAmt := TempTable_."Security Deposit Refund";

        TempTable12.SetRange("Document No.", 'SDH005');
        if TempTable12.FindSet() then
            repeat
                IsHandled := false;
                IsHandled1 := false;
                if TotalAmt = 0 then begin
                    Clear(TempTable_1);
                    TempTable_1.Init();
                    TempTable_1."Document No." := 'SDH002';
                    TempTable_1."Line No." := FindLastTempTableRec;
                    TempTable_1.Name := 'Refund_CLE';
                    TempTable_1."Posting Date" := TempTable12."Posting Date";
                    TempTable_1."Entry No." := TempTable12."Entry No.";
                    TempTable_1."Location Code" := TempTable12."Location Code";
                    TempTable_1."Account Name" := TempTable12."Account Name";
                    ModifyTempTable(TempTable_1, Abs(TempTable12."Remaining Amount"), IsHandled1);
                    if not IsHandled1 then begin
                        TempTable_1."Remaining Amount" := -TempTable_1."Remaining Amount";
                        TempTable_1.Insert();
                    end;
                    IsHandled := true;
                end;
                if TotalAmt >= TempTable12."Remaining Amount" then begin
                    Clear(TempTable_1);
                    TempTable_1.Init();
                    TempTable_1."Document No." := 'SDH001';
                    TempTable_1."Line No." := FindLastTempTableRec;
                    TempTable_1.Name := TempTable12."Account Name";
                    TempTable_1."Security Deposit Description" := TempTable12."Location Code";
                    Clear(TempTable11);
                    TempTable11.SetRange("Document No.", 'SDH001');
                    TempTable11.SetRange("Security Deposit Description", TempTable12."Location Code");
                    if TempTable11.FindFirst() then begin
                        TempTable11."Security Deposit Refund" += TempTable12."Remaining Amount";
                        TempTable11.Modify();
                    end else begin
                        TempTable_1."Security Deposit Refund" := -TempTable12."Remaining Amount";
                        TempTable_1.Insert();
                    end;
                    TotalAmt := TotalAmt - TempTable12."Remaining Amount";
                end;
                if not IsHandled then begin
                    if (TotalAmt <> 0) and (TotalAmt < TempTable12."Remaining Amount") then begin
                        TotalAmt1 := TempTable12."Remaining Amount" - TotalAmt;
                        Clear(TempTable_1);
                        TempTable_1.Init();
                        TempTable_1."Document No." := 'SDH001';
                        TempTable_1."Line No." := FindLastTempTableRec;
                        TempTable_1.Name := TempTable12."Account Name";
                        TempTable_1."Security Deposit Description" := TempTable12."Location Code";
                        //TempTable_1."Security Deposit Refund" := -TotalAmt;
                        Clear(TempTable11);
                        TempTable11.SetRange("Document No.", 'SDH001');
                        TempTable11.SetRange("Security Deposit Description", TempTable12."Location Code");
                        if TempTable11.FindFirst() then begin
                            TempTable11."Security Deposit Refund" += -TotalAmt;
                            TempTable11.Modify();
                        end else begin
                            TempTable_1."Security Deposit Refund" := -TotalAmt;
                            TempTable_1.Insert();
                        end;
                        if TotalAmt1 <> 0 then begin
                            Clear(TempTable_1);
                            TempTable_1.Init();
                            TempTable_1."Document No." := 'SDH002';
                            TempTable_1.Name := 'Refund_CLE';
                            TempTable_1."Line No." := FindLastTempTableRec;
                            TempTable_1."Posting Date" := TempTable12."Posting Date";
                            TempTable_1."Entry No." := TempTable12."Entry No.";
                            TempTable_1."Location Code" := TempTable12."Location Code";
                            TempTable_1."Account Name" := TempTable12."Account Name";
                            ModifyTempTable(TempTable_1, Abs(TotalAmt1), IsHandled1);
                            if not IsHandled1 then begin
                                TempTable_1."Remaining Amount" := -TempTable_1."Remaining Amount";
                                TempTable_1.Insert();
                            end;
                        end;
                        TotalAmt := 0;
                        TotalAmt1 := 0;
                    end;
                end;
                TempTable12.Delete();
                Commit();
            until TempTable12.Next() = 0;
    end;
}