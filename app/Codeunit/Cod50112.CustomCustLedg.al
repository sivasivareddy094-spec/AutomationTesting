//SRBC-263 - 20250102 - NU - Kindly add a condition not to consider the records which is deleted or edited from CRM 
//for calculating the Running Balance.
//SRBC-276-263 - 20250110 - NU - Running Balance Field Calculation Logic Change in Account Ledger
//                             - Changed Logic To Exclude Edit/Delete Records for running balance.
//                             - Added function for customer wise RunningBalanceCustomerWise so it should not run for all records
//SRBC-355 - SY - 30052025 - Created procedure - RunningBalancePostingDateWise for update Running Balance in CLE
//SRBC-378 - SY - 07082025 - Added Try Function in procedure - RunningBalanceCustomerWise & did changes on event - OnReverseGLEntryOnAfterReverseCustLedgEntry
//SRBC-394 - SY - 21082025 - Did changes on event - OnAfterReverseEntries for skip Running Balance Calculation
//SRBC-454 - SY - 25112025 - Did changes on procedure - RunningBalanceFun, UpdateLedgerBooleans added Customer No. filter based on condition
//SRBC-457 JSG  Added a validation in procedure RunningBalancePostingDateWise and RunningBalanceCustomerWise to check the value of "Auto Calculate Running Balance" in Salon Republic Setup
codeunit 50112 CustomCustLedgerEntry

{
    Permissions = tabledata "Detailed Cust. Ledg. Entry" = rm;

    var
        SLSingleInstanceCU: Codeunit "SL Single Instance Codeunit";
        SKipRunningBalanceCalculation: Boolean;
    //To Transfer data from the customer ledger to custom table
    procedure TransferDataFun()
    var
        CustledEntry: Record "Cust. Ledger Entry";
        NewEntries: Record "Custom CustLed Entry";
        CounterInt: Integer;
        TotalCount: Integer;
        ProgressWindow: Dialog;
    begin
        CustledEntry.Reset();
        if CustledEntry.FindSet then begin
            if not NewEntries.Get(CustledEntry."Entry No.") then begin
                CounterInt := 0;
                TotalCount := CustledEntry.Count;
                ProgressWindow.Open('Processing...\Total: #1##################\Current: #2##################');
                ProgressWindow.Update(1, CustledEntry.Count);
                repeat
                    CounterInt += 1;
                    ProgressWindow.Update(2, CounterInt);
                    NewEntries.Init();
                    NewEntries.TransferFields(CustledEntry);
                    NewEntries.Insert();
                until CustledEntry.Next = 0;
                ProgressWindow.Close();
            end
            else
                Error('Data already exist with the same entry no');
        end;
    end;

    //To calculate the running balance and invoice balance for all the entries in the custom table
    procedure RunningBalanceFun(CustomerNo: Code[20]; IsHandled: Boolean)//SRBC-454
    var
        NewCustomers: Record "Custom CustLed Entry";
        NewCustomers1: Record "Custom CustLed Entry";
        TempAmountRunning: Decimal;
        TempAmountInvoice: Decimal;
        MODCustomCLE: Record "Custom CustLed Entry";
        OriginalCLE: Record "Cust. Ledger Entry";
        DCLE: Record "Detailed Cust. Ledg. Entry";
        ExistingRunningBalance: Decimal;
        NextRunningBalance: Decimal;
    begin
        NewCustomers.Reset();
        NewCustomers.SetCurrentKey("Posting Date");
        //SRBC-454 Start
        if IsHandled then
            NewCustomers.SetRange("Customer No.", CustomerNo);
        //SRBC-454 End
        if NewCustomers.FindSet() then begin
            repeat
                NewCustomers1.SetAutoCalcFields("Remaining Amount");
                NewCustomers1.SetAutoCalcFields(Amount);
                NewCustomers1.SetCurrentKey("Posting Date");
                NewCustomers1.SetLoadFields("Entry No.", "Customer No.", Amount, "Remaining Amount", "Invoice Balance", "Posting Date", "Document Type");
                NewCustomers1.SetFilter("Posting Date", '<=%1', NewCustomers."Posting Date");
                NewCustomers1.SetRange("Customer No.", NewCustomers."Customer No.");
                //SRBC-276
                NewCustomers1.SetRange("Edit Charge", false);
                NewCustomers1.SetRange("Edit Discount", false);
                NewCustomers1.SetRange("Edit Payment", false);
                NewCustomers1.SetRange("Delete Charge", false);
                NewCustomers1.SetRange("Delete Discount", false);
                NewCustomers1.SetRange("Delete Payment", false);
                //SRBC-276 END
                TempAmountRunning := 0;
                TempAmountInvoice := 0;
                if NewCustomers1.FindSet() then
                    repeat
                        ExistingRunningBalance := 0;
                        NextRunningBalance := 0;
                        SKipRunningBalanceCalculation := false;  //SRBC-263
                        SKipRunningBalanceCalculation := CheckCustomCustLedgerRunningBalance(NewCustomers1); //SRBC-263
                        if not SKipRunningBalanceCalculation then //SRBC-263
                            TempAmountRunning += NewCustomers1.Amount;
                        if (NewCustomers1."Document Type" = NewCustomers1."Document Type"::Invoice) or (NewCustomers1."Document Type" = NewCustomers1."Document Type"::"Credit Memo") then
                            TempAmountInvoice += NewCustomers1."Remaining Amount";
                        if NewCustomers1."Entry No." = NewCustomers."Entry No." then
                            break;
                    until NewCustomers1.Next = 0;
                SKipRunningBalanceCalculation := false;  //SRBC-263
                SKipRunningBalanceCalculation := CheckCustomCustLedgerRunningBalance(NewCustomers1); //SRBC-263
                ExistingRunningBalance := NewCustomers."Running Balance";
                if not SKipRunningBalanceCalculation then //SRBC-263
                    NewCustomers."Running Balance" := TempAmountRunning
                else
                    NewCustomers."Running Balance" := 0; //SRBC-263
                NewCustomers."Invoice Balance" := TempAmountInvoice;
                NewCustomers.Modify(true);
                NextRunningBalance := NewCustomers."Running Balance";

                if ExistingRunningBalance <> NextRunningBalance then begin
                    DCLE.Reset();
                    DCLE.SetRange("Cust. Ledger Entry No.", NewCustomers."Entry No.");
                    if DCLE.FindFirst() then begin
                        DCLE.Validate(SystemModifiedAt, CurrentDateTime);
                        DCLE.Modify(true);
                    end;
                end;

            until NewCustomers.Next() = 0;
            //SRBC-263 -Start
            //Make Running balance Zero for booleans are true
            MODCustomCLE.Reset();
            //SRBC-454 Start
            if IsHandled then
                MODCustomCLE.SetRange("Customer No.", CustomerNo);
            //SRBC-454 End
            if MODCustomCLE.FindSet() then begin
                repeat
                    case MODCustomCLE."Edit Charge" of
                        TRUE:
                            begin
                                MODCustomCLE."Running Balance" := 0;
                                MODCustomCLE.Modify();
                            end;
                    end;
                    case MODCustomCLE."Edit Discount" of
                        true:
                            begin
                                MODCustomCLE."Running Balance" := 0;
                                MODCustomCLE.Modify();
                            end;
                    end;
                    case MODCustomCLE."Edit Payment" of
                        true:
                            begin
                                MODCustomCLE."Running Balance" := 0;
                                MODCustomCLE.Modify();
                            end;
                    end;
                    case MODCustomCLE."Delete Charge" of
                        true:
                            begin
                                MODCustomCLE."Running Balance" := 0;
                                MODCustomCLE.Modify();
                            end;
                    end;

                    case MODCustomCLE."Delete Discount" of
                        true:
                            begin
                                MODCustomCLE."Running Balance" := 0;
                                MODCustomCLE.Modify();
                            end;
                    end;

                    case MODCustomCLE."Delete Payment" of
                        true:
                            begin
                                MODCustomCLE."Running Balance" := 0;
                                MODCustomCLE.Modify();
                            end;
                    end;
                until MODCustomCLE.Next() = 0;
            end;
            //SRBC-263 - End
        end;
    end;

    //To calculate balances for the new entries
    //V28.0 Start
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnAfterCustLedgEntryInsert, '', false, false)]
    local procedure "Gen. Jnl.-Post Line_OnAfterCustLedgEntryInsert"(var Sender: Codeunit "Gen. Jnl.-Post Line"; var CustLedgerEntry: Record "Cust. Ledger Entry"; GenJournalLine: Record "Gen. Journal Line"; var DtldLedgEntryInserted: Boolean; PreviewMode: Boolean)
    begin
        NewInsertionCalculation(CustLedgerEntry);
    end;
    //Commented this event for replace this event within OnAfterCustLedgEntryInsert event
    // [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Line", OnAfterCustLedgEntryInsertInclPreviewMode, '', false, false)]
    // local procedure OnAfterCustLedgEntryInsertInclPreviewMode(var Sender: Codeunit "Gen. Jnl.-Post Line"; var CustLedgerEntry: Record "Cust. Ledger Entry"; GenJournalLine: Record "Gen. Journal Line"; DtldLedgEntryInserted: Boolean);
    // begin
    //     NewInsertionCalculation(CustLedgerEntry)
    // end;
    //V28.0 End 

    //To calculate balances for reversed entries
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Reverse", OnReverseCustLedgEntryOnAfterInsertCustLedgEntry, '', false, false)]
    local procedure "Gen. Jnl.-Post Reverse_OnReverseCustLedgEntryOnAfterInsertCustLedgEntry"(var NewCustLedgerEntry: Record "Cust. Ledger Entry"; CustLedgerEntry: Record "Cust. Ledger Entry"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line")
    begin
        SLSingleInstanceCU.InsertTempCLE(NewCustLedgerEntry."Entry No.");
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Post Reverse", OnReverseGLEntryOnAfterReverseCustLedgEntry, '', false, false)]
    local procedure "Gen. Jnl.-Post Reverse_OnReverseGLEntryOnAfterReverseCustLedgEntry"(var TempCustLedgerEntry: Record "Cust. Ledger Entry" temporary; var GLEntry: Record "G/L Entry"; GLEntry2: Record "G/L Entry")
    var
        CLERec: Record "Cust. Ledger Entry";
        NewReverseCLE: Record "Cust. Ledger Entry";
        OriginalCLE: Record "Cust. Ledger Entry";
        SICU: Codeunit "Single Instance Mgt.";//SRBC-378
    begin
        IF NOT CLERec.Get(SLSingleInstanceCU.ReturnCLE()) then
            exit;
        NewInsertionCalculation(CLERec);
        SICU.ReversalCLENo(CLERec."Entry No.");//SRBC-378
        // RunningBalanceCustomerWise(CLERec."Customer No.")//SRBC-378
    end;
    //SRBC-378 Start
    [EventSubscriber(ObjectType::Table, Database::"Reversal Entry", OnAfterReverseEntries, '', false, false)]
    local procedure "Reversal Entry_OnAfterReverseEntries"(Number: Integer; RevType: Integer; HideDialog: Boolean)
    var
        SICU: Codeunit "Single Instance Mgt.";
        CLERec: Record "Cust. Ledger Entry";
        CLERec1: Record "Cust. Ledger Entry";
    begin
        if CLERec.get(SICU.ReversalEntryNo()) then
            if CLERec."Reversed Entry No." <> 0 then
                if CLERec1.Get(CLERec."Reversed Entry No.") then
                    if not SICU.CheckSkipRunningBalanceCalculation() then//SRBC-394
                        RunningBalancePostingDateWise(CLERec);//SRBC-394
        SICU.ReversalCLENo(0);
    end;
    //SRBC-378 End

    //Apply entries
    //OnBefore apply get the applied entries and stores in a list
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CustEntry-Apply Posted Entries", OnBeforePostApplyCustLedgEntry, '', false, false)]
    local procedure "CustEntry-Apply Posted Entries_OnBeforePostApplyCustLedgEntry"(var GenJournalLine: Record "Gen. Journal Line"; CustLedgerEntry: Record "Cust. Ledger Entry"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line"; ApplyUnapplyParameters: Record "Apply Unapply Parameters" temporary)
    begin
        SLSingleInstanceCU.ClearList();
        SLSingleInstanceCU.FindAppliednEnties(CustLedgerEntry, true);
    end;

    //Modify the invoice balance for and after entry no if it is not present in onbefore list
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CustEntry-Apply Posted Entries", OnAfterPostApplyCustLedgEntry, '', false, false)]
    local procedure "CustEntry-Apply Posted Entries_OnAfterPostApplyCustLedgEntry"(GenJournalLine: Record "Gen. Journal Line"; CustLedgerEntry: Record "Cust. Ledger Entry"; var GenJnlPostLine: Codeunit "Gen. Jnl.-Post Line")
    begin
        CalculateModifiedBalances(CustLedgerEntry."Entry No.");
        SLSingleInstanceCU.FindAppliednEnties(CustLedgerEntry, false);
    end;

    //Unapply entries
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CustEntry-Apply Posted Entries", OnBeforeUnApplyCustomer, '', false, false)]
    local procedure "CustEntry-Apply Posted Entries_OnBeforeUnApplyCustomer"(DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry"; var IsHandled: Boolean)
    var
        CLERec: Record "Cust. Ledger Entry";
    begin
        SLSingleInstanceCU.CheckCustLedgEntryToUnapply(DtldCustLedgEntry."Cust. Ledger Entry No.", DtldCustLedgEntry);
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CustEntry-Apply Posted Entries", OnAfterUnApplyCustomer, '', false, false)]
    local procedure "CustEntry-Apply Posted Entries_OnAfterUnApplyCustomer"(DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry")
    var
        EntryTemp_Int: Integer;
    begin
        EntryTemp_Int := DtldCustLedgEntry."Cust. Ledger Entry No.";
        CalculateModifiedBalances(EntryTemp_Int);
        SLSingleInstanceCU.AfterUnappliedEntried(DtldCustLedgEntry."Cust. Ledger Entry No.");
    end;

    //To modify the invoice balances after unapply, apply and new insertion
    procedure CalculateModifiedBalances(EntryTemp_Int: Integer)
    var
        CustLedger_Rec: Record "Cust. Ledger Entry";
        CustomRecord: Record "Custom CustLed Entry";
        CustomRecord1: Record "Custom CustLed Entry";
        AmountInv: Decimal;
    begin
        // CustomRecord1.Get(EntryTemp_Int);
        CustLedger_Rec.Get(EntryTemp_Int);
        CustLedger_Rec.CalcFields("Remaining Amount");
        CustomRecord1.get(EntryTemp_Int);
        CustomRecord.Reset();
        CustomRecord.SetCurrentKey("Posting Date");
        CustomRecord.SetFilter("Posting Date", '<=%1', CustLedger_Rec."Posting Date");
        CustomRecord.SetFilter("Entry No.", '<%1', EntryTemp_Int);
        CustomRecord.SetRange("Customer No.", CustLedger_Rec."Customer No.");
        CustomRecord.CalcFields("Remaining Amount", Amount);
        if CustomRecord.FindLast() then
            AmountInv := CustomRecord."Invoice Balance";

        CustomRecord.Reset();
        if CustomRecord.Get(EntryTemp_Int) then begin
            if (CustLedger_Rec."Document Type" = CustLedger_Rec."Document Type"::Invoice) or
             (CustLedger_Rec."Document Type" = CustLedger_Rec."Document Type"::"Credit Memo") then
                AmountInv += CustLedger_Rec."Remaining Amount";
            CustomRecord."Invoice Balance" := AmountInv;
            CustomRecord.Modify();
        end;

        CustLedger_Rec.Reset();
        CustomRecord.Reset();
        CustLedger_Rec.SetCurrentKey("Posting Date");
        CustLedger_Rec.SetFilter("Posting Date", '>=%1', CustomRecord1."Posting Date");
        CustLedger_Rec.SetRange("Customer No.", CustomRecord1."Customer No.");
        if CustLedger_Rec.FindSet() then begin
            repeat
                CustLedger_Rec.CalcFields("Remaining Amount", Amount);
                if not ((CustLedger_Rec."Posting Date" = CustomRecord1."Posting Date") and
                (CustLedger_Rec."Entry No." <= CustomRecord1."Entry No.")) then
                    if (CustLedger_Rec."Document Type" = CustLedger_Rec."Document Type"::Invoice) or
                    (CustLedger_Rec."Document Type" = CustLedger_Rec."Document Type"::"Credit Memo") then
                        AmountInv := AmountInv + CustLedger_Rec."Remaining Amount";
                if CustomRecord.Get(CustLedger_Rec."Entry No.") then begin
                    CustomRecord."Invoice Balance" := AmountInv;
                    CustomRecord.Modify(true);
                end;
            until CustLedger_Rec.Next = 0;
        end;
    end;



    //Calculating the running balance for the new insertions
    procedure NewInsertionCalculation(var CustLedgerEntry: Record "Cust. Ledger Entry")
    var
        CustomRecord: Record "Custom CustLed Entry";
        CustomRecord1: Record "Custom CustLed Entry";
        AmountVar: Decimal;
        AmountInv: Decimal;

    begin
        CustLedgerEntry.CalcFields(Amount, "Remaining Amount");
        // Find Last Custom Entry.
        CustomRecord.Reset();
        CustomRecord.SetCurrentKey("Posting Date");
        CustomRecord.SetFilter("Posting Date", '<=%1', CustLedgerEntry."Posting Date");
        CustomRecord.SetFilter("Entry No.", '<%1', CustLedgerEntry."Entry No.");
        CustomRecord.SetRange("Customer No.", CustLedgerEntry."Customer No.");
        //SRBC-276 START
        CustomRecord.SetRange("Edit Charge", false);
        CustomRecord.SetRange("Edit Discount", false);
        CustomRecord.SetRange("Edit Payment", false);
        CustomRecord.SetRange("Delete Charge", false);
        CustomRecord.SetRange("Delete Discount", false);
        CustomRecord.SetRange("Delete Payment", false);
        //SRBC-276 END
        if CustomRecord.FindLast() then begin
            AmountVar := CustomRecord."Running Balance";
            AmountInv := CustomRecord."Invoice Balance";
        end;

        //Inserting the new record into custom table with running balace
        CustomRecord1.Reset();
        CustomRecord1.Init();
        CustomRecord1.TransferFields(CustLedgerEntry);
        SKipRunningBalanceCalculation := false;
        SKipRunningBalanceCalculation := CheckCustomerLedgerRunningBalance(CustLedgerEntry);  //SRBC-263
        if not SKipRunningBalanceCalculation then  //SRBC-263
            CustomRecord1."Running Balance" := AmountVar + CustLedgerEntry.Amount;
        if CustLedgerEntry."Reversed Entry No." = 0 then begin
            if (CustLedgerEntry."Document Type" = CustLedgerEntry."Document Type"::Invoice) or (CustLedgerEntry."Document Type" = CustLedgerEntry."Document Type"::"Credit Memo") then
                AmountInv += CustLedgerEntry."Remaining Amount";
        end;
        CustomRecord1."Invoice Balance" := AmountInv;
        CustomRecord1.Insert();

        //To modify running balance for the next records
        CustomRecord1.Reset();
        CustomRecord1.SetFilter("Posting Date", '>%1', CustLedgerEntry."Posting Date");
        CustomRecord1.SetRange("Customer No.", CustLedgerEntry."Customer No.");
        CustomRecord1.CalcFields("Remaining Amount", Amount);

        if CustomRecord1.FindSet() then
            repeat
                SKipRunningBalanceCalculation := false;  //SRBC-263
                SKipRunningBalanceCalculation := CheckCustomCustLedgerRunningBalance(CustomRecord1);  //SRBC-263
                if not SKipRunningBalanceCalculation then  //SRBC-263
                    CustomRecord1."Running Balance" += CustLedgerEntry.Amount;
                CustomRecord1.Modify(true);
            until CustomRecord1.Next = 0;

        //To modify Incoice balance for the next records
        if CustLedgerEntry."Reversed Entry No." = 0 then begin
            CustomRecord1.Reset();
            CustomRecord1.SetFilter("Posting Date", '>%1', CustLedgerEntry."Posting Date");
            CustomRecord1.SetRange("Customer No.", CustLedgerEntry."Customer No.");
            CustomRecord1.CalcFields("Remaining Amount", Amount);
            if CustomRecord1.FindSet() then
                repeat
                    if (CustLedgerEntry."Document Type" = CustLedgerEntry."Document Type"::Invoice) or (CustLedgerEntry."Document Type" = CustLedgerEntry."Document Type"::"Credit Memo") then
                        CustomRecord1."Invoice Balance" += CustLedgerEntry."Remaining Amount";
                    CustomRecord1.Modify(true);
                until CustomRecord1.Next = 0;
        end
        else begin
            //New Reversed
            CalculateModifiedBalances(CustLedgerEntry."Reversed Entry No.");
        end;
    end;
    //SRBC-263 - Start 
    local procedure CheckCustomerLedgerRunningBalance(var CLE: Record "Cust. Ledger Entry"): Boolean
    var
        myInt: Integer;
    begin
        if (CLE."Edit Charge") OR (CLE."Edit Discount") OR (CLE."Edit Payment") OR (CLE."Delete Charge") OR (CLE."Delete Discount") OR (CLE."Delete Payment") then
            exit(true);
    end;

    local procedure CheckCustomCustLedgerRunningBalance(var CustomCLE: Record "Custom CustLed Entry"): Boolean
    var
        myInt: Integer;
    begin
        if (CustomCLE."Edit Charge") OR (CustomCLE."Edit Discount") OR (CustomCLE."Edit Payment") OR (CustomCLE."Delete Charge") OR (CustomCLE."Delete Discount") OR (CustomCLE."Delete Payment") then
            exit(true);
    end;

    procedure UpdateLedgerBooleans(CustomerNo: Code[20]; IsHandled: Boolean)//SRBC-454
    var
        OriginalCLE: Record "Cust. Ledger Entry";
        MODCustomCLE: Record "Custom CustLed Entry";
    begin
        //SRBC-454 Start
        if IsHandled then
            OriginalCLE.SetRange("Customer No.", CustomerNo);
        //SRBC-454 End
        if OriginalCLE.FindSet() then begin
            repeat
                case OriginalCLE."Edit Charge" of
                    TRUE:
                        begin
                            if MODCustomCLE.Get(OriginalCLE."Entry No.") then begin
                                MODCustomCLE."Edit Charge" := OriginalCLE."Edit Charge";
                                MODCustomCLE.Modify();
                            end;
                        end;
                end;
                case OriginalCLE."Edit Discount" of
                    true:
                        begin

                            if MODCustomCLE.Get(OriginalCLE."Entry No.") then begin
                                MODCustomCLE."Edit Discount" := OriginalCLE."Edit Discount";
                                MODCustomCLE.Modify();
                            end;
                        end;
                end;
                case OriginalCLE."Edit Payment" of
                    true:
                        begin

                            if MODCustomCLE.Get(OriginalCLE."Entry No.") then begin
                                MODCustomCLE."Edit Payment" := OriginalCLE."Edit Payment";
                                MODCustomCLE.Modify();
                            end;
                        end;
                end;
                case OriginalCLE."Delete Charge" of
                    true:
                        begin

                            if MODCustomCLE.Get(OriginalCLE."Entry No.") then begin
                                MODCustomCLE."Delete Charge" := OriginalCLE."Delete Charge";
                                MODCustomCLE.Modify();
                            end;
                        end;
                end;

                case OriginalCLE."Delete Discount" of
                    true:
                        begin

                            if MODCustomCLE.Get(OriginalCLE."Entry No.") then begin
                                MODCustomCLE."Delete Discount" := OriginalCLE."Delete Discount";
                                MODCustomCLE.Modify();
                            end;
                        end;
                end;

                case OriginalCLE."Delete Payment" of
                    true:
                        begin

                            if MODCustomCLE.Get(OriginalCLE."Entry No.") then begin
                                MODCustomCLE."Delete Payment" := OriginalCLE."Delete Payment";
                                MODCustomCLE.Modify();
                            end;
                        end;
                end;

            until OriginalCLE.Next() = 0;


        end;
    end;
    //SRBC-263 - End

    [EventSubscriber(ObjectType::Table, Database::"Cust. Ledger Entry", OnAfterModifyEvent, '', false, false)]
    local procedure OnAfterModifyEvent(VAR Rec: Record "Cust. Ledger Entry"; RunTrigger: Boolean)
    var
        CustomRecord: Record "Custom CustLed Entry";
    begin
        CustomRecord.Reset();
        if CustomRecord.get(Rec."Entry No.") then begin
            CustomRecord.TransferFields(Rec);
            CustomRecord.Modify(true);
        end;
    end;


    [TryFunction]//SRBC-378
    procedure RunningBalanceCustomerWise(CustomerCode: Code[20]) //SRBC-276 - Customer Wise Calculation based on reversal Entry
    var
        NewCustomers: Record "Custom CustLed Entry";
        NewCustomers1: Record "Custom CustLed Entry";
        TempAmountRunning: Decimal;
        TempAmountInvoice: Decimal;
        MODCustomCLE: Record "Custom CustLed Entry";
        OriginalCLE: Record "Cust. Ledger Entry";
        DCLE: Record "Detailed Cust. Ledg. Entry";
        ExistingRunningBalance: Decimal;
        NextRunningBalance: Decimal;
        SRSetup: Record "Salon Republic Setup";//SRBC-457 JSG 12082025
    begin
        SRSetup.Get();//SRBC-457 JSG 12082025
        if SRSetup."Auto Calculate Running Balance" then begin//SRBC-457 JSG 12082025
            NewCustomers.Reset();
            NewCustomers.SetCurrentKey("Posting Date");
            NewCustomers.SetRange("Customer No.", CustomerCode);
            if NewCustomers.FindSet() then begin
                repeat
                    NewCustomers1.SetAutoCalcFields("Remaining Amount");
                    NewCustomers1.SetAutoCalcFields(Amount);
                    NewCustomers1.SetCurrentKey("Posting Date");
                    NewCustomers1.SetLoadFields("Entry No.", "Customer No.", Amount, "Remaining Amount", "Invoice Balance", "Posting Date", "Document Type");
                    NewCustomers1.SetFilter("Posting Date", '<=%1', NewCustomers."Posting Date");
                    NewCustomers1.SetRange("Customer No.", NewCustomers."Customer No.");
                    NewCustomers1.SetRange("Edit Charge", false);
                    NewCustomers1.SetRange("Edit Discount", false);
                    NewCustomers1.SetRange("Edit Payment", false);
                    NewCustomers1.SetRange("Delete Charge", false);
                    NewCustomers1.SetRange("Delete Discount", false);
                    NewCustomers1.SetRange("Delete Payment", false);
                    TempAmountRunning := 0;
                    TempAmountInvoice := 0;
                    if NewCustomers1.FindSet() then
                        repeat
                            ExistingRunningBalance := 0;
                            NextRunningBalance := 0;
                            SKipRunningBalanceCalculation := false;  //SRBC-263
                            SKipRunningBalanceCalculation := CheckCustomCustLedgerRunningBalance(NewCustomers1); //SRBC-263
                            if not SKipRunningBalanceCalculation then //SRBC-263
                                TempAmountRunning += NewCustomers1.Amount;
                            if (NewCustomers1."Document Type" = NewCustomers1."Document Type"::Invoice) or (NewCustomers1."Document Type" = NewCustomers1."Document Type"::"Credit Memo") then
                                TempAmountInvoice += NewCustomers1."Remaining Amount";
                            if NewCustomers1."Entry No." = NewCustomers."Entry No." then
                                break;
                        until NewCustomers1.Next = 0;
                    SKipRunningBalanceCalculation := false;  //SRBC-263
                    SKipRunningBalanceCalculation := CheckCustomCustLedgerRunningBalance(NewCustomers1); //SRBC-263
                    ExistingRunningBalance := NewCustomers."Running Balance";
                    if not SKipRunningBalanceCalculation then //SRBC-263
                        NewCustomers."Running Balance" := TempAmountRunning
                    else
                        NewCustomers."Running Balance" := 0; //SRBC-263
                    NewCustomers."Invoice Balance" := TempAmountInvoice;
                    NewCustomers.Modify(true);
                    NextRunningBalance := NewCustomers."Running Balance";
                    if ExistingRunningBalance <> NextRunningBalance then begin
                        DCLE.Reset();
                        DCLE.SetRange("Cust. Ledger Entry No.", NewCustomers."Entry No.");
                        if DCLE.FindFirst() then begin
                            DCLE.Validate(SystemModifiedAt, CurrentDateTime);
                            DCLE.Modify(true);
                        end;
                    end;
                until NewCustomers.Next() = 0;
                //SRBC-263 -Start
                //Make Running balance Zero for booleans are true
                MODCustomCLE.Reset();
                if MODCustomCLE.FindSet() then begin
                    repeat
                        case MODCustomCLE."Edit Charge" of
                            TRUE:
                                begin
                                    MODCustomCLE."Running Balance" := 0;
                                    MODCustomCLE.Modify();
                                end;
                        end;
                        case MODCustomCLE."Edit Discount" of
                            true:
                                begin
                                    MODCustomCLE."Running Balance" := 0;
                                    MODCustomCLE.Modify();
                                end;
                        end;
                        case MODCustomCLE."Edit Payment" of
                            true:
                                begin
                                    MODCustomCLE."Running Balance" := 0;
                                    MODCustomCLE.Modify();
                                end;
                        end;
                        case MODCustomCLE."Delete Charge" of
                            true:
                                begin
                                    MODCustomCLE."Running Balance" := 0;
                                    MODCustomCLE.Modify();
                                end;
                        end;
                        case MODCustomCLE."Delete Discount" of
                            true:
                                begin
                                    MODCustomCLE."Running Balance" := 0;
                                    MODCustomCLE.Modify();
                                end;
                        end;
                        case MODCustomCLE."Delete Payment" of
                            true:
                                begin
                                    MODCustomCLE."Running Balance" := 0;
                                    MODCustomCLE.Modify();
                                end;
                        end;
                    until MODCustomCLE.Next() = 0;
                end;
                //SRBC-263 - End
            end;
        end;//SRBC-457 JSG 12082025
    end;

    //SRBC-355 Start
    [TryFunction]//SRBC-378
    procedure RunningBalancePostingDateWise(CLE: Record "Cust. Ledger Entry")
    var
        NewCustomers: Record "Custom CustLed Entry";
        NewCustomers1: Record "Custom CustLed Entry";
        TempAmountRunning: Decimal;
        TempAmountInvoice: Decimal;
        MODCustomCLE: Record "Custom CustLed Entry";
        OriginalCLE: Record "Cust. Ledger Entry";
        DCLE: Record "Detailed Cust. Ledg. Entry";
        ExistingRunningBalance: Decimal;
        NextRunningBalance: Decimal;
        SRSetup: Record "Salon Republic Setup";//SRBC-457 JSG 12082025
    begin
        SRSetup.Get();//SRBC-457 JSG 12082025
        if SRSetup."Auto Calculate Running Balance" then begin//SRBC-457 JSG 12082025
            NewCustomers.Reset();
            NewCustomers.SetCurrentKey("Posting Date");
            NewCustomers.SetRange("Customer No.", CLE."Customer No.");
            NewCustomers.SetFilter("Posting Date", '>=%1', CLE."Posting Date");
            if NewCustomers.FindSet() then begin
                repeat
                    NewCustomers1.SetAutoCalcFields("Remaining Amount");
                    NewCustomers1.SetAutoCalcFields(Amount);
                    NewCustomers1.SetCurrentKey("Posting Date");
                    NewCustomers1.SetLoadFields("Entry No.", "Customer No.", Amount, "Remaining Amount", "Invoice Balance", "Posting Date", "Document Type");
                    NewCustomers1.SetFilter("Posting Date", '<=%1', NewCustomers."Posting Date");
                    NewCustomers1.SetRange("Customer No.", NewCustomers."Customer No.");
                    NewCustomers1.SetRange("Edit Charge", false);
                    NewCustomers1.SetRange("Edit Discount", false);
                    NewCustomers1.SetRange("Edit Payment", false);
                    NewCustomers1.SetRange("Delete Charge", false);
                    NewCustomers1.SetRange("Delete Discount", false);
                    NewCustomers1.SetRange("Delete Payment", false);
                    TempAmountRunning := 0;
                    TempAmountInvoice := 0;
                    if NewCustomers1.FindSet() then
                        repeat
                            ExistingRunningBalance := 0;
                            NextRunningBalance := 0;
                            SKipRunningBalanceCalculation := false;
                            SKipRunningBalanceCalculation := CheckCustomCustLedgerRunningBalance(NewCustomers1);
                            if not SKipRunningBalanceCalculation then
                                TempAmountRunning += NewCustomers1.Amount;
                            if (NewCustomers1."Document Type" = NewCustomers1."Document Type"::Invoice) or (NewCustomers1."Document Type" = NewCustomers1."Document Type"::"Credit Memo") then
                                TempAmountInvoice += NewCustomers1."Remaining Amount";
                            if NewCustomers1."Entry No." = NewCustomers."Entry No." then
                                break;
                        until NewCustomers1.Next = 0;
                    SKipRunningBalanceCalculation := false;
                    SKipRunningBalanceCalculation := CheckCustomCustLedgerRunningBalance(NewCustomers1);
                    ExistingRunningBalance := NewCustomers."Running Balance";
                    if not SKipRunningBalanceCalculation then
                        NewCustomers."Running Balance" := TempAmountRunning
                    else
                        NewCustomers."Running Balance" := 0;
                    NewCustomers."Invoice Balance" := TempAmountInvoice;
                    NewCustomers.Modify(true);
                    NextRunningBalance := NewCustomers."Running Balance";
                    if ExistingRunningBalance <> NextRunningBalance then begin
                        DCLE.Reset();
                        DCLE.SetRange("Cust. Ledger Entry No.", NewCustomers."Entry No.");
                        if DCLE.FindFirst() then begin
                            DCLE.Validate(SystemModifiedAt, CurrentDateTime);
                            DCLE.Modify(true);
                        end;
                    end;
                until NewCustomers.Next() = 0;
            end;
            //SRBC-378 - 19082025 Start
            MODCustomCLE.Reset();
            MODCustomCLE.SetRange("Customer No.", NewCustomers."Customer No.");
            MODCustomCLE.SetFilter("Posting Date", '>=%1', CLE."Posting Date");
            if MODCustomCLE.FindSet() then begin
                repeat
                    case MODCustomCLE."Edit Charge" of
                        TRUE:
                            begin
                                MODCustomCLE."Running Balance" := 0;
                                MODCustomCLE.Modify();
                            end;
                    end;
                    case MODCustomCLE."Edit Discount" of
                        true:
                            begin
                                MODCustomCLE."Running Balance" := 0;
                                MODCustomCLE.Modify();
                            end;
                    end;
                    case MODCustomCLE."Edit Payment" of
                        true:
                            begin
                                MODCustomCLE."Running Balance" := 0;
                                MODCustomCLE.Modify();
                            end;
                    end;
                    case MODCustomCLE."Delete Charge" of
                        true:
                            begin
                                MODCustomCLE."Running Balance" := 0;
                                MODCustomCLE.Modify();
                            end;
                    end;
                    case MODCustomCLE."Delete Discount" of
                        true:
                            begin
                                MODCustomCLE."Running Balance" := 0;
                                MODCustomCLE.Modify();
                            end;
                    end;
                    case MODCustomCLE."Delete Payment" of
                        true:
                            begin
                                MODCustomCLE."Running Balance" := 0;
                                MODCustomCLE.Modify();
                            end;
                    end;
                until MODCustomCLE.Next() = 0;
            end;
        end;//SRBC-457 JSG 12082025
    end;
    //SRBC-378 - 19082025 End
    //SRBC-355 End
}