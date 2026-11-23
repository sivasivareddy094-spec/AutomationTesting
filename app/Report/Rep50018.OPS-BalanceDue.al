//SRBC-358 - SY - 02062025 - Did changes in Tab - Security Deposit Refunds/Forfeits
report 50018 "OPS-Balance Due"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './Layout/balancedue.rdl';
    dataset
    {
        dataitem("Cust. Ledger Entry"; "Cust. Ledger Entry")
        {
            RequestFilterFields = "Agreement ID";
            column(Entry_No_; "Entry No.") { }
            column(Customer_No_; "Customer No.") { }
            column(Charge_Payment_Type; "Charge/Payment Type") { }
            column(Remaining_Amount; "Remaining Amount") { }
            column(Description; Description) { }
            column(CompInfo_gRec_Name; CompInfo_gRec.Name) { }
            column(CompInfo_gRec_Picture; CompInfo_gRec.Picture) { }
            column(Contact_Name; ContactsName_gVar) { }
            column(today; Today) { }
            column(Salon_address; SalonBuilding_lRec.sr_salonn_address) { }
            column(StudioNumber_gVar; StudioNumber_gVar) { }
            column(Open; Open) { }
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
            //End
            column(GeneralLedgerSetup_gRec; GeneralLedgerSetup_gRec."Local Currency Symbol") { }
            column(Security_Deposit; Agreements_gRec.sr_securitydepositamount) { }
            column(Pet_Amount; Agreements_gRec.sr_petdepositamount) { }
            column(Styling_Chair_Deposit_Amount; Agreements_gRec.sr_stylingchairdepositamount) { }
            column(Paint_Wall_Paper_DepositAmt; Agreements_gRec.sr_paintwallpaperdepositamount) { }
            column(Constr_Mod_DepositAmt; Agreements_gRec.sr_constrmoddepositamount) { }
            column(CRMUserID; CRMUserID_gVar) { }
            dataitem("Temp Table"; "Temp Table")
            {
                DataItemTableView = sorting("Document No.", "Line No.") order(ascending) where("Document No." = Filter('OPS-001'));
                DataItemLinkReference = "Cust. Ledger Entry";
                column(Document_No_; "Document No.") { }
                column(Line_No_; "Line No.") { }
                column(Location_Code_Temp; "Location Code") { }
                column(Account_Name_Temp; "Account Name") { }
                column(Remaining_Amount_Temp; "Remaining Amount") { }
                column(Security_Deposit_Held_Temp; "Security Deposit Held") { }
                column(Deduction_Security_Deposit_Amt_Temp; "Deduction Security Deposit Amt") { }
                column(Valid_Invalid; "Valid/Invalid") { }
                column(Security_Deposit_Refund; "Security Deposit Refund") { }
                column(Show_Hide; "Show/Hide") { }
                column(Security_Deposit_Description; "Security Deposit Description") { }
                column(TotalDeductionSecurityDeposit_lVar_; TotalDeductionSecurityDeposit_gVar) { }
                column(TotalSecurityDepositRefund_lVar; TotalSecurityDepositRefund_gVar) { }
                column(RemainingBalanceDue_gVar; RemainingBalanceDue_gVar) { }
                column(SecurityDepRefundAmt_; SecurityDepRefundAmt_) { }//SRBC-358
                column(SecurityDepRefundDes; SecurityDepRefundDes) { }//SRBC-358
                trigger OnPreDataItem()
                var
                    TempTable_lRec: Record "Temp Table";
                begin
                    TotalDeductionSecurityDeposit_gVar := 0;
                    TotalSecurityDepositRefund_gVar := 0;
                    if TempTable_lRec.FindSet() then begin//SRBC-358
                        repeat
                            TotalDeductionSecurityDeposit_gVar += TempTable_lRec."Deduction Security Deposit Amt";
                            TotalSecurityDepositRefund_gVar += TempTable_lRec."Security Deposit Refund"; //SRBC-358
                            RemainingBalanceDue_gVar += TempTable_lRec."Remaining Amount";
                        until TempTable_lRec.Next() = 0;
                        //SRBC-358 Start
                        if SecurityDepRefundAmt_ <> 0 then
                            TotalSecurityDepositRefund_gVar += SecurityDepRefundAmt_;
                    end;
                    //SRBC-358 End
                end;
            }
            trigger OnPreDataItem()
            begin
                GeneralLedgerSetup_gRec.Get();
                CompInfo_gRec.Get();
                CompInfo_gRec.CalcFields(Picture);
                TotalAmount_gVar := 0;
                TotalAgreementAmount_gVar := 0;
            end;

            trigger OnAfterGetRecord()
            var
                Customer_lRec: Record Customer;
                Studio_lRec: Record Studio;
                CustomerLedgerEntry_lRec: Record "Cust. Ledger Entry";
                TempBuffer_lRec: Record "Temp Table";
                LineNo_lVar: Integer;
                TotalRemainingAmount_lVar: Decimal;
                IsHandled_lVar: Boolean;
                TotalAmount: Decimal;
                Amount: Decimal;
                TempTable2_lRec: Record "Temp Buffer";
                TempTable2_lRec1: Record "Temp Buffer";
                TotalAmt_lVar: Decimal;
                AgreementID_lVar: Guid;
                IsHandled: Boolean;//SRBC-358
            begin
                if CustNoCLE_gVar = '' then begin//For RUN loop only one time
                    CustNo_gVar := "Cust. Ledger Entry"."Customer No.";

                    ContactsName_gVar := '';
                    StudioNumber_gVar := '';
                    if Customer_lRec.Get("Cust. Ledger Entry"."Customer No.") then begin
                        Customer_lRec.CalcFields(Balance);

                        Clear(AgreementID_lVar);
                        AgreementID_lVar := Customer_lRec."CRM Agreement ID";
                        if Agreements_gRec.Get(AgreementID_lVar) then begin
                            Agreements_gRec.CalcFields(sr_securitydepositamount);
                            Agreements_gRec.CalcFields(sr_petdepositamount);
                            Agreements_gRec.CalcFields(sr_stylingchairdepositamount);
                            Agreements_gRec.CalcFields(sr_paintwallpaperdepositamount);
                            Agreements_gRec.CalcFields(sr_constrmoddepositamount);

                            TempTable2_lRec.Reset();
                            TempTable2_lRec.DeleteAll();

                            TempBuffer_lRec.Reset();
                            TempBuffer_lRec.DeleteAll();

                            if Agreements_gRec.sr_securitydepositamount <> 0 then begin
                                LineNo_lVar := FindLastTempTable2;
                                TempTable2_lRec.Init();
                                TempTable2_lRec."Document No." := 'TEMP001';
                                TempTable2_lRec."Line No." := LineNo_lVar;
                                TempTable2_lRec.Amount := Agreements_gRec.sr_securitydepositamount;
                                TempTable2_lRec.Insert();
                            end;
                            if Agreements_gRec.sr_petdepositamount <> 0 then begin
                                LineNo_lVar := FindLastTempTable2;
                                TempTable2_lRec.Init();
                                TempTable2_lRec."Document No." := 'TEMP001';
                                TempTable2_lRec."Line No." := LineNo_lVar;
                                TempTable2_lRec.Amount := Agreements_gRec.sr_petdepositamount;
                                TempTable2_lRec.Insert();
                            end;
                            if Agreements_gRec.sr_stylingchairdepositamount <> 0 then begin
                                LineNo_lVar := FindLastTempTable2;
                                TempTable2_lRec.Init();
                                TempTable2_lRec."Document No." := 'TEMP001';
                                TempTable2_lRec."Line No." := LineNo_lVar;
                                TempTable2_lRec.Amount := Agreements_gRec.sr_stylingchairdepositamount;
                                TempTable2_lRec.Insert();
                            end;
                            if Agreements_gRec.sr_paintwallpaperdepositamount <> 0 then begin
                                LineNo_lVar := FindLastTempTable2;
                                TempTable2_lRec.Init();
                                TempTable2_lRec."Document No." := 'TEMP001';
                                TempTable2_lRec."Line No." := LineNo_lVar;
                                TempTable2_lRec.Amount := Agreements_gRec.sr_paintwallpaperdepositamount;
                                TempTable2_lRec.Insert();
                            end;
                            if Agreements_gRec.sr_constrmoddepositamount <> 0 then begin
                                LineNo_lVar := FindLastTempTable2;
                                TempTable2_lRec.Init();
                                TempTable2_lRec."Document No." := 'TEMP001';
                                TempTable2_lRec."Line No." := LineNo_lVar;
                                TempTable2_lRec.Amount := Agreements_gRec.sr_constrmoddepositamount;
                                TempTable2_lRec.Insert();
                            end;

                            TotalAmount_gVar := Agreements_gRec.sr_securitydepositamount + Agreements_gRec.sr_petdepositamount + Agreements_gRec.sr_stylingchairdepositamount + Agreements_gRec.sr_paintwallpaperdepositamount + Agreements_gRec.sr_constrmoddepositamount;
                            // if TotalAmount_gVar < Customer_lRec.Balance then
                            //     TotalAmount_gVar := 0;
                            if Customer_lRec.Balance <= 0 then begin
                                TotalAmount_gVar := 0;
                                TotalAmount := 0;
                            end;
                            if (Customer_lRec.Balance > 0) and ((Customer_lRec.Balance <= TotalAmount_gVar)) then begin
                                TotalAmount := TotalAmount_gVar - Customer_lRec.Balance;
                                TotalAmount_gVar := Customer_lRec.Balance;
                            end;
                            if (TotalAmount = 0) and (TotalAmount_gVar = 0) then
                                InsertTempTable;
                            //TotalAgreementAmount_gVar := TotalAmount_gVar;
                            SalonBuilding_lRec.Reset();
                            SalonBuilding_lRec.SetRange(sr_CRMSalonPK, Agreements_gRec.sr_salonlocationid);
                            if SalonBuilding_lRec.FindFirst() then;
                            Contacts_gRec[1].Reset();
                            Contacts_gRec[1].SetRange("CRM Contact ID", Agreements_gRec."Licensee 1");

                            if Contacts_gRec[1].FindFirst() then begin
                                if ContactsName_gVar = '' then
                                    ContactsName_gVar := Contacts_gRec[1].Name
                                else
                                    ContactsName_gVar += ', ' + Contacts_gRec[1].Name;
                            end;
                            Contacts_gRec[2].SetRange("CRM Contact ID", Agreements_gRec."Licensee 2");
                            if Contacts_gRec[2].FindFirst() then begin
                                if ContactsName_gVar = '' then
                                    ContactsName_gVar := Contacts_gRec[2].Name
                                else
                                    ContactsName_gVar += ', ' + Contacts_gRec[2].Name;
                            end;
                            Contacts_gRec[3].SetRange("CRM Contact ID", Agreements_gRec."Licensee 3");
                            if Contacts_gRec[3].FindFirst() then begin
                                if ContactsName_gVar = '' then
                                    ContactsName_gVar := Contacts_gRec[3].Name
                                else
                                    ContactsName_gVar += ', ' + Contacts_gRec[3].Name;
                            end;
                            Contacts_gRec[4].SetRange("CRM Contact ID", Agreements_gRec."Licensee 4");
                            if Contacts_gRec[4].FindFirst() then begin
                                if ContactsName_gVar = '' then
                                    ContactsName_gVar := Contacts_gRec[4].Name
                                else
                                    ContactsName_gVar += ', ' + Contacts_gRec[4].Name;
                            end;
                            Contacts_gRec[5].SetRange("CRM Contact ID", Agreements_gRec."Licensee 5");
                            if Contacts_gRec[5].FindFirst() then begin
                                if ContactsName_gVar = '' then
                                    ContactsName_gVar := Contacts_gRec[5].Name
                                else
                                    ContactsName_gVar += ', ' + Contacts_gRec[5].Name;
                            end;
                            Contacts_gRec[6].SetRange("CRM Contact ID", Agreements_gRec."Licensee 6");
                            if Contacts_gRec[6].FindFirst() then begin
                                if ContactsName_gVar = '' then
                                    ContactsName_gVar := Contacts_gRec[6].Name
                                else
                                    ContactsName_gVar += ', ' + Contacts_gRec[6].Name;
                            end;
                            Contacts_gRec[7].SetRange("CRM Contact ID", Agreements_gRec."Licensee 7");
                            if Contacts_gRec[7].FindFirst() then begin
                                if ContactsName_gVar = '' then
                                    ContactsName_gVar := Contacts_gRec[7].Name
                                else
                                    ContactsName_gVar += ', ' + Contacts_gRec[7].Name;
                            end;
                            Contacts_gRec[8].SetRange("CRM Contact ID", Agreements_gRec."Licensee 8");
                            if Contacts_gRec[8].FindFirst() then begin
                                if ContactsName_gVar = '' then
                                    ContactsName_gVar := Contacts_gRec[8].Name
                                else
                                    ContactsName_gVar += ', ' + Contacts_gRec[8].Name;
                            end;
                            Contacts_gRec[9].SetRange("CRM Contact ID", Agreements_gRec."Licensee 9");
                            if Contacts_gRec[9].FindFirst() then begin
                                if ContactsName_gVar = '' then
                                    ContactsName_gVar := Contacts_gRec[9].Name
                                else
                                    ContactsName_gVar += ', ' + Contacts_gRec[9].Name;
                            end;
                            Contacts_gRec[10].SetRange("CRM Contact ID", Agreements_gRec."Licensee 10");
                            if Contacts_gRec[10].FindFirst() then begin
                                if ContactsName_gVar = '' then
                                    ContactsName_gVar := Contacts_gRec[10].Name
                                else
                                    ContactsName_gVar += ', ' + Contacts_gRec[10].Name;
                            end;
                            Studio_lRec.Reset();
                            Studio_lRec.SetRange(sr_StudioId, Agreements_gRec."Studio 1");
                            if Studio_lRec.FindFirst() then begin
                                if StudioNumber_gVar = '' then
                                    StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
                                else
                                    StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
                            end;
                            Studio_lRec.SetRange(sr_StudioId, Agreements_gRec."Studio 2");
                            if Studio_lRec.FindFirst() then begin
                                if StudioNumber_gVar = '' then
                                    StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
                                else
                                    StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
                            end;
                            Studio_lRec.SetRange(sr_StudioId, Agreements_gRec."Studio 3");
                            if Studio_lRec.FindFirst() then begin
                                if StudioNumber_gVar = '' then
                                    StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
                                else
                                    StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
                            end;
                            Studio_lRec.SetRange(sr_StudioId, Agreements_gRec."Studio 4");
                            if Studio_lRec.FindFirst() then begin
                                if StudioNumber_gVar = '' then
                                    StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
                                else
                                    StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
                            end;
                            Studio_lRec.SetRange(sr_StudioId, Agreements_gRec."Studio 5");
                            if Studio_lRec.FindFirst() then begin
                                if StudioNumber_gVar = '' then
                                    StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
                                else
                                    StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
                            end;
                            Studio_lRec.SetRange(sr_StudioId, Agreements_gRec."Studio 6");
                            if Studio_lRec.FindFirst() then begin
                                if StudioNumber_gVar = '' then
                                    StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
                                else
                                    StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
                            end;
                            Studio_lRec.SetRange(sr_StudioId, Agreements_gRec."Studio 7");
                            if Studio_lRec.FindFirst() then begin
                                if StudioNumber_gVar = '' then
                                    StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
                                else
                                    StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
                            end;
                            Studio_lRec.SetRange(sr_StudioId, Agreements_gRec."Studio 8");
                            if Studio_lRec.FindFirst() then begin
                                if StudioNumber_gVar = '' then
                                    StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
                                else
                                    StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
                            end;
                            Studio_lRec.SetRange(sr_StudioId, Agreements_gRec."Studio 9");
                            if Studio_lRec.FindFirst() then begin
                                if StudioNumber_gVar = '' then
                                    StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
                                else
                                    StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
                            end;
                            Studio_lRec.SetRange(sr_StudioId, Agreements_gRec."Studio 10");
                            if Studio_lRec.FindFirst() then begin
                                if StudioNumber_gVar = '' then
                                    StudioNumber_gVar := Format(Studio_lRec.sr_studio_number)
                                else
                                    StudioNumber_gVar += ', ' + Format(Studio_lRec.sr_studio_number);
                            end;
                            CustomerLedgerEntry_lRec.Reset();
                            CustomerLedgerEntry_lRec.SetAutoCalcFields("Remaining Amount");
                            CustomerLedgerEntry_lRec.SetCurrentKey("Entry No.", "Posting Date");
                            CustomerLedgerEntry_lRec.Ascending(false);
                            CustomerLedgerEntry_lRec.SetFilter("Remaining Amount", '>%1', 0);
                            CustomerLedgerEntry_lRec.SetRange("Customer No.", "Cust. Ledger Entry"."Customer No.");
                            if CustomerLedgerEntry_lRec.FindSet() then begin
                                repeat
                                    LineNo_lVar += 10000;
                                    TempBuffer_lRec.Init();
                                    TempBuffer_lRec."Document No." := 'OPS-001';
                                    TempBuffer_lRec."Line No." := LineNo_lVar;
                                    TempBuffer_lRec."Posting Date" := CustomerLedgerEntry_lRec."Posting Date";
                                    TempBuffer_lRec."Entry No." := CustomerLedgerEntry_lRec."Entry No.";
                                    TempBuffer_lRec."Location Code" := CustomerLedgerEntry_lRec."Charge/Payment Type";
                                    TempBuffer_lRec.Amount := CustomerLedgerEntry_lRec."Remaining Amount";
                                    TempBuffer_lRec."Account Name" := CustomerLedgerEntry_lRec.Description;
                                    TempBuffer_lRec.Insert();
                                until CustomerLedgerEntry_lRec.Next() = 0;
                            end;

                            if TotalAmount_gVar <> 0 then begin
                                TotalRemainingAmount_lVar := 0;
                                Clear(TempBuffer_lRec);//TempTable
                                TempBuffer_lRec.Reset();
                                if TempBuffer_lRec.FindSet() then
                                    repeat
                                        IsHandled_lVar := false;
                                        if TotalAmount_gVar = 0 then begin
                                            TempBuffer_lRec."Remaining Amount" := TempBuffer_lRec.Amount;
                                            TempBuffer_lRec."Valid/Invalid" := true;
                                            TempBuffer_lRec.Modify();
                                        end;
                                        if TotalAmount_gVar >= TempBuffer_lRec.Amount then begin
                                            TotalRemainingAmount_lVar := TotalAmount_gVar - TempBuffer_lRec.Amount;
                                            TempBuffer_lRec."Deduction Security Deposit Amt" := TempBuffer_lRec.Amount;
                                            TotalAmount_gVar := TotalRemainingAmount_lVar;
                                            TotalRemainingAmount_lVar := 0;
                                            IsHandled_lVar := true;
                                        end;
                                        if IsHandled_lVar = false then begin
                                            if (TotalAmount_gVar <= TempBuffer_lRec.Amount) and (TotalAmount_gVar <> 0) then begin
                                                TempBuffer_lRec."Remaining Amount" := TempBuffer_lRec.Amount - TotalAmount_gVar;
                                                TempBuffer_lRec."Deduction Security Deposit Amt" := TotalAmount_gVar;
                                                TempBuffer_lRec."Valid/Invalid" := true;
                                                TotalAmount_gVar := 0;
                                            end;
                                        end;
                                        TempBuffer_lRec.Modify();
                                    until TempBuffer_lRec.Next() = 0;
                            end else begin
                                Clear(TempBuffer_lRec);
                                if TempBuffer_lRec.FindSet() then
                                    repeat
                                        TempBuffer_lRec."Remaining Amount" := TempBuffer_lRec.Amount;
                                        TempBuffer_lRec."Valid/Invalid" := true;
                                        TempBuffer_lRec.Modify();
                                    until TempBuffer_lRec.Next() = 0;
                            end;

                            if TotalAmount_gVar <> 0 then
                                TotalAmount := TotalAmount + TotalAmount_gVar;
                            if TotalAmount <> 0 then begin
                                TempTable2_lRec1.Reset();
                                TempTable2_lRec1.SetCurrentKey(Amount);
                                TempTable2_lRec1.Ascending(false);
                                if TempTable2_lRec1.FindSet() then
                                    repeat
                                        Clear(TotalAmt_lVar);
                                        if TempTable2_lRec1.Amount = Agreements_gRec.sr_securitydepositamount then begin
                                            TotalAmt_lVar := SecurityDeposit(TotalAmount);
                                            TotalAmount := TotalAmt_lVar;
                                            if TotalAmount = 0 then
                                                exit;
                                        end;
                                        if TempTable2_lRec1.Amount = Agreements_gRec.sr_petdepositamount then begin
                                            TotalAmt_lVar := PetDeposit(TotalAmount);
                                            TotalAmount := TotalAmt_lVar;
                                            if TotalAmount = 0 then
                                                exit;
                                        end;
                                        if TempTable2_lRec1.Amount = Agreements_gRec.sr_stylingchairdepositamount then begin
                                            TotalAmt_lVar := StylingChairDeposit(TotalAmount);
                                            TotalAmount := TotalAmt_lVar;
                                            if TotalAmount = 0 then
                                                exit;
                                        end;
                                        if TempTable2_lRec1.Amount = Agreements_gRec.sr_paintwallpaperdepositamount then begin
                                            TotalAmt_lVar := PaintWallpaperDeposit(TotalAmount);
                                            TotalAmount := TotalAmt_lVar;
                                            if TotalAmount = 0 then
                                                exit;
                                        end;
                                        if TempTable2_lRec1.Amount = Agreements_gRec.sr_constrmoddepositamount then begin
                                            TotalAmt_lVar := ConstructionDeposit(TotalAmount);
                                            TotalAmount := TotalAmt_lVar;
                                            if TotalAmount = 0 then
                                                exit;
                                        end;
                                    until TempTable2_lRec1.Next() = 0;
                            end;
                        end;
                        //SRBC-358 Start
                        Clear(CustomerLedgerEntry_gRec2);
                        CustomerLedgerEntry_gRec2.Reset();
                        CustomerLedgerEntry_gRec2.SetAutoCalcFields("Remaining Amount");
                        CustomerLedgerEntry_gRec2.SetRange(MoveOutTerminate, false);
                        CustomerLedgerEntry_gRec2.SetRange("Customer No.", "Cust. Ledger Entry"."Customer No.");
                        CustomerLedgerEntry_gRec2.SetFilter("Remaining Amount", '<%1', 0);
                        if CustomerLedgerEntry_gRec2.FindSet() then begin
                            Clear(SecurityDepRefundAmt_);
                            Clear(SecurityDepRefundDes);
                            SecurityDepRefundDes := 'Open Payments to Refund';
                            Clear(TempBuffer_lRec);
                            if not TempBuffer_lRec.FindFirst() then begin
                                TempBuffer_lRec.Init();
                                TempBuffer_lRec."Document No." := 'OPS-001';
                                TempBuffer_lRec."Line No." := FindLastTempTableRec();
                                IsHandled := true;
                            end;
                            repeat
                                if IsHandled then
                                    TempBuffer_lRec."Security Deposit Refund" += Abs(CustomerLedgerEntry_gRec2."Remaining Amount")
                                else
                                    SecurityDepRefundAmt_ += Abs(CustomerLedgerEntry_gRec2."Remaining Amount");
                            until CustomerLedgerEntry_gRec2.Next() = 0;
                            if IsHandled then begin
                                TempBuffer_lRec."Security Deposit Description" := 'Open Payments to Refund';
                                TempBuffer_lRec.Insert();
                            end;
                        end;
                        //SRBC-358 End
                    end;
                end;
                CustNoCLE_gVar := CustNo_gVar;
                exit;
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
                action(LayoutName) { ApplicationArea = All; }
            }
        }
    }
    labels
    {

        moveoutstatement = 'MOVE-OUT STATEMENT';
        date = 'Date';
        To = 'To:';
        salonrepublicLLC = 'Salon Republic, LLC';
        studio = 'Studio:';
        inaccordancewith = 'In accordance with Paragraph 5 of your License Agreement, your security deposit has been processed for refund/forfeit.';
        herewiththe = 'Herewith the details of amounts due on the ledger to which the Security Deposit has been applied (if any):';
        securtydepositheld = 'Security Deposits Held';

        securitydeposit = 'Security Deposit'; //One
        petdeposit = 'Pet Deposit'; //Two
        constructionmodificationamont = 'Construction/Modification Dep.';//Five
        paintwallpaperdepositamount = 'Paint/Wallpaper Deposit';//Three
        stylingchairdepositamount = 'Styling Chair Deposit'; //Four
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
        CompInfo_gRec: Record "Company Information";
        ContactsName_gVar: Text[1000];
        StudioNumber_gVar: Code[100];
        SalonBuilding_lRec: Record "Salon Building";
        Agreements_gRec: Record Agreements;
        //Contacts_gRec: Record Contact;
        Contacts_gRec: array[10] of Record Contact;
        CustNo_gVar: Code[20];
        CustNoCLE_gVar: Code[20];
        GeneralLedgerSetup_gRec: Record "General Ledger Setup";
        TotalAmount_gVar: Decimal;
        TotalAgreementAmount_gVar: Decimal;
        RemainingBalanceDueTotal_gVar: Decimal;
        TotalDeductionSecurityDeposit_gVar: Decimal;
        TotalSecurityDepositRefund_gVar: Decimal;
        RemainingBalanceDue_gVar: Decimal;
        TempBuffer_lRec: Record "Temp Table";
        CRMUserID_gVar: Text[100];
        SecurityDepRefundAmt_: Decimal;//SRBC-358
        SecurityDepRefundDes: Text;//SRBC-358
        CustomerLedgerEntry_gRec2: Record "Cust. Ledger Entry";//SRBC-358
        CustomerLedgerEntry_gRec1: Record "Cust. Ledger Entry";//SRBC-358


    local procedure FindLastTempTableRec() LineNo: Integer
    var
        TempTable2_lRec: Record "Temp Table";
    begin
        Clear(TempTable2_lRec);
        if TempTable2_lRec.FindLast() then
            LineNo := TempTable2_lRec."Line No." + 10000
        else
            LineNo := 10000;
    end;

    local procedure FindLastTempTable2() LineNo: Integer
    var
        TempTable2_lRec: Record "Temp Buffer";
    begin
        Clear(TempTable2_lRec);
        if TempTable2_lRec.FindLast() then
            LineNo := TempTable2_lRec."Line No." + 10000
        else
            LineNo := 10000;
    end;

    local procedure SecurityDeposit(TotalAmount: Decimal) ReturnValue: Decimal
    var
        Amount: Decimal;
    begin
        Clear(TempBuffer_lRec);
        if Agreements_gRec.sr_securitydepositamount <> 0 then begin
            if TotalAmount <> 0 then begin
                if TotalAmount >= Agreements_gRec.sr_securitydepositamount then begin
                    TempBuffer_lRec.Init();
                    TempBuffer_lRec."Document No." := 'OPS-001';
                    TempBuffer_lRec."Line No." := FindLastTempTableRec;
                    Amount := TotalAmount - Agreements_gRec.sr_securitydepositamount;
                    TempBuffer_lRec."Security Deposit Refund" := Agreements_gRec.sr_securitydepositamount;
                    TotalAmount := Amount;
                    Amount := 0;
                    TempBuffer_lRec."Security Deposit Description" := 'Security Deposit Refund';
                    TempBuffer_lRec."Show/Hide" := true;
                    TempBuffer_lRec."Entry No." := 100000;
                    TempBuffer_lRec.Insert();
                    ReturnValue := TotalAmount;
                end else begin
                    TempBuffer_lRec.Init();
                    TempBuffer_lRec."Document No." := 'OPS-001';
                    TempBuffer_lRec."Line No." := FindLastTempTableRec;
                    TempBuffer_lRec."Security Deposit Refund" := TotalAmount;
                    TotalAmount := 0;
                    TempBuffer_lRec."Security Deposit Description" := 'Security Deposit Refund';
                    TempBuffer_lRec."Show/Hide" := true;
                    TempBuffer_lRec."Entry No." := 100000;
                    TempBuffer_lRec.Insert();
                    ReturnValue := TotalAmount;
                end;
            end;
        end;
    end;

    local procedure PetDeposit(TotalAmount: Decimal) ReturnValue: Decimal
    var
        Amount: Decimal;
    begin
        Clear(TempBuffer_lRec);
        if Agreements_gRec.sr_petdepositamount <> 0 then begin
            if TotalAmount <> 0 then begin
                if TotalAmount >= Agreements_gRec.sr_petdepositamount then begin
                    TempBuffer_lRec.Init();
                    TempBuffer_lRec."Document No." := 'OPS-001';
                    TempBuffer_lRec."Line No." := FindLastTempTableRec;
                    Amount := TotalAmount - Agreements_gRec.sr_petdepositamount;
                    TempBuffer_lRec."Security Deposit Refund" := Agreements_gRec.sr_petdepositamount;
                    TotalAmount := Amount;
                    Amount := 0;
                    TempBuffer_lRec."Security Deposit Description" := 'Pet Deposit Refund';
                    TempBuffer_lRec."Show/Hide" := true;
                    TempBuffer_lRec."Entry No." := 100000;
                    TempBuffer_lRec.Insert();
                    ReturnValue := TotalAmount;
                end else begin
                    TempBuffer_lRec.Init();
                    TempBuffer_lRec."Document No." := 'OPS-001';
                    TempBuffer_lRec."Line No." := FindLastTempTableRec;
                    TempBuffer_lRec."Security Deposit Refund" := TotalAmount;
                    TotalAmount := 0;
                    TempBuffer_lRec."Security Deposit Description" := 'Pet Deposit Refund';
                    TempBuffer_lRec."Show/Hide" := true;
                    TempBuffer_lRec."Entry No." := 100000;
                    TempBuffer_lRec.Insert();
                    ReturnValue := TotalAmount;
                end;
            end;
        end;
    end;

    local procedure StylingChairDeposit(TotalAmount: Decimal) ReturnValue: Decimal
    var
        Amount: Decimal;
    begin
        Clear(TempBuffer_lRec);
        if Agreements_gRec.sr_stylingchairdepositamount <> 0 then begin
            if TotalAmount <> 0 then begin
                if TotalAmount >= Agreements_gRec.sr_stylingchairdepositamount then begin
                    TempBuffer_lRec.Init();
                    TempBuffer_lRec."Document No." := 'OPS-001';
                    TempBuffer_lRec."Line No." := FindLastTempTableRec;
                    Amount := TotalAmount - Agreements_gRec.sr_stylingchairdepositamount;
                    TempBuffer_lRec."Security Deposit Refund" := Agreements_gRec.sr_stylingchairdepositamount;
                    TotalAmount := Amount;
                    Amount := 0;
                    TempBuffer_lRec."Security Deposit Description" := 'Styling Chair Deposit Refund';
                    TempBuffer_lRec."Show/Hide" := true;
                    TempBuffer_lRec."Entry No." := 100000;
                    TempBuffer_lRec.Insert();
                    ReturnValue := TotalAmount;
                end else begin
                    TempBuffer_lRec.Init();
                    TempBuffer_lRec."Document No." := 'OPS-001';
                    TempBuffer_lRec."Line No." := FindLastTempTableRec;
                    TempBuffer_lRec."Security Deposit Refund" := TotalAmount;
                    TotalAmount := 0;
                    TempBuffer_lRec."Security Deposit Description" := 'Styling Chair Deposit Refund';
                    TempBuffer_lRec."Show/Hide" := true;
                    TempBuffer_lRec."Entry No." := 100000;
                    TempBuffer_lRec.Insert();
                    ReturnValue := TotalAmount;
                end;
            end;
        end;
    end;

    local procedure PaintWallpaperDeposit(TotalAmount: Decimal) ReturnValue: Decimal
    var
        Amount: Decimal;
    begin
        Clear(TempBuffer_lRec);
        if Agreements_gRec.sr_paintwallpaperdepositamount <> 0 then begin
            if TotalAmount <> 0 then begin
                if TotalAmount >= Agreements_gRec.sr_paintwallpaperdepositamount then begin
                    TempBuffer_lRec.Init();
                    TempBuffer_lRec."Document No." := 'OPS-001';
                    TempBuffer_lRec."Line No." := FindLastTempTableRec;
                    Amount := TotalAmount - Agreements_gRec.sr_paintwallpaperdepositamount;
                    TempBuffer_lRec."Security Deposit Refund" := Agreements_gRec.sr_paintwallpaperdepositamount;
                    TotalAmount := Amount;
                    Amount := 0;
                    TempBuffer_lRec."Security Deposit Description" := 'Paint/Wallpaper Deposit Refund';
                    TempBuffer_lRec."Show/Hide" := true;
                    TempBuffer_lRec."Entry No." := 100000;
                    TempBuffer_lRec.Insert();
                    ReturnValue := TotalAmount;
                end else begin
                    TempBuffer_lRec.Init();
                    TempBuffer_lRec."Document No." := 'OPS-001';
                    TempBuffer_lRec."Line No." := FindLastTempTableRec;
                    TempBuffer_lRec."Security Deposit Refund" := TotalAmount;
                    TotalAmount := 0;
                    TempBuffer_lRec."Security Deposit Description" := 'Paint/Wallpaper Deposit Refund';
                    TempBuffer_lRec."Show/Hide" := true;
                    TempBuffer_lRec."Entry No." := 100000;
                    TempBuffer_lRec.Insert();
                    ReturnValue := TotalAmount;
                end;
            end;
        end;
    end;

    local procedure ConstructionDeposit(TotalAmount: Decimal) ReturnValue: Decimal
    var
        Amount: Decimal;
    begin
        Clear(TempBuffer_lRec);
        if Agreements_gRec.sr_constrmoddepositamount <> 0 then begin
            if TotalAmount <> 0 then begin
                if TotalAmount >= Agreements_gRec.sr_constrmoddepositamount then begin
                    TempBuffer_lRec.Init();
                    TempBuffer_lRec."Document No." := 'OPS-001';
                    TempBuffer_lRec."Line No." := FindLastTempTableRec;
                    Amount := TotalAmount - Agreements_gRec.sr_constrmoddepositamount;
                    TempBuffer_lRec."Security Deposit Refund" := Agreements_gRec.sr_constrmoddepositamount;
                    TotalAmount := Amount;
                    Amount := 0;
                    TempBuffer_lRec."Security Deposit Description" := 'Construction/Modification Dep. Refund';
                    TempBuffer_lRec."Show/Hide" := true;
                    TempBuffer_lRec."Entry No." := 100000;
                    TempBuffer_lRec.Insert();
                    ReturnValue := TotalAmount;
                end else begin
                    TempBuffer_lRec.Init();
                    TempBuffer_lRec."Document No." := 'OPS-001';
                    TempBuffer_lRec."Line No." := FindLastTempTableRec;
                    TempBuffer_lRec."Security Deposit Refund" := TotalAmount;
                    TotalAmount := 0;
                    TempBuffer_lRec."Security Deposit Description" := 'Construction/Modification Dep. Refund';
                    TempBuffer_lRec."Show/Hide" := true;
                    TempBuffer_lRec."Entry No." := 100000;
                    TempBuffer_lRec.Insert();
                    ReturnValue := TotalAmount;
                end;
            end;
        end;
    end;

    local procedure InsertTempTable()
    begin
        Clear(TempBuffer_lRec);
        if Agreements_gRec.sr_securitydepositamount <> 0 then begin
            TempBuffer_lRec.Init();
            TempBuffer_lRec."Document No." := 'OPS-001';
            TempBuffer_lRec."Line No." := FindLastTempTableRec;
            TempBuffer_lRec."Security Deposit Refund" := Agreements_gRec.sr_securitydepositamount;
            TempBuffer_lRec."Security Deposit Description" := 'Security Deposit Refund';
            TempBuffer_lRec."Show/Hide" := true;
            TempBuffer_lRec."Entry No." := 100000;
            TempBuffer_lRec.Insert();
        end;

        Clear(TempBuffer_lRec);
        if Agreements_gRec.sr_petdepositamount <> 0 then begin
            TempBuffer_lRec.Init();
            TempBuffer_lRec."Document No." := 'OPS-001';
            TempBuffer_lRec."Line No." := FindLastTempTableRec;
            TempBuffer_lRec."Security Deposit Refund" := Agreements_gRec.sr_petdepositamount;
            TempBuffer_lRec."Security Deposit Description" := 'Pet Deposit Refund';
            TempBuffer_lRec."Show/Hide" := true;
            TempBuffer_lRec."Entry No." := 100000;
            TempBuffer_lRec.Insert();
        end;

        Clear(TempBuffer_lRec);
        if Agreements_gRec.sr_stylingchairdepositamount <> 0 then begin
            TempBuffer_lRec.Init();
            TempBuffer_lRec."Document No." := 'OPS-001';
            TempBuffer_lRec."Line No." := FindLastTempTableRec;
            TempBuffer_lRec."Security Deposit Refund" := Agreements_gRec.sr_stylingchairdepositamount;
            TempBuffer_lRec."Security Deposit Description" := 'Styling Chair Deposit Refund';
            TempBuffer_lRec."Show/Hide" := true;
            TempBuffer_lRec."Entry No." := 100000;
            TempBuffer_lRec.Insert();
        end;

        Clear(TempBuffer_lRec);
        if Agreements_gRec.sr_paintwallpaperdepositamount <> 0 then begin
            TempBuffer_lRec.Init();
            TempBuffer_lRec."Document No." := 'OPS-001';
            TempBuffer_lRec."Line No." := FindLastTempTableRec;
            TempBuffer_lRec."Security Deposit Refund" := Agreements_gRec.sr_paintwallpaperdepositamount;
            TempBuffer_lRec."Security Deposit Description" := 'Paint/Wallpaper Deposit Refund';
            TempBuffer_lRec."Show/Hide" := true;
            TempBuffer_lRec."Entry No." := 100000;
            TempBuffer_lRec.Insert();
        end;

        Clear(TempBuffer_lRec);
        if Agreements_gRec.sr_constrmoddepositamount <> 0 then begin
            TempBuffer_lRec.Init();
            TempBuffer_lRec."Document No." := 'OPS-001';
            TempBuffer_lRec."Line No." := FindLastTempTableRec;
            TempBuffer_lRec."Security Deposit Refund" := Agreements_gRec.sr_constrmoddepositamount;
            TempBuffer_lRec."Security Deposit Description" := 'Construction/Modification Dep. Refund';
            TempBuffer_lRec."Show/Hide" := true;
            TempBuffer_lRec."Entry No." := 100000;
            TempBuffer_lRec.Insert();
        end;
    end;

    procedure GetCRMUserID(userid_iCod: Text[100])
    begin
        CRMUserID_gVar := userid_iCod;
    end;
}