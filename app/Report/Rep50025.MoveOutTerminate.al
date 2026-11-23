report 50025 "Move Out Terminate - Report"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    DefaultLayout = RDLC;
    RDLCLayout = './Layout/MoveOutTerminate.rdl';
    dataset
    {
        dataitem(Integer; Integer)
        {
            DataItemTableView = sorting(Number) where(Number = filter(1));
            dataitem("Temp Table"; "Temp Table")
            {
                DataItemTableView = sorting("Document No.", "Line No.") where("Document No." = filter('<>SDH001'));
                DataItemLinkReference = Integer;
                column(Agreement_ID; Agreement_ID) { }
                column(Amount; Amount) { }
                column(Name; Name) { }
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
                column(PaintDepositAmt; PaintDepositAmt) { }
                column(ConstractionDepositAmt; ConstractionDepositAmt) { }
                column(PetDepositAmt; PetDepositAmt) { }
                //
                column(TotalDeductionSecurityDeposit_gVar; TotalDeductionSecurityDeposit_gVar) { }
                column(TotalSecurityDepositRefund_gVar; TotalSecurityDepositRefund_gVar) { }
                column(RemainingBalanceDue_gVar; RemainingBalanceDue_gVar) { }
                column(CRMUserID_gVar; CRMUserID_gVar) { }
                trigger OnPreDataItem()
                var
                    TempTable: Record "Temp Table";
                begin
                    TotalDeductionSecurityDeposit_gVar := 0;
                    TotalSecurityDepositRefund_gVar := 0;
                    Clear(TempTable);
                    TempTable.SetFilter("Document No.", '<>%1', 'SDH001');
                    if TempTable.FindSet() then
                        repeat
                            TotalDeductionSecurityDeposit_gVar += TempTable."Deduction Security Deposit Amt";
                            TotalSecurityDepositRefund_gVar += TempTable."Security Deposit Refund";
                            RemainingBalanceDue_gVar += TempTable."Remaining Amount";
                        until TempTable.Next() = 0;
                end;
            }
            trigger OnAfterGetRecord()
            var
                TempTable_lRec: Record "Temp Table";
                DepositAmount: Decimal;
                TotalAmount: Decimal;
                DepositInsertInTemp: Boolean;
                Customer_lRec: Record Customer;
                TotalRemainingAmount_lVar: Decimal;
                IsHandled_lVar: Boolean;
                TempTable2_lRec1: Record "Temp Table";
                TotalAmt_lVar: Decimal;
                CustomerBalance: Decimal;
            begin
                DepositInsertInTemp := false;
                DepositAmount := 0;
                TotalAmount := 0;
                Clear(TempTable_lRec);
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
                //Security Deposit Amt
                if Agreement_gRec.Get(Agreement_ID) then begin
                    // CustomerBalance := Agreement_gRec."Customer Balance";
                    if Agreement_gRec.MoveoutTerminate then begin
                        CustomerLedgerEntry_gRec1.Reset();
                        CustomerLedgerEntry_gRec1.SetRange("Agreement ID", Agreement_ID);
                        CustomerLedgerEntry_gRec1.SetRange(MoveOutTerminate, true);
                        if CustomerLedgerEntry_gRec1.FindFirst() then;
                        CustomerLedgerEntry_gRec2.Reset();
                        CustomerLedgerEntry_gRec2.SetAutoCalcFields(Amount);
                        CustomerLedgerEntry_gRec2.SetRange("Agreement ID", Agreement_ID);
                        CustomerLedgerEntry_gRec2.SetRange("Customer No.", CustomerLedgerEntry_gRec1."Customer No.");
                        CustomerLedgerEntry_gRec2.SetFilter("Document Type", '%1', CustomerLedgerEntry_gRec2."Document Type"::Invoice);
                        CustomerLedgerEntry_gRec2.SetFilter(Reversed, '%1', false);
                        CustomerLedgerEntry_gRec2.SetFilter("Charge/Payment Type", '%1|%2|%3|%4|%5', 'PET DEPOSIT', 'LICENSE FEE SECURITY DEPOSIT', 'PAINT DEPOSIT', 'CHAIR DEPOSIT', 'STUDIO MODIFICATION DEPOSIT');
                        if CustomerLedgerEntry_gRec2.FindSet() then begin
                            repeat
                                if not DepositInsertInTemp then begin
                                    DepositInsertInTemp := true;
                                    TempTable_gRec.Init();
                                    TempTable_gRec."Document No." := 'SDH001';
                                    TempTable_gRec."Line No." := FindLastTempTableRec;
                                end;
                                if CustomerLedgerEntry_gRec2."Charge/Payment Type" = 'PET DEPOSIT' then begin
                                    TempTable_gRec.Amount := CustomerLedgerEntry_gRec2.Amount;
                                end;
                                if CustomerLedgerEntry_gRec2."Charge/Payment Type" = 'LICENSE FEE SECURITY DEPOSIT' then begin
                                    TempTable_gRec."Remaining Amount" := CustomerLedgerEntry_gRec2.Amount;
                                end;
                                if CustomerLedgerEntry_gRec2."Charge/Payment Type" = 'PAINT DEPOSIT' then begin
                                    TempTable_gRec."Deduction Security Deposit Amt" := CustomerLedgerEntry_gRec2.Amount;
                                end;
                                if CustomerLedgerEntry_gRec2."Charge/Payment Type" = 'CHAIR DEPOSIT' then begin
                                    TempTable_gRec."Security Deposit Held" := CustomerLedgerEntry_gRec2.Amount;
                                end;
                                if CustomerLedgerEntry_gRec2."Charge/Payment Type" = 'STUDIO MODIFICATION DEPOSIT' then begin
                                    TempTable_gRec."Security Deposit Refund" := CustomerLedgerEntry_gRec2.Amount;
                                end;
                                DepositAmount += CustomerLedgerEntry_gRec2.Amount;

                                TempTable_Temp.Init();
                                TempTable_Temp."Document No." := 'TEMP001';
                                TempTable_Temp."Line No." += 1;
                                TempTable_Temp.Amount := CustomerLedgerEntry_gRec2.Amount;
                                TempTable_Temp.Name := CustomerLedgerEntry_gRec2."Charge/Payment Type";
                                TempTable_Temp.Insert();
                            until CustomerLedgerEntry_gRec2.Next() = 0;
                            TempTable_gRec.Insert();
                        end;
                        //
                        TempTable_gRec3.Reset();
                        TempTable_gRec3.SetRange("Document No.", 'SDH001');
                        if TempTable_gRec3.FindFirst() then begin
                            SecurityDepositAmt := TempTable_gRec3."Remaining Amount";
                            PetDepositAmt := TempTable_gRec3.Amount;
                            PaintDepositAmt := TempTable_gRec3."Deduction Security Deposit Amt";
                            ChairDepositAmt := TempTable_gRec3."Security Deposit Held";
                            ConstractionDepositAmt := TempTable_gRec3."Security Deposit Refund";
                        end;
                        //Remaining Balance Due
                        Clear(CustomerLedgerEntry_gRec2);
                        CustomerLedgerEntry_gRec2.Reset();
                        CustomerLedgerEntry_gRec2.SetAutoCalcFields("Remaining Amount");
                        CustomerLedgerEntry_gRec2.SetCurrentKey("Entry No.", "Posting Date");
                        CustomerLedgerEntry_gRec2.Ascending(false);
                        CustomerLedgerEntry_gRec2.SetFilter("Remaining Amount", '>%1', 0);
                        CustomerLedgerEntry_gRec2.SetRange("Customer No.", CustomerLedgerEntry_gRec1."Customer No.");
                        if CustomerLedgerEntry_gRec2.FindSet() then
                            repeat
                                LineNo_gVar += 10000;
                                TempTable_gRec.Init();
                                TempTable_gRec."Document No." := 'SDH002';
                                TempTable_gRec."Line No." := FindLastTempTableRec;
                                TempTable_gRec."Posting Date" := CustomerLedgerEntry_gRec2."Posting Date";
                                TempTable_gRec."Entry No." := CustomerLedgerEntry_gRec2."Entry No.";
                                TempTable_gRec."Location Code" := CustomerLedgerEntry_gRec2."Charge/Payment Type";
                                TempTable_gRec.Amount := CustomerLedgerEntry_gRec2."Remaining Amount";
                                TempTable_gRec."Account Name" := CustomerLedgerEntry_gRec2.Description;
                                TempTable_gRec.Insert();
                            until CustomerLedgerEntry_gRec2.Next() = 0;
                        //Deductions From Security Deposit
                        // Clear(CustomerLedgerEntry_gRec3);
                        // CustomerLedgerEntry_gRec3.Reset();
                        // CustomerLedgerEntry_gRec3.SetRange("Agreement ID", Agreement_ID);
                        // CustomerLedgerEntry_gRec3.SetRange("Customer No.", CustomerLedgerEntry_gRec1."Customer No.");
                        // CustomerLedgerEntry_gRec3.SetFilter("Document Type", '%1', CustomerLedgerEntry_gRec3."Document Type"::"Credit Memo");
                        // if CustomerLedgerEntry_gRec3.FindSet() then
                        //     repeat
                        //         Clear(DetailedCustLedEntry);
                        //         DetailedCustLedEntry.Reset();
                        //         DetailedCustLedEntry.SetRange("Cust. Ledger Entry No.", CustomerLedgerEntry_gRec3."Entry No.");
                        //         DetailedCustLedEntry.SetRange(Unapplied, false);
                        //         DetailedCustLedEntry.SetRange("Entry Type", DetailedCustLedEntry."Entry Type"::Application);
                        //         if DetailedCustLedEntry.FindFirst() then begin
                        //             if DetailedCustLedEntry."Cust. Ledger Entry No." = DetailedCustLedEntry."Applied Cust. Ledger Entry No." then begin
                        //                 DetailedCustLedEntry1.Reset();
                        //                 DetailedCustLedEntry1.SetCurrentKey("Applied Cust. Ledger Entry No.", "Entry Type");
                        //                 DetailedCustLedEntry1.SetRange("Applied Cust. Ledger Entry No.", DetailedCustLedEntry."Applied Cust. Ledger Entry No.");
                        //                 DetailedCustLedEntry1.SetFilter("Cust. Ledger Entry No.", '<>%1', DetailedCustLedEntry."Applied Cust. Ledger Entry No.");
                        //                 DetailedCustLedEntry1.SetRange("Entry Type", DetailedCustLedEntry1."Entry Type"::Application);
                        //                 DetailedCustLedEntry1.SetRange(Unapplied, false);
                        //                 if DetailedCustLedEntry1.FindSet() then
                        //                     repeat
                        //                         CustomerLedgerEntry_gRec4.Reset();
                        //                         if CustomerLedgerEntry_gRec4.Get(DetailedCustLedEntry1."Cust. Ledger Entry No.") then begin
                        //                             TempTable_gRec.Init();
                        //                             TempTable_gRec."Document No." := 'SDH003';
                        //                             TempTable_gRec."Line No." := FindLastTempTableRec();
                        //                             TempTable_gRec.Name := CustomerLedgerEntry_gRec4."Charge/Payment Type";
                        //                             TempTable_gRec.Amount := DetailedCustLedEntry1.Amount;
                        //                             TempTable_gRec."Security Deposit Description" := CustomerLedgerEntry_gRec4.Description;
                        //                             TempTable_gRec."Entry No." := CustomerLedgerEntry_gRec4."Entry No.";
                        //                             TempTable_gRec.Insert();
                        //                             TotalAmount += DetailedCustLedEntry1.Amount;
                        //                         end;
                        //                     until DetailedCustLedEntry1.Next() = 0;
                        //             end;
                        //         end;
                        //     until CustomerLedgerEntry_gRec3.Next() = 0;
                        //


                        ContactStudioDetails();
                        if Customer_lRec.Get(CustomerLedgerEntry_gRec1."Customer No.") then
                            Customer_lRec.CalcFields(Balance);

                        // TotalAmount_gVar := TempTable_gRec3.Amount + TempTable_gRec3."Remaining Amount" + TempTable_gRec3."Security Deposit Refund" + TempTable_gRec3."Deduction Security Deposit Amt" + TempTable_gRec3."Security Deposit Held";
                        // if Customer_lRec.Balance <= 0 then begin
                        //     TotalAmount_gVar := 0;
                        //     TotalAmount := 0;
                        // end;
                        // if (Customer_lRec.Balance > 0) and ((Customer_lRec.Balance <= TotalAmount_gVar)) then begin
                        //     TotalAmount := TotalAmount_gVar - Customer_lRec.Balance;
                        //     TotalAmount_gVar := Customer_lRec.Balance;
                        // end;
                        // if (TotalAmount = 0) and (TotalAmount_gVar = 0) then
                        //     InsertTempTable;
                        // CustomerBalance := Customer_lRec.Balance;
                        TotalAmount_gVar := TempTable_gRec3.Amount + TempTable_gRec3."Remaining Amount" + TempTable_gRec3."Security Deposit Refund" + TempTable_gRec3."Deduction Security Deposit Amt" + TempTable_gRec3."Security Deposit Held";
                        if CustomerBalance <= 0 then begin
                            TotalAmount_gVar := 0;
                            TotalAmount := 0;
                        end;
                        if (CustomerBalance > 0) and ((CustomerBalance <= TotalAmount_gVar)) then begin
                            TotalAmount := TotalAmount_gVar - CustomerBalance;
                            TotalAmount_gVar := CustomerBalance
                        end;
                        if (TotalAmount = 0) and (TotalAmount_gVar = 0) then
                            InsertTempTable;
                        Commit();

                        if TotalAmount_gVar <> 0 then begin
                            TotalRemainingAmount_lVar := 0;
                            Clear(TempBuffer_lRec);//TempTable
                            TempBuffer_lRec.Reset();
                            TempBuffer_lRec.SetFilter("Document No.", '%1', 'SDH002');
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
                            TempBuffer_lRec.SetFilter("Document No.", '%1', 'SDH002');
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
                            // TempTable_Temp.
                            // TempTable2_lRec1.Reset();
                            TempTable_Temp.SetCurrentKey(Amount);
                            TempTable_Temp.Ascending(false);
                            if TempTable_Temp.FindSet() then
                                repeat
                                    Clear(TotalAmt_lVar);
                                    if TempTable_Temp.Amount = TempTable_gRec3."Remaining Amount" then begin
                                        TotalAmt_lVar := SecurityDeposit(TotalAmount);
                                        TotalAmount := TotalAmt_lVar;
                                        if TotalAmount = 0 then
                                            exit;
                                    end;
                                    if TempTable_Temp.Amount = TempTable_gRec3.Amount then begin
                                        TotalAmt_lVar := PetDeposit(TotalAmount);
                                        TotalAmount := TotalAmt_lVar;
                                        if TotalAmount = 0 then
                                            exit;
                                    end;
                                    if TempTable_Temp.Amount = TempTable_gRec3."Security Deposit Held" then begin
                                        TotalAmt_lVar := StylingChairDeposit(TotalAmount);
                                        TotalAmount := TotalAmt_lVar;
                                        if TotalAmount = 0 then
                                            exit;
                                    end;
                                    if TempTable_Temp.Amount = TempTable_gRec3."Deduction Security Deposit Amt" then begin
                                        TotalAmt_lVar := PaintWallpaperDeposit(TotalAmount);
                                        TotalAmount := TotalAmt_lVar;
                                        if TotalAmount = 0 then
                                            exit;
                                    end;
                                    if TempTable_Temp.Amount = TempTable_gRec3."Security Deposit Refund" then begin
                                        TotalAmt_lVar := ConstructionDeposit(TotalAmount);
                                        TotalAmount := TotalAmt_lVar;
                                        if TotalAmount = 0 then
                                            exit;
                                    end;
                                until TempTable_Temp.Next() = 0;
                        end;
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
        ConstractionDepositAmt: Decimal;
        myInt: Integer;
        Agreement_ID: Guid;
        User_ID: Text;
        CustomerLedgerEntry_gRec: Record "Cust. Ledger Entry";
        CustomerLedgerEntry_gRec1: Record "Cust. Ledger Entry";
        CustomerLedgerEntry_gRec2: Record "Cust. Ledger Entry";
        CustomerLedgerEntry_gRec3: Record "Cust. Ledger Entry";
        CustomerLedgerEntry_gRec4: Record "Cust. Ledger Entry";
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

    local procedure GetSecurityDepositDescription(ChargeTypeName: Text): Text
    var
    begin
        case ChargeTypeName of
            'PET DEPOSIT':
                exit('Pet Deposit');
            'PAINT DEPOSIT':
                exit('Paint/Wallpaper Deposit');
            'CHAIR DEPOSIT':
                exit('Styling Chair Deposit');
            'LICENSE FEE SECURITY DEPOSIT':
                exit('Security Deposit');
            'STUDIO MODIFICATION DEPOSIT':
                exit('Construction/Modification Dep.');
        end;
    end;

    local procedure InsertTempTable()
    begin
        Clear(TempBuffer_lRec);
        if TempTable_gRec3."Remaining Amount" <> 0 then begin
            TempBuffer_lRec.Init();
            TempBuffer_lRec."Document No." := 'OPS-001';
            TempBuffer_lRec."Line No." := FindLastTempTableRec;
            TempBuffer_lRec."Security Deposit Refund" := TempTable_gRec3."Remaining Amount";
            TempBuffer_lRec."Security Deposit Description" := 'Security Deposit Refund';
            TempBuffer_lRec."Show/Hide" := true;
            TempBuffer_lRec."Entry No." := 100000;
            TempBuffer_lRec.Insert();
        end;

        Clear(TempBuffer_lRec);
        if TempTable_gRec3.Amount <> 0 then begin
            TempBuffer_lRec.Init();
            TempBuffer_lRec."Document No." := 'OPS-001';
            TempBuffer_lRec."Line No." := FindLastTempTableRec;
            TempBuffer_lRec."Security Deposit Refund" := TempTable_gRec3.Amount;
            TempBuffer_lRec."Security Deposit Description" := 'Pet Deposit Refund';
            TempBuffer_lRec."Show/Hide" := true;
            TempBuffer_lRec."Entry No." := 100000;
            TempBuffer_lRec.Insert();
        end;

        Clear(TempBuffer_lRec);
        if TempTable_gRec3."Security Deposit Held" <> 0 then begin
            TempBuffer_lRec.Init();
            TempBuffer_lRec."Document No." := 'OPS-001';
            TempBuffer_lRec."Line No." := FindLastTempTableRec;
            TempBuffer_lRec."Security Deposit Refund" := TempTable_gRec3."Security Deposit Held";
            TempBuffer_lRec."Security Deposit Description" := 'Styling Chair Deposit Refund';
            TempBuffer_lRec."Show/Hide" := true;
            TempBuffer_lRec."Entry No." := 100000;
            TempBuffer_lRec.Insert();
        end;

        Clear(TempBuffer_lRec);
        if TempTable_gRec3."Deduction Security Deposit Amt" <> 0 then begin
            TempBuffer_lRec.Init();
            TempBuffer_lRec."Document No." := 'OPS-001';
            TempBuffer_lRec."Line No." := FindLastTempTableRec;
            TempBuffer_lRec."Security Deposit Refund" := TempTable_gRec3."Deduction Security Deposit Amt";
            TempBuffer_lRec."Security Deposit Description" := 'Paint/Wallpaper Deposit Refund';
            TempBuffer_lRec."Show/Hide" := true;
            TempBuffer_lRec."Entry No." := 100000;
            TempBuffer_lRec.Insert();
        end;

        Clear(TempBuffer_lRec);
        if TempTable_gRec3."Security Deposit Refund" <> 0 then begin
            TempBuffer_lRec.Init();
            TempBuffer_lRec."Document No." := 'OPS-001';
            TempBuffer_lRec."Line No." := FindLastTempTableRec;
            TempBuffer_lRec."Security Deposit Refund" := TempTable_gRec3."Security Deposit Refund";
            TempBuffer_lRec."Security Deposit Description" := 'Construction/Modification Dep. Refund';
            TempBuffer_lRec."Show/Hide" := true;
            TempBuffer_lRec."Entry No." := 100000;
            TempBuffer_lRec.Insert();
        end;
    end;

    procedure ContactStudioDetails()
    var
        Contacts_gRec: array[10] of Record Contact;
        Studio_lRec: Record Studio;
    begin
        // SalonBuilding_lRec.Reset();
        // SalonBuilding_lRec.SetRange(sr_CRMSalonPK, Agreements_gRec.sr_salonlocationid);
        // if SalonBuilding_lRec.FindFirst() then;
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

    local procedure SecurityDeposit(TotalAmount: Decimal) ReturnValue: Decimal
    var
        Amount: Decimal;
    begin
        Clear(TempBuffer_lRec);
        if TempTable_gRec3."Remaining Amount" <> 0 then begin
            if TotalAmount <> 0 then begin
                if TotalAmount >= TempTable_gRec3."Remaining Amount" then begin
                    TempBuffer_lRec.Init();
                    TempBuffer_lRec."Document No." := 'OPS-001';
                    TempBuffer_lRec."Line No." := FindLastTempTableRec;
                    Amount := TotalAmount - TempTable_gRec3."Remaining Amount";
                    TempBuffer_lRec."Security Deposit Refund" := TempTable_gRec3."Remaining Amount";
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
        if TempTable_gRec3.Amount <> 0 then begin
            if TotalAmount <> 0 then begin
                if TotalAmount >= TempTable_gRec3.Amount then begin
                    TempBuffer_lRec.Init();
                    TempBuffer_lRec."Document No." := 'OPS-001';
                    TempBuffer_lRec."Line No." := FindLastTempTableRec;
                    Amount := TotalAmount - TempTable_gRec3.Amount;
                    TempBuffer_lRec."Security Deposit Refund" := TempTable_gRec3.Amount;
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
        if TempTable_gRec3."Security Deposit Held" <> 0 then begin
            if TotalAmount <> 0 then begin
                if TotalAmount >= TempTable_gRec3."Security Deposit Held" then begin
                    TempBuffer_lRec.Init();
                    TempBuffer_lRec."Document No." := 'OPS-001';
                    TempBuffer_lRec."Line No." := FindLastTempTableRec;
                    Amount := TotalAmount - TempTable_gRec3."Security Deposit Held";
                    TempBuffer_lRec."Security Deposit Refund" := TempTable_gRec3."Security Deposit Held";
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
        if TempTable_gRec3."Deduction Security Deposit Amt" <> 0 then begin
            if TotalAmount <> 0 then begin
                if TotalAmount >= TempTable_gRec3."Deduction Security Deposit Amt" then begin
                    TempBuffer_lRec.Init();
                    TempBuffer_lRec."Document No." := 'OPS-001';
                    TempBuffer_lRec."Line No." := FindLastTempTableRec;
                    Amount := TotalAmount - TempTable_gRec3."Deduction Security Deposit Amt";
                    TempBuffer_lRec."Security Deposit Refund" := TempTable_gRec3."Deduction Security Deposit Amt";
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
        if TempTable_gRec3."Security Deposit Refund" <> 0 then begin
            if TotalAmount <> 0 then begin
                if TotalAmount >= TempTable_gRec3."Security Deposit Refund" then begin
                    TempBuffer_lRec.Init();
                    TempBuffer_lRec."Document No." := 'OPS-001';
                    TempBuffer_lRec."Line No." := FindLastTempTableRec;
                    Amount := TotalAmount - TempTable_gRec3."Security Deposit Refund";
                    TempBuffer_lRec."Security Deposit Refund" := TempTable_gRec3."Security Deposit Refund";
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

    procedure GetCRMUserID(userid_iCod: Text[100])
    begin
        CRMUserID_gVar := userid_iCod;
    end;

    procedure GetAgreementID(AgreementID_iGUID: Guid)
    begin
        Agreement_ID := AgreementID_iGUID;
    end;
}