//SRBC-358 Created report after move out terminate this should be print
//SRBC-415 - SY - 26082025 - Added filter MoveOutTerminate
//SRBC-419 - SY - 03092025 - Did changes for Add Currency Symbol from GeneralLedgerSetup
//SRBC-426 - SY - 14102025 - Did changes for this Jira
//SRBC-539 - NU - 15102026 - Did changes in the trigger OnAfterGetRecord to add a filter of MoveOutterminate boolean on CLE
report 50024 "Move Out Terminate 2"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './Layout/MoveOutTerminate2.rdl';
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
                //
                column(CompInfo_gRec_Name; CompInfo_gRec.Name) { }
                column(CompInfo_gRec_Picture; CompInfo_gRec.Picture) { }
                column(Contact_Name; ContactsName_gVar) { }
                column(today; Today) { }
                //column(Salon_address; SalonBuilding_lRec.sr_salonn_address) { }
                column(StudioNumber_gVar; StudioNumber_gVar) { }
                // column(Open; Open) { }ttt
                //Start 
                column(Contacts_address; Contacts_gRec[1].Address) { }
                column(Contacts_address2; Contacts_gRec[1]."Address 2") { }
                column(Contacts_city; Contacts_gRec[1].City) { }
                column(Contacts_country; Contacts_gRec[1]."Country/Region Code") { }
                column(Contacts_PostCode; Contacts_gRec[1]."Post Code") { }
                //
                column(Contacts_address_2; Contacts_gRec[2].Address) { }
                column(Contacts_address2_2; Contacts_gRec[2]."Address 2") { }
                column(Contacts_city_2; Contacts_gRec[2].City) { }
                column(Contacts_country_2; Contacts_gRec[2]."Country/Region Code") { }
                column(Contacts_PostCode_2; Contacts_gRec[2]."Post Code") { }
                //
                column(Contacts_address_3; Contacts_gRec[3].Address) { }
                column(Contacts_address2_3; Contacts_gRec[3]."Address 2") { }
                column(Contacts_city_3; Contacts_gRec[3].City) { }
                column(Contacts_country_3; Contacts_gRec[3]."Country/Region Code") { }
                column(Contacts_PostCode_3; Contacts_gRec[3]."Post Code") { }
                //
                column(Contacts_address_4; Contacts_gRec[4].Address) { }
                column(Contacts_address2_4; Contacts_gRec[4]."Address 2") { }
                column(Contacts_city_4; Contacts_gRec[4].City) { }
                column(Contacts_country_4; Contacts_gRec[4]."Country/Region Code") { }
                column(Contacts_PostCode_4; Contacts_gRec[4]."Post Code") { }
                //
                column(Contacts_address_5; Contacts_gRec[5].Address) { }
                column(Contacts_address2_5; Contacts_gRec[5]."Address 2") { }
                column(Contacts_city_5; Contacts_gRec[5].City) { }
                column(Contacts_country_5; Contacts_gRec[5]."Country/Region Code") { }
                column(Contacts_PostCode_5; Contacts_gRec[5]."Post Code") { }
                //
                column(Contacts_address_6; Contacts_gRec[6].Address) { }
                column(Contacts_address2_6; Contacts_gRec[6]."Address 2") { }
                column(Contacts_city_6; Contacts_gRec[6].City) { }
                column(Contacts_country_6; Contacts_gRec[6]."Country/Region Code") { }
                column(Contacts_PostCode_6; Contacts_gRec[6]."Post Code") { }
                //
                column(Contacts_address_7; Contacts_gRec[7].Address) { }
                column(Contacts_address2_7; Contacts_gRec[7]."Address 2") { }
                column(Contacts_city_7; Contacts_gRec[7].City) { }
                column(Contacts_country_7; Contacts_gRec[7]."Country/Region Code") { }
                column(Contacts_PostCode_7; Contacts_gRec[7]."Post Code") { }
                //
                column(Contacts_address_8; Contacts_gRec[8].Address) { }
                column(Contacts_address2_8; Contacts_gRec[8]."Address 2") { }
                column(Contacts_city_8; Contacts_gRec[8].City) { }
                column(Contacts_country_8; Contacts_gRec[8]."Country/Region Code") { }
                column(Contacts_PostCode_8; Contacts_gRec[8]."Post Code") { }
                //
                column(Contacts_address_9; Contacts_gRec[9].Address) { }
                column(Contacts_address2_9; Contacts_gRec[9]."Address 2") { }
                column(Contacts_city_9; Contacts_gRec[9].City) { }
                column(Contacts_country_9; Contacts_gRec[9]."Country/Region Code") { }
                column(Contacts_PostCode_9; Contacts_gRec[9]."Post Code") { }
                //
                column(Contacts_address_10; Contacts_gRec[10].Address) { }
                column(Contacts_address2_10; Contacts_gRec[10]."Address 2") { }
                column(Contacts_city_10; Contacts_gRec[10].City) { }
                column(Contacts_country_10; Contacts_gRec[10]."Country/Region Code") { }
                column(Contacts_PostCode_10; Contacts_gRec[10]."Post Code") { }
                //
                column(Security_Deposit_Description; "Security Deposit Description") { }
                column(SecurityDepositAmt; SecurityDepositAmt) { }
                column(ChairDepositAmt; ChairDepositAmt) { }
                column(AddSecurityDepositAmt_; AddSecurityDepositAmt) { }
                column(PaintDepositAmt; PaintDepositAmt) { }
                column(ConstractionDepositAmt; ConstractionDepositAmt) { }
                column(PetDepositAmt; PetDepositAmt) { }
                //
                column(TotalDeductionSecurityDeposit_gVar; TotalDeductionSecurityDeposit_gVar) { }
                column(TotalSecurityDepositRefund_gVar; TotalSecurityDepositRefund_gVar) { }
                column(RemainingBalanceDue_gVar; RemainingBalanceDue_gVar) { }
                column(CRMUserID_gVar; CRMUserID_gVar) { }
                column(Local_Currency_Symbol; GeneralLedgerSetup."Local Currency Symbol") { }//SRBC-419
                trigger OnPreDataItem()
                var
                    TempTable: Record "Temp Table";
                begin
                    GeneralLedgerSetup.Get();//SRBC-419
                    TotalDeductionSecurityDeposit_gVar := 0;
                    TotalSecurityDepositRefund_gVar := 0;
                    Clear(TempTable);
                    // TempTable.SetFilter(Name, '<>%1', 'Refund_CLE');//SRBC-419
                    if TempTable.FindSet() then
                        repeat
                            TotalDeductionSecurityDeposit_gVar += TempTable."Deduction Security Deposit Amt";
                            TotalSecurityDepositRefund_gVar += TempTable."Security Deposit Refund";
                            RemainingBalanceDue_gVar += TempTable."Remaining Amount";
                        until TempTable.Next() = 0;
                    TotalSecurityDepositRefund_gVar := TotalSecurityDepositRefund_gVar - (DocusignRefundAmt + CheckRefundAmt + EpaymentRefundAmt);//SRBC-419
                end;
            }
            trigger OnAfterGetRecord()
            var
                TempTable_lRec: Record "Temp Table";
                TotalRemainingAmount_lVar: Decimal;
                TempTable2_lRec1: Record "Temp Table";
                IsHandled_lVar: Boolean;//SRBC-426
                IsHandled: Boolean;//SRBC-426
                Is_Handled: Boolean;//SRBC-426 16012025
            begin
                Clear(TempTable_lRec);
                Clear(TempTable2_lRec1);
                Clear(TempTable_gRec);
                Clear(CustomerLedgerEntry_gRec);
                Clear(Agreement_gRec);
                Clear(CustomerLedgerEntry_gRec1);
                Clear(CustomerLedgerEntry_gRec2);
                Is_Handled := false;//SRBC-426 16012025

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
                        if not CustomerLedgerEntry_gRec1.FindFirst() then begin//SRBC-426 16012025
                            CustomerLedgerEntry_gRec1.SetRange(MoveOutTerminate);//SRBC-426 16012025
                            if CustomerLedgerEntry_gRec1.FindFirst() then//SRBC-426 16012025
                                Is_Handled := true;
                        end;//SRBC-426 16012025
                        CustomerLedgerEntry_gRec2.Reset();
                        CustomerLedgerEntry_gRec2.SetAutoCalcFields(Amount);
                        CustomerLedgerEntry_gRec2.SetRange("Agreement ID", Agreement_ID);
                        CustomerLedgerEntry_gRec2.SetRange("Customer No.", CustomerLedgerEntry_gRec1."Customer No.");
                        CustomerLedgerEntry_gRec2.SetFilter("Document Type", '%1', CustomerLedgerEntry_gRec2."Document Type"::"Credit Memo");
                        CustomerLedgerEntry_gRec2.SetFilter(Reversed, '%1', false);
                        CustomerLedgerEntry_gRec2.SetRange(MoveOutTerminate, false);   //SRBC-539  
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
                                TempTable_gRec."Remaining Amount" := Abs(CustomerLedgerEntry_gRec2."Remaining Amount");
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
                                                    if (CustomerLedgerEntry_gRec3.SystemCreatedAt > CustomerLedgerEntry_gRec4.SystemCreatedAt) then begin
                                                        if (CustomerLedgerEntry_gRec4."Document Type" <> CustomerLedgerEntry_gRec4."Document Type"::Refund) then begin
                                                            TempTable_gRec.Init();
                                                            TempTable_gRec."Document No." := 'SDH003';
                                                            TempTable_gRec."Line No." := FindLastTempTableRec();
                                                            TempTable_gRec."Location Code" := CustomerLedgerEntry_gRec4."Charge/Payment Type";
                                                            TempTable_gRec."Deduction Security Deposit Amt" := Abs(DetailedCustLedEntry1.Amount);
                                                            TempTable_gRec."Account Name" := CustomerLedgerEntry_gRec4.Description;
                                                            TempTable_gRec."Entry No." := CustomerLedgerEntry_gRec4."Entry No.";
                                                            TempTable_gRec.Insert();
                                                        end;
                                                    end;
                                                end;
                                            until DetailedCustLedEntry1.Next() = 0;
                                    end;
                                end;
                            until CustomerLedgerEntry_gRec3.Next() = 0;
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
                        end;
                        //SRBC-358 End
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
        TempTable_CM: Record "Temp Table";
        TempTable_Ref: Record "Temp Table";
        TempTable_Ref1: Record "Temp Table";
        TempTable3: Record "Temp Table" temporary;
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
        TempTable_lRec.SetRange("Document No.", 'SDH001');
        TempTable_lRec.SetRange(Name, 'Refund_CLE');
        TempTable_lRec.SetRange("Security Deposit Description", TempRec."Security Deposit Description");
        if TempTable_lRec.FindFirst() then begin
            TempTable_lRec."Security Deposit Refund" := -Amt;
            TempTable_lRec.Modify();
            IsHandled := true;
        end else
            TempRec."Security Deposit Refund" := Amt;
    end;
    //SRBC-419 End

    procedure InsertSecurityDepositRefundsForfeits()
    var
        CustLedEntry: Record "Cust. Ledger Entry";
        CustLedEntry1: Record "Cust. Ledger Entry";
        IsHandled: array[5] of Boolean;
        Temp_Table_lRec: array[5] of Record "Temp Table";
        RemainingRefundAmt: Decimal;
        AppliedAmountofRefund: Decimal;
        Amount: Decimal;
        Amount1: Decimal;
        IsHandled1: Boolean;
        IsHandled2: Boolean;
        CLERemainingAmt: Decimal;

    begin
        IsHandled2 := false;
        CustLedEntry.Reset();
        CustLedEntry.SetRange("Agreement ID", CustomerLedgerEntry_gRec1."Agreement ID");
        CustLedEntry.SetRange("Customer No.", CustomerLedgerEntry_gRec1."Customer No.");
        CustLedEntry.SetFilter("Document Type", '%1', CustLedEntry."Document Type"::"Credit Memo");
        CustLedEntry.SetAutoCalcFields(Amount, "Remaining Amount");
        if CustLedEntry.FindSet() then
            repeat
                if CustLedEntry.MoveOutTerminate then
                    IsHandled[1] := true;
                if IsHandled[1] then begin
                    //Case-1 Unapplied Entry
                    if CustLedEntry.Amount = CustLedEntry."Remaining Amount" then
                        PrintReportForUnappliedEntry(CustLedEntry)
                    else begin
                        //Case-2 Fully Applied Entry
                        if CustLedEntry."Remaining Amount" = 0 then begin
                            PrintReportForFullyAppliedEntry(CustLedEntry);
                        end else begin
                            //Case-3 Partially Applied Entry
                            PrintReportForPartiallyAppliedEntry(CustLedEntry);
                        end;
                    end;
                end;
            until CustLedEntry.Next() = 0;
        InsertRefundEntryInThirdTab();//SRBC-426
        RemainingRefundAmt := 0;
        Clear(CustLedEntry1);
        CustLedEntry1.SetRange("Agreement ID", CustLedEntry."Agreement ID");
        CustLedEntry1.SetRange("Customer No.", CustLedEntry."Customer No.");
        CustLedEntry1.SetFilter("Entry No.", '>%1', CustLedEntry."Entry No.");
        CustLedEntry1.SetAutoCalcFields(Amount, "Remaining Amount");
        if CustLedEntry1.FindSet() then begin
            //Found Remaining applied amount in third tab  
            if CustLedEntry1."Document Type" = CustLedEntry1."Document Type"::Refund then begin
                Temp_Table_lRec[1].SetRange("Document No.", 'SDH001');
                if Temp_Table_lRec[1].CalcSums("Security Deposit Refund") then
                    RemainingRefundAmt := Temp_Table_lRec[1]."Security Deposit Refund";
            end;
            //RemainingRefundAmt := 30
            repeat
                if CustLedEntry1."Document Type" = CustLedEntry1."Document Type"::Refund then begin
                    //First case - If RemainingRefundAmt = 0 then
                    if RemainingRefundAmt = 0 then begin
                        IsHandled1 := false;
                        AppliedAmountofRefund := 0;
                        //Check Applied amount 
                        AppliedAmountofRefund := Abs(CustLedEntry1.Amount) - Abs(CustLedEntry1."Remaining Amount");
                        if AppliedAmountofRefund <> 0 then begin
                            //Inserting start for forth tab
                            AppliedAmountofRefund := Abs(CustLedEntry1."Remaining Amount");
                            if AppliedAmountofRefund <> 0 then begin
                                Temp_Table_lRec[3].Init();
                                Temp_Table_lRec[3]."Document No." := 'SDH002';
                                Temp_Table_lRec[3]."Line No." := FindLastTempTableRec;
                                Temp_Table_lRec[3].Name := 'Refund_CLE';
                                Temp_Table_lRec[3]."Entry No." := CustLedEntry1."Entry No.";
                                Temp_Table_lRec[3]."Account Name" := CustLedEntry1.Description;
                                Temp_Table_lRec[3]."Location Code" := 'Refund through ' + CustLedEntry1."Charge/Payment Type";
                                Temp_Table_lRec[2].Reset();
                                Temp_Table_lRec[2].SetRange("Document No.", 'SDH002');
                                Temp_Table_lRec[2].SetRange(Name, 'Refund_CLE');
                                Temp_Table_lRec[2].SetRange("Location Code", Temp_Table_lRec[3]."Location Code");
                                if Temp_Table_lRec[2].FindFirst() then begin
                                    Temp_Table_lRec[2]."Location Code" := 'Refund through ' + CustLedEntry1."Charge/Payment Type";
                                    Amount := Abs(Temp_Table_lRec[2]."Remaining Amount") + AppliedAmountofRefund;
                                    Temp_Table_lRec[2]."Remaining Amount" := -Amount;
                                    Temp_Table_lRec[2].Modify();
                                end else begin
                                    Temp_Table_lRec[3]."Remaining Amount" := -Abs(AppliedAmountofRefund);
                                    Temp_Table_lRec[3].Insert();
                                end;
                            end;
                        end else begin
                            if CustLedEntry1.Amount = CustLedEntry1."Remaining Amount" then begin
                                Temp_Table_lRec[3].Init();
                                Temp_Table_lRec[3]."Document No." := 'SDH002';
                                Temp_Table_lRec[3]."Line No." := FindLastTempTableRec;
                                Temp_Table_lRec[3].Name := 'Refund_CLE';
                                Temp_Table_lRec[3]."Entry No." := CustLedEntry1."Entry No.";
                                Temp_Table_lRec[3]."Account Name" := CustLedEntry1.Description;
                                Temp_Table_lRec[3]."Location Code" := 'Refund through ' + CustLedEntry1."Charge/Payment Type";
                                Temp_Table_lRec[2].Reset();
                                Temp_Table_lRec[2].SetRange("Document No.", 'SDH002');
                                Temp_Table_lRec[2].SetRange(Name, 'Refund_CLE');
                                Temp_Table_lRec[2].SetRange("Location Code", Temp_Table_lRec[3]."Location Code");
                                if Temp_Table_lRec[2].FindFirst() then begin
                                    Temp_Table_lRec[2]."Location Code" := 'Refund through ' + CustLedEntry1."Charge/Payment Type";
                                    Temp_Table_lRec[2]."Remaining Amount" := -(Abs(Temp_Table_lRec[2]."Remaining Amount") + Abs(CustLedEntry1.Amount));
                                    Temp_Table_lRec[2].Modify();
                                end else begin
                                    Temp_Table_lRec[3]."Remaining Amount" := -Abs(CustLedEntry1.Amount);
                                    Temp_Table_lRec[3].Insert();
                                end;
                                // end;
                            end;
                        end;
                    end else begin
                        //Second case - If RemainingRefundAmt = 0 then
                        //Check Applied amount 
                        CLERemainingAmt := Abs(CustLedEntry1."Remaining Amount");
                        if RemainingRefundAmt >= CLERemainingAmt then begin
                            Amount := CLERemainingAmt;
                            RemainingRefundAmt := RemainingRefundAmt - CLERemainingAmt;
                        end else begin
                            Amount := RemainingRefundAmt;
                            Amount1 := CLERemainingAmt - RemainingRefundAmt;
                            CLERemainingAmt := 0;
                            RemainingRefundAmt := 0;
                        end;
                        if Amount <> 0 then begin
                            TempTable_Ref.Init();
                            TempTable_Ref."Document No." := 'SDH001';
                            TempTable_Ref."Line No." += FindLastTempTableRec();
                            TempTable_Ref."Location Code" := 'Refund-Entry';
                            TempTable_Ref.Name := CustLedEntry1.Description;
                            TempTable_Ref."Entry No." := CustLedEntry1."Entry No.";
                            TempTable_Ref1.Reset();
                            TempTable_Ref1.SetRange("Document No.", 'SDH001');
                            TempTable_Ref1.SetRange("Location Code", 'Refund-Entry');
                            TempTable_Ref1.SetRange("Security Deposit Description", 'Refund Through ' + CustLedEntry1."Charge/Payment Type");
                            if TempTable_Ref1.FindFirst() then begin
                                TempTable_Ref1."Security Deposit Description" := 'Refund Through ' + CustLedEntry1."Charge/Payment Type";
                                TempTable_Ref1."Security Deposit Refund" := -(Abs(TempTable_Ref1."Security Deposit Refund") + Amount);
                                TempTable_Ref1.Modify();
                            end else begin
                                TempTable_Ref."Security Deposit Description" := 'Refund Through ' + CustLedEntry1."Charge/Payment Type";
                                TempTable_Ref."Security Deposit Refund" := -Amount;
                                TempTable_Ref.Insert();
                            end;
                            Amount := 0;
                        end;
                        // Commit();
                        if Amount1 <> 0 then begin
                            // if RemainingRefundAmt = AppliedAmountofRefund then;
                            Temp_Table_lRec[3].Init();
                            Temp_Table_lRec[3]."Document No." := 'SDH002';
                            Temp_Table_lRec[3]."Line No." := FindLastTempTableRec;
                            Temp_Table_lRec[3].Name := 'Refund_CLE';
                            Temp_Table_lRec[3]."Entry No." := CustLedEntry1."Entry No.";
                            Temp_Table_lRec[3]."Account Name" := CustLedEntry1.Description;
                            Temp_Table_lRec[3]."Location Code" := 'Refund through ' + CustLedEntry1."Charge/Payment Type";
                            if AppliedAmountofRefund <> CustLedEntry1.Amount then begin
                                Temp_Table_lRec[2].Reset();
                                Temp_Table_lRec[2].SetRange("Document No.", 'SDH002');
                                Temp_Table_lRec[2].SetRange(Name, 'Refund_CLE');
                                Temp_Table_lRec[2].SetRange("Location Code", Temp_Table_lRec[3]."Location Code");
                                if Temp_Table_lRec[2].FindFirst() then begin
                                    Temp_Table_lRec[2]."Location Code" := 'Refund through ' + CustLedEntry1."Charge/Payment Type";
                                    Amount := Abs(Temp_Table_lRec[2]."Remaining Amount") + Amount1;
                                    Temp_Table_lRec[2]."Remaining Amount" := -Amount;
                                    Temp_Table_lRec[2].Modify();
                                end else begin
                                    Temp_Table_lRec[3]."Remaining Amount" := -Amount1;
                                    Temp_Table_lRec[3].Insert();
                                end;
                            end;
                            Amount1 := 0;
                        end;
                    end;
                end;
                // CustLedEntry.CalcFields(Amount);
                if (CustLedEntry1."Document Type" = CustLedEntry1."Document Type"::Payment) and
                (CustLedEntry1."Payment Status" <> CustLedEntry1."Payment Status"::Adjustment) then begin
                    CustLedEntry.CalcFields(Amount, RunningBalance);
                    if CustLedEntry.RunningBalance > 0 then begin
                        if not IsHandled2 then begin
                            //Remaining Balance due
                            Temp_Table_lRec[3].Init();
                            Temp_Table_lRec[3]."Document No." := 'SDH002';
                            Temp_Table_lRec[3]."Line No." := FindLastTempTableRec;
                            Temp_Table_lRec[3]."Account Name" := CustLedEntry1.Description;
                            Temp_Table_lRec[3]."Location Code" := 'Balance due';
                            Temp_Table_lRec[3]."Remaining Amount" := CustLedEntry.RunningBalance;
                            Temp_Table_lRec[3].Insert();
                            IsHandled2 := true;
                        end;

                        //Payment Entry for Remaining Balance
                        if CustLedEntry1."Payment Status" <> CustLedEntry1."Payment Status"::Adjustment then begin
                            Temp_Table_lRec[3].Init();
                            Temp_Table_lRec[3]."Document No." := 'SDH002';
                            Temp_Table_lRec[3]."Line No." := FindLastTempTableRec;
                            Temp_Table_lRec[3]."Account Name" := CustLedEntry1.Description;
                            Temp_Table_lRec[3]."Location Code" := 'Payment to close balance due';
                            Temp_Table_lRec[3]."Remaining Amount" := -Abs(CustLedEntry1.Amount);
                            Temp_Table_lRec[3].Insert();
                        end;
                    end;
                end;
                Commit();
            until CustLedEntry1.Next() = 0;
        end;
    end;

    procedure PringRefundEntryInForthTab()
    var

    begin

    end;

    procedure InsertRefundEntryInThirdTab()
    var
        _TempTable: array[2] of Record "Temp Table";
        CustLedEntry: Record "Cust. Ledger Entry";
    begin
        if TempTable3.FindSet() then
            repeat
                _TempTable[1].Init();
                _TempTable[1]."Document No." := 'SDH001';
                _TempTable[1]."Line No." := FindLastTempTableRec;
                _TempTable[1]."Entry No." := TempTable3."Entry No.";
                _TempTable[1]."Location Code" := 'Refund-Entry';
                if CustLedEntry.Get(TempTable3."Entry No.") then;
                _TempTable[1].Name := CustLedEntry.Description;
                _TempTable[1]."Entry No." := CustLedEntry."Entry No.";
                // if CustLedEntry."Document Type" = CustLedEntry."Document Type"::Refund then begin
                _TempTable[2].Reset();
                _TempTable[2].SetRange("Document No.", 'SDH001');
                _TempTable[2].SetRange("Location Code", 'Refund-Entry');
                _TempTable[2].SetRange("Security Deposit Description", 'Refund Through ' + CustLedEntry."Charge/Payment Type");
                if _TempTable[2].FindFirst() then begin
                    _TempTable[2]."Security Deposit Description" := 'Refund Through ' + CustLedEntry."Charge/Payment Type";
                    _TempTable[2]."Security Deposit Refund" := -(Abs(_TempTable[2]."Security Deposit Refund") + Abs(TempTable3."Security Deposit Refund"));
                    // _TempTable[2]."Security Deposit Refund" := -_TempTable[2]."Security Deposit Refund";
                    _TempTable[2].Modify();
                    // end;
                end else begin
                    _TempTable[1]."Security Deposit Description" := 'Refund Through ' + CustLedEntry."Charge/Payment Type";
                    _TempTable[1]."Security Deposit Refund" := -TempTable3."Security Deposit Refund";
                    _TempTable[1].Insert();
                end;
            until TempTable3.Next() = 0;
    end;
    //SRBC-426 Start 
    //If CLE amount and remaining amount are equal 
    procedure PrintReportForUnappliedEntry(CLE: Record "Cust. Ledger Entry")
    var
    begin
        TempTable_CM.Init();
        TempTable_CM."Document No." := 'SDH001';
        TempTable_CM."Line No." := FindLastTempTableRec;
        TempTable_CM."Security Deposit Refund" := abs(CLE.Amount);
        TempTable_CM.Name := CLE.Description;
        TempTable_CM."Entry No." := CLE."Entry No.";
        TempTable_CM."Security Deposit Description" := CLE."Charge/Payment Type";
        TempTable_CM.Insert();
    end;

    //If CLE remaining amount are equal
    procedure PrintReportForFullyAppliedEntry(Rec: Record "Cust. Ledger Entry")
    var
        DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
        CreateCustLedgEntry: Record "Cust. Ledger Entry";
        EntNo: Integer;
        Amount: Decimal;
        ChargeType_Text: Text;
    begin
        Amount := 0;
        DtldCustLedgEntry1.SetCurrentKey("Cust. Ledger Entry No.");
        DtldCustLedgEntry1.SetRange("Cust. Ledger Entry No.", Rec."Entry No.");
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
                                CreateCustLedgEntry.SetCurrentKey("Entry No.");
                                CreateCustLedgEntry.SetRange("Entry No.", DtldCustLedgEntry2."Cust. Ledger Entry No.");
                                if CreateCustLedgEntry.Find('-') then begin
                                    if (CreateCustLedgEntry."Document Type" = CreateCustLedgEntry."Document Type"::Refund) or (CreateCustLedgEntry."Document Type" = CreateCustLedgEntry."Document Type"::"Credit Memo") then begin
                                        //For insert in Third Tab
                                        Amount += abs(DtldCustLedgEntry2.Amount);
                                        //For calculate calculated amount
                                        TempTable3.Init();
                                        TempTable3."Document No." := 'SDH001';
                                        TempTable3."Line No." += 10000;
                                        TempTable3."Entry No." := CreateCustLedgEntry."Entry No.";
                                        TempTable3."Security Deposit Refund" := abs(DtldCustLedgEntry2.Amount);
                                        TempTable3."Location Code" := 'Refund-Entry';
                                        TempTable3.Insert();
                                    end;
                                end;
                            end;
                        until DtldCustLedgEntry2.Next() = 0;
                end else begin
                    CreateCustLedgEntry.SetCurrentKey("Entry No.");
                    CreateCustLedgEntry.SetRange("Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                    if CreateCustLedgEntry.Find('-') then begin
                        if (CreateCustLedgEntry."Document Type" = CreateCustLedgEntry."Document Type"::Refund) or (CreateCustLedgEntry."Document Type" = CreateCustLedgEntry."Document Type"::"Credit Memo") then begin
                            //For insert in Third Tab
                            Amount += abs(DtldCustLedgEntry1.Amount);
                            //For calculate calculated amount
                            TempTable3.Init();
                            TempTable3."Document No." := 'SDH001';
                            TempTable3."Line No." += 10000;
                            TempTable3."Entry No." := CreateCustLedgEntry."Entry No.";
                            TempTable3."Security Deposit Refund" := abs(DtldCustLedgEntry1.Amount);
                            TempTable3.Insert();
                        end;
                    end;
                end;
            until DtldCustLedgEntry1.Next() = 0;
        if Amount <> 0 then begin
            TempTable_CM.Init();
            TempTable_CM."Document No." := 'SDH001';
            TempTable_CM."Line No." := FindLastTempTableRec;
            TempTable_CM."Security Deposit Refund" := Amount;
            TempTable_CM.Name := Rec.Description;
            TempTable_CM."Security Deposit Description" := Rec."Charge/Payment Type";
            TempTable_CM.Insert();
        end;
    end;

    procedure PrintReportForPartiallyAppliedEntry(Rec: Record "Cust. Ledger Entry")
    var
        DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
        CreateCustLedgEntry: Record "Cust. Ledger Entry";
        EntNo: Integer;
        Amount: Decimal;
        OriginalAmount: Decimal;
        RemainingAmount: Decimal;
    begin
        Rec.CalcFields(Amount, Rec."Remaining Amount");
        OriginalAmount := Abs(Rec.Amount);
        RemainingAmount := Abs(Rec."Remaining Amount");
        Amount := 0;
        DtldCustLedgEntry1.SetCurrentKey("Cust. Ledger Entry No.");
        DtldCustLedgEntry1.SetRange("Cust. Ledger Entry No.", Rec."Entry No.");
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
                                CreateCustLedgEntry.SetCurrentKey("Entry No.");
                                CreateCustLedgEntry.SetRange("Entry No.", DtldCustLedgEntry2."Cust. Ledger Entry No.");
                                if CreateCustLedgEntry.Find('-') then begin
                                    if (CreateCustLedgEntry."Document Type" = CreateCustLedgEntry."Document Type"::Refund) or
                                    (CreateCustLedgEntry."Document Type" = CreateCustLedgEntry."Document Type"::"Credit Memo") then begin
                                        //For insert in Third Tab
                                        Amount += abs(DtldCustLedgEntry2.Amount);
                                        //For calculate calculated amount
                                        TempTable3.Init();
                                        TempTable3."Document No." := 'SDH001';
                                        TempTable3."Line No." += 10000;
                                        TempTable3."Entry No." := CreateCustLedgEntry."Entry No.";
                                        TempTable3."Security Deposit Refund" := abs(DtldCustLedgEntry2.Amount);
                                        TempTable3.Insert();
                                    end;
                                end;
                            end;
                        until DtldCustLedgEntry2.Next() = 0;
                end else begin
                    CreateCustLedgEntry.SetCurrentKey("Entry No.");
                    CreateCustLedgEntry.SetRange("Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                    if CreateCustLedgEntry.Find('-') then begin
                        if (CreateCustLedgEntry."Document Type" = CreateCustLedgEntry."Document Type"::Refund) or
                        (CreateCustLedgEntry."Document Type" = CreateCustLedgEntry."Document Type"::"Credit Memo") then begin
                            //For insert in Third Tab
                            Amount += abs(DtldCustLedgEntry1.Amount);
                            TempTable3.Init();
                            TempTable3."Document No." := 'SDH001';
                            TempTable3."Line No." += 10000;
                            TempTable3."Entry No." := CreateCustLedgEntry."Entry No.";
                            TempTable3."Security Deposit Refund" := abs(DtldCustLedgEntry1.Amount);
                            TempTable3.Insert();
                        end;
                    end;
                end;
            until DtldCustLedgEntry1.Next() = 0;
        //Entry partially applied - then we need to print applied amount on Refund/Credit Memo & remaining Amount.
        if Amount <> 0 then begin
            TempTable_CM.Init();
            TempTable_CM."Document No." := 'SDH001';
            TempTable_CM."Line No." := FindLastTempTableRec;
            TempTable_CM."Security Deposit Refund" := Amount + RemainingAmount;
            TempTable_CM.Name := Rec.Description;
            TempTable_CM."Security Deposit Description" := Rec."Charge/Payment Type";
            TempTable_CM.Insert();
        end;
    end;
    //SRBC-426 End
}
