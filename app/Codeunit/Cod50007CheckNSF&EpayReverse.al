//SRBC-210 - Added New Field Sr_Description.
//         - Flow Sr_Description same as Standard Description field.
//SRBC-197 - Changes JIRA Tkt
//SRBC-199 - Changes JIRA Tkt
//SRBC-225/221 - Create Journal entry for Bank while NSF
//            - added a new function : AutoCreateGJLineByCheckNSFIfDepositedTrue
//SRBC-231 - Next Increment No in Return Fee Batch
//SRBC-217 - 27122024 - SY - Done changes for resolve error related to multiple unapply entries.
//         - Updated posting date as stripe invoice failed date.
//         - Created procedure -ReverseTransactionByEpayReverse, UpdateCustLedEntORCreateGenJnlLineByEapyReverse, AutoCreateGJLineByEpayReverse.
//SRBC-221 - Modify payment status value as blank.
//SRBC-248 - 20250102 -NU - Multiple Un-application
//                          -Added Code in below functions
//                          AutoCreateReverseEntryInCLEByCheckNSF
//SRBC-220 - 20250106 - SY - Custom Reverse Functionality
//                         - Update Posting Date as workdate when reversal happens. 
//SRBC-272 - 20250302 - SY - Update SR Description on Epay reverse function   
//SRBC-342 - 10042025 - SY - Updated Payment Status as Returned Payment in procedure - UpdateCustLedEntORCreateGenJnlLineByEapyReverse reversal CLE entry.
//SRBC-301 - 11042025 - SY - Did changes in CheckNSF/Epay Reverse functionality for skip postingg date validation   
//SRBC-356 - 29042025 - AR - Did changes in Procedure AutoCreateGJLineByEpayReverse, AutoCreateGJLineByCheckNSF for Field Amount of Gen.Jnl 
//SRBC-338 - 07052025 - SY - Did changes in procedure - AutoCreateReverseEntryInCLEByCheckNSF for add one more filter in "Charge/Payment Type"/"Payment Method Code" field
//SRBC-366 - 02062025 - SY - Did changes in procedure - AutoCreateReverseEntryInCLEByCheckNSF for update NSF boolean of CLE 
//SRBC-346 - 08072025 - AM - Did changes in procedure - AutoCreateReverseEntryInCLEByCheckNSF to update Status , Payment Status and Processing Status in Customer ledger Entry and Reverse Entry of it
//SRBC-382 - 18072025 - SY - Did changes in procedure - ReverseTransaction & ReverseTransactionByEpayReverse for calculate running balance in CheckNSF & EpayReverse functionality.
//SRBC-388 - SY - 31072025 - Did changes in procedure - AutoCreateGJLineByCheckNSF, AutoCreateGJLineByEpayReverse, AutoCreateGJLineByCheckNSFIfDepositedTrue for custom post Jnl functionality 
//SRBC-445 - SY - 06112025 - Did changes in event - OnBeforeCheckPostingDate, OnBeforeIsDateNotAllowed for skip future posting date
//SRBC-422 - SY - 26022026 - Did changes on procedure-ReverseCustomerLedEntryByEpayReverse for run SkipReconcileBankAccLedgEntry functionality
//SRBC-483 - SY - 19032026 - Did changes on procedure-ReverseCustomerLedEntryByEpayReverse commented changes of Jira-422 and made Global procedure AutoCreateGJLineByEpayReverse from local
codeunit 50007 "Check NSF & Epay Reverse"
{
    Permissions = TableData "Cust. Ledger Entry" = rim, tabledata "Detailed Cust. Ledg. Entry" = rm,
    tabledata "G/L Entry" = rm, tabledata "Bank Account Ledger Entry" = rm;

    var
        SICU: Codeunit "Single Instance Mgt.";//SRBC-301
        GLSetup: Record "General Ledger Setup";//SRBC-445 

    //-> [Task -1] SR..BKP - 30/04/2024 
    procedure AutoCreateReverseEntryInCLEByCheckNSF(EntryNo: Integer)
    var
        CLE_lRec: Record "Cust. Ledger Entry";
        MODCLE_lRec: Record "Cust. Ledger Entry";
        MODNewCLE_lRec: Record "Cust. Ledger Entry";
        ReversalEntry: Record "Reversal Entry";
        GenJnlBatch: Record "Gen. Journal Batch";
        SalonRepublicSetup: Record "Salon Republic Setup";
        SourceCodeSetup: Record "Source Code Setup";
        ReversePaymentRecJournal: Codeunit "Reverse Payment Rec. Journal";
        CustEntryApplyPostedEntries: Codeunit "CustEntry-Apply Posted Entries";
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        ApplyUnapplyParameters: Record "Apply Unapply Parameters";
        ApplicationEntryNo: Integer;
        //SRBC-248
        CustEntryApplyPostedEntriesGlobal: Codeunit "CustEntry-Apply Posted Entries";
        UnapplyEntries: Codeunit "UnApply Entries";
        SingleInstanceMgt: Codeunit "Single Instance Mgt.";
        IsApplied_gBln: Boolean;
        //SRBC-248
        Lbl_1: Label 'CHECK';
        Lbl_2: Label 'NSF';
        Lbl_3: Label 'Reverse Entry Created';
        Lab_4: Label 'Check NSF for ';
        CalcRunningCustBalance: Codeunit "Calc. Running Cust. Balance";
    begin
        CLE_lRec.Reset();
        CLE_lRec.SetRange("Entry No.", EntryNo);
        CLE_lRec.SetRange("Document Type", CLE_lRec."Document Type"::Payment);
        CLE_lRec.SetFilter("Payment Method Code", '%1|%2|%3', 'MONEY ORDE', 'CASHIERS C', 'CHECK');//SRBC-338
        CLE_lRec.SetFilter("Charge/Payment Type", '%1|%2|%3', 'MONEY ORDE', 'CASHIERS C', 'CHECK');//SRBC-338
        CLE_lRec.SetRange("Reversed", false);
        CLE_lRec.SetFilter(Amount, '<%1', 0);
        CLE_lRec.FindFirst();
        SICU.SkipCLEPostingDate(true);//SRBC-301
        //SRBC-248 Multiple Unapply Customer Ledger Entries - Start
        ApplicationEntryNo := CustEntryApplyPostedEntriesGlobal.FindLastApplEntry(CLE_lRec."Entry No."); //Nishant
        if ApplicationEntryNo <> 0 then
            IsApplied_gBln := true;
        if IsApplied_gBln then
            UnapplyEntries.OnBeforeUnApplyValidation(CLE_lRec."Entry No.", false);
        SingleInstanceMgt.MultipleUnApply(false);
        SingleInstanceMgt.ClearAppliedEntryNo();
        //SRBC-248 Multiple Unapply Customer Ledger Entries - End

        //Reversed Customer Ledger Entries - Start
        //SRBC-225
        ReversePaymentRecJournal.ErrorIfEntryIsNotReversable(CLE_lRec);
        ReversalEntry.SetHideWarningDialogs();
        ReversalEntry.ReverseTransaction(CLE_lRec."Transaction No.");
        Clear(CalcRunningCustBalance);//SRBC-220
        ReverseTransaction(CLE_lRec); //SRBC-220
        //SRBC-225
        //Reversed Customer Ledger Entries - End

        MODCLE_lRec.Reset();
        MODCLE_lRec.get(CLE_lRec."Entry No.");
        MODCLE_lRec.Validate("Check NSF", true);
        MODCLE_lRec.Validate(NSF, true); //SRBC-366
        //SRBC-346 - AM - Start - 08072025 
        MODCLE_lRec.Validate("Payment Status", MODCLE_lRec."Payment Status"::Returned);
        MODCLE_lRec.Validate(Status, MODCLE_lRec.Status::Failed);
        MODCLE_lRec.Validate("Processing Status", MODCLE_lRec."Processing Status"::Failed);
        //SRBC-346 - AM - End
        MODCLE_lRec.Modify(true);

        MODNewCLE_lRec.Reset();
        MODNewCLE_lRec.SetRange("Reversed Entry No.", CLE_lRec."Entry No.");
        if MODNewCLE_lRec.FindFirst() then begin
            MODNewCLE_lRec.Validate("Check NSF", true);
            //SRBC-225- - Old
            if MODNewCLE_lRec."Check NSF" then
                MODNewCLE_lRec.Validate(Sr_Description, Lab_4 + MODNewCLE_lRec."External Document No.");  //SRBC-210
            MODNewCLE_lRec.Validate(Description, CopyStr(MODNewCLE_lRec.Sr_Description, 1, 100));
            // if MODNewCLE_lRec."Epay reversed" then
            //     MODNewCLE_lRec.Sr_Description := CLE_lRec."Payment Status Failure Reason" + ' - ' + CLE_lRec."Stripe Inv Number"; //SRBC-199
            //SRBC-225- - Old
            MODNewCLE_lRec.Validate("Posting Date", WorkDate());
            //SRBC-221 Start
            //SRBC-346 - AM - Start - 08072025 
            MODNewCLE_lRec.Validate("Payment Status", MODNewCLE_lRec."Payment Status"::"Returned Payment");
            MODNewCLE_lRec.Validate(Status, MODNewCLE_lRec.Status::Failed);
            MODNewCLE_lRec.Validate("Processing Status", MODNewCLE_lRec."Processing Status"::Failed);
            // MODNewCLE_lRec.Validate("Payment Status", MODCLE_lRec."Payment Status"::" ");
            //SRBC-346 - AM - End
            //SRBC-221 End
            MODNewCLE_lRec.Modify(true);
            AutoCreateGJLineByCheckNSF(CLE_lRec);
            //SRBC-225
            if MODNewCLE_lRec.sr_Deposited then
                AutoCreateGJLineByCheckNSFIfDepositedTrue(CLE_lRec);
            //SRBC-225
        end;
        SICU.SkipCLEPostingDate(false);//SRBC-301
        if GuiAllowed then
            Message(Lbl_3);
    end;

    //-> [Task -2] SR..BKP - 06/05/2024 
    //Epay Reverse
    procedure AutoCreateReverseEntryInCLEByCheckNSG(var Rec: Record "Cust. Ledger Entry")
    var
        CLE_lRec: Record "Cust. Ledger Entry";
        UpdateCLE_lRec: Record "Cust. Ledger Entry";
        MODNewCLE_lRec: Record "Cust. Ledger Entry";
        ReversalEntry: Record "Reversal Entry";
        ReversePaymentRecJournal: Codeunit "Reverse Payment Rec. Journal";
        CustEntryApplyPostedEntries: Codeunit "CustEntry-Apply Posted Entries";
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        ApplyUnapplyParameters: Record "Apply Unapply Parameters";
        ApplicationEntryNo: Integer;
        //SRBC-248
        IsApplied_gBln: Boolean;
        CustEntryApplyPostedEntriesGlobal: Codeunit "CustEntry-Apply Posted Entries";
        UnapplyEntries: Codeunit "UnApply Entries";
        SingleInstanceMgt: Codeunit "Single Instance Mgt.";
        //SRBC-248
        Lbl_1: Label 'E-PAYMENT';
        Lbl_2: Label 'Payment Status Failure Reason';
        Lbl_3: Label 'Reverse Entry Created';
        CalcRunningCustBalance: Codeunit "Calc. Running Cust. Balance";
    begin
        CLE_lRec.Reset();
        CLE_lRec.SetRange("Entry No.", Rec."Entry No.");
        CLE_lRec.SetRange("Document Type", CLE_lRec."Document Type"::Payment);
        CLE_lRec.SetFilter("Payment Method Code", Lbl_1);
        CLE_lRec.SetFilter("Charge/Payment Type", Lbl_1);
        CLE_lRec.SetRange("Reversed", false);
        CLE_lRec.SetFilter(Amount, '<%1', 0);
        CLE_lRec.SetRange("Epayment Schedule", true);
        CLE_lRec.SetFilter("Stripe Payment Status", '%1', CLE_lRec."Stripe Payment Status"::failed);
        if CLE_lRec.FindFirst() then begin
            SICU.SkipCLEPostingDate(true);//SRBC-301
            //SRBC-217 Start
            if UpdateCLE_lRec.Get(Rec."Entry No.") then begin
                UpdateCLE_lRec."Failed Stripe Invoice" := true;
                UpdateCLE_lRec.Modify();
            end;
            //SRBC-217 End

            //SRBC-248 Unapply Customer Ledger Entries - Start
            ApplicationEntryNo := CustEntryApplyPostedEntriesGlobal.FindLastApplEntry(CLE_lRec."Entry No."); //Nishant
            if ApplicationEntryNo <> 0 then
                IsApplied_gBln := true;
            if IsApplied_gBln then
                UnapplyEntries.OnBeforeUnApplyValidation(CLE_lRec."Entry No.", false);
            SingleInstanceMgt.MultipleUnApply(false);
            SingleInstanceMgt.ClearAppliedEntryNo();
            //SRBC-248 Unapply Customer Ledger Entries - End
        end;
    end;

    //SRBC-217 Start
    procedure ReverseCustomerLedEntryByEpayReverse(CLE_lRec: Record "Cust. Ledger Entry")
    //ReversePaymentRecJournal
    var
        //CLE_lRec: Record "Cust. Ledger Entry";
        MODCLE_lRec: Record "Cust. Ledger Entry";
        MODNewCLE_lRec: Record "Cust. Ledger Entry";
        ReversalEntry: Record "Reversal Entry";
        ReversePaymentRecJournal: Codeunit "Reverse Payment Rec. Journal";
        CustEntryApplyPostedEntries: Codeunit "CustEntry-Apply Posted Entries";
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        FindDCLE: Record "Detailed Cust. Ledg. Entry";
        ApplyUnapplyParameters: Record "Apply Unapply Parameters";
        ApplicationEntryNo: Integer;
        IsApplied_gBln: Boolean;
        CustEntryApplyPostedEntriesGlobal: Codeunit "CustEntry-Apply Posted Entries";
        UnapplyEntries: Codeunit "UnApply Entries";
        SingleInstanceMgt: Codeunit "Single Instance Mgt.";
        Lbl_1: Label 'E-PAYMENT';
        Lbl_2: Label 'Payment Status Failure Reason';
        Lbl_3: Label 'Reverse Entry Created';
        CalcRunningCustBalance: Codeunit "Calc. Running Cust. Balance";
    begin
        if NOT CLE_lRec.Reversed then begin
            ReversePaymentRecJournal.ErrorIfEntryIsNotReversable(CLE_lRec);
            ReversalEntry.SetHideWarningDialogs();
            ReversalEntry.ReverseTransaction(CLE_lRec."Transaction No.");
            Clear(CalcRunningCustBalance);//SRBC-220
            ReverseTransactionByEpayReverse(CLE_lRec);
            SICU.SkipCLEPostingDate(false);//SRBC-301
        end;
    end;
    //SRBC-217 End

    //SRBC-217 Start
    procedure UpdateCustLedEntORCreateGenJnlLineByEapyReverse(CLE_lRec: Record "Cust. Ledger Entry")
    var
        MODCLE_lRec: Record "Cust. Ledger Entry";
        MODNewCLE_lRec: Record "Cust. Ledger Entry";
        ReversalEntry: Record "Reversal Entry";
        ReversePaymentRecJournal: Codeunit "Reverse Payment Rec. Journal";
        CustEntryApplyPostedEntries: Codeunit "CustEntry-Apply Posted Entries";
        DetailedCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        FindDCLE: Record "Detailed Cust. Ledg. Entry";
        ApplyUnapplyParameters: Record "Apply Unapply Parameters";
        ApplicationEntryNo: Integer;
        IsApplied_gBln: Boolean;
        CustEntryApplyPostedEntriesGlobal: Codeunit "CustEntry-Apply Posted Entries";
        UnapplyEntries: Codeunit "UnApply Entries";
        SingleInstanceMgt: Codeunit "Single Instance Mgt.";
        Lbl_1: Label 'E-PAYMENT';
        Lbl_2: Label 'Payment Status Failure Reason';
        Lbl_3: Label 'Reverse Entry Created';
        CalcRunningCustBalance: Codeunit "Calc. Running Cust. Balance";
    begin
        MODCLE_lRec.Reset();
        MODCLE_lRec.get(CLE_lRec."Entry No.");
        MODCLE_lRec.Validate("Epay reversed", true);
        MODCLE_lRec.Validate("Return Fee Calculation", true);
        MODCLE_lRec.Validate(NSF, true);//SRBC-366
        MODCLE_lRec.Validate("Payment Status", MODCLE_lRec."Payment Status"::Returned); //SRBC-197
        MODCLE_lRec.Modify(true);

        MODNewCLE_lRec.Reset();
        MODNewCLE_lRec.SetRange("Reversed Entry No.", CLE_lRec."Entry No.");
        if MODNewCLE_lRec.FindFirst() then begin
            MODNewCLE_lRec.Validate("Epay reversed", true);
            MODNewCLE_lRec.Validate("Return Fee Calculation", true);

            MODNewCLE_lRec.Validate(Sr_Description, CLE_lRec."Payment Status Failure Reason" + ' - ' + CLE_lRec."Stripe Inv Number"); //SRBC-272 
            MODNewCLE_lRec.Validate(Description, CopyStr(CLE_lRec."Payment Status Failure Reason", 1, 80) + ' - ' + CLE_lRec."Stripe Inv Number"); //SRBC-199
            //SRBC-217 Start
            MODNewCLE_lRec.Validate("Posting Date", CLE_lRec."Stripe Payment Status Date");
            //SRBC-217 End
            //SRBC-342 Start
            MODNewCLE_lRec.Validate("Payment Status", MODCLE_lRec."Payment Status"::"Returned Payment"); //SRBC-197 
            //SRBC-342 End
            MODNewCLE_lRec.Modify(true);
            AutoCreateGJLineByEpayReverse(CLE_lRec);
        end;
        if not SICU.CheckSkipMessageGenJnl() then begin//SRBC-342
            if guiallowed then
                Message(Lbl_3);
        end;//SRBC-342
    end;
    //SRBC-217 End

    //SRBC-220
    procedure ReverseTransaction(var Rec: Record "Cust. Ledger Entry")
    var
        CLERec: Record "Cust. Ledger Entry";
        GLEntryRec: Record "G/L Entry";
        DetailCustLedgerEntryRec: Record "Detailed Cust. Ledg. Entry";
        BankAccountLedgerEntrRec: Record "Bank Account Ledger Entry";
        CustomCustLedgerEntry: Codeunit CustomCustLedgerEntry;//SRBC-382
    begin
        CLERec.Reset();
        CLERec.SetRange("Customer No.", Rec."Customer No.");
        CLERec.SetRange(Reversed, true);
        CLERec.SetRange("Reversed Entry No.", Rec."Entry No.");
        if CLERec.FindFirst() then begin
            CLERec.Validate("Posting Date", WorkDate());
            CLERec.Modify();
            CustomCustLedgerEntry.RunningBalancePostingDateWise(Rec);//SRBC-382
            GLEntryRec.Reset();
            GLEntryRec.SetRange("Transaction No.", CLERec."Transaction No.");
            if GLEntryRec.FindSet() then begin
                repeat
                    GLEntryRec.Validate("Posting Date", CLERec."Posting Date");
                    GLEntryRec.Modify();
                until GLEntryRec.Next() = 0;
            end;
            DetailCustLedgerEntryRec.Reset();
            DetailCustLedgerEntryRec.SetRange("Cust. Ledger Entry No.", CLERec."Entry No.");
            if DetailCustLedgerEntryRec.FindSet() then begin
                repeat
                    DetailCustLedgerEntryRec.Validate("Posting Date", CLERec."Posting Date");
                    DetailCustLedgerEntryRec.Modify();
                until DetailCustLedgerEntryRec.Next() = 0;
            end;
            BankAccountLedgerEntrRec.Reset();
            BankAccountLedgerEntrRec.SetRange("Document No.", CLERec."Document No.");
            BankAccountLedgerEntrRec.SetRange("Transaction No.", CLERec."Transaction No.");
            if BankAccountLedgerEntrRec.FindFirst() then begin
                repeat
                    BankAccountLedgerEntrRec.Validate("Posting Date", CLERec."Posting Date");
                    BankAccountLedgerEntrRec.Modify();
                until BankAccountLedgerEntrRec.Next() = 0;
            end;
        end;
    end;
    //SRBC-220

    //SRBC-217 Start
    procedure ReverseTransactionByEpayReverse(var Rec: Record "Cust. Ledger Entry")
    var
        CLERec: Record "Cust. Ledger Entry";
        GLEntryRec: Record "G/L Entry";
        DetailCustLedgerEntryRec: Record "Detailed Cust. Ledg. Entry";
        BankAccountLedgerEntrRec: Record "Bank Account Ledger Entry";
        CustomCustLedgerEntry: Codeunit CustomCustLedgerEntry;//SRBC-382
    begin
        CLERec.Reset();
        CLERec.SetRange("Customer No.", Rec."Customer No.");
        CLERec.SetRange(Reversed, true);
        CLERec.SetRange("Reversed Entry No.", Rec."Entry No.");
        if CLERec.FindFirst() then begin
            //SRBC-217 Start
            CLERec.Validate("Posting Date", Rec."Stripe Payment Status Date");
            //SRBC-217 End
            CLERec.Modify();
            CustomCustLedgerEntry.RunningBalancePostingDateWise(Rec);//SRBC-382
            GLEntryRec.Reset();
            GLEntryRec.SetRange("Transaction No.", CLERec."Transaction No.");
            if GLEntryRec.FindSet() then begin
                repeat
                    GLEntryRec.Validate("Posting Date", CLERec."Posting Date");
                    GLEntryRec.Modify();
                until GLEntryRec.Next() = 0;
            end;
            DetailCustLedgerEntryRec.Reset();
            DetailCustLedgerEntryRec.SetRange("Cust. Ledger Entry No.", CLERec."Entry No.");
            if DetailCustLedgerEntryRec.FindSet() then begin
                repeat
                    DetailCustLedgerEntryRec.Validate("Posting Date", CLERec."Posting Date");
                    DetailCustLedgerEntryRec.Modify();
                until DetailCustLedgerEntryRec.Next() = 0;
            end;
            BankAccountLedgerEntrRec.Reset();
            BankAccountLedgerEntrRec.SetRange("Document No.", CLERec."Document No.");
            BankAccountLedgerEntrRec.SetRange("Transaction No.", CLERec."Transaction No.");
            if BankAccountLedgerEntrRec.FindFirst() then begin
                repeat
                    BankAccountLedgerEntrRec.Validate("Posting Date", CLERec."Posting Date");
                    BankAccountLedgerEntrRec.Modify();
                until BankAccountLedgerEntrRec.Next() = 0;
            end;
        end;
    end;
    //SRBC-217 End

    local procedure AutoCreateGJLineByCheckNSF(var CLE: Record "Cust. Ledger Entry")
    var
        SalonRepubliSetup_lRec: Record "Salon Republic Setup";
        NewGJLine_lRec: Record "Gen. Journal Line";
        GJLineRec_lRec: Record "Gen. Journal Line";
        TempGJLineRec_lRec: Record "Gen. Journal Line" temporary;
        LineNo_lInt: Integer;
        CLE_lRec: Record "Cust. Ledger Entry";
        //Start - AM - BC26 - 12092025 - Codeunit 'NoSeriesManagement' is marked for removal.
        // NoSeriesMgt_lCdu: Codeunit NoSeriesManagement;
        NoSeries_lCdu: Codeunit "No. Series";
        //End - AM - BC26 - 12092025
        GenJnlBatch_lRec: Record "Gen. Journal Batch";
        NoSeriesBatch: Codeunit "No. Series - Batch";
        NextDocNo_lCod: Code[20];
        CustNo_lCod: Code[20];
        BalAccNo_lCod: Code[20];
        Customer_lRec: Record Customer;
        GenJnlPostBatch_lCdu: Codeunit "Gen. Jnl.-Post Batch";
        Lbl_1: Label 'Returned payment fee for ';
        Lbl_2: Label 'Returned Payment Fee ';
        Lbl_3: Label 'Sales Journal Line is Created';
        GenJnlBatchPostErrorHandling: Codeunit "Gen Batch Post Error Handling";//SRBC-388
        IsHandled: Boolean;//SRBC-388
        GenJnlBatch: Record "Gen. Journal Batch";//SRBC-388
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";//SRBC-388
    begin
        SalonRepubliSetup_lRec.Get();
        SalonRepubliSetup_lRec.TestField("Return Fee Template");
        SalonRepubliSetup_lRec.TestField("Return Fee Batch");
        GenJnlBatch_lRec.Get(SalonRepubliSetup_lRec."Return Fee Template", SalonRepubliSetup_lRec."Return Fee Batch"); //SRBC-231

        Customer_lRec.Reset();
        Customer_lRec.get(cle."Customer No.");
        CustNo_lCod := Customer_lRec."No.";

        GJLineRec_lRec.Reset();
        GJLineRec_lRec.SetRange("Journal Template Name", SalonRepubliSetup_lRec."Return Fee Template");
        GJLineRec_lRec.SetRange("Journal Batch Name", SalonRepubliSetup_lRec."Return Fee Batch");
        if GJLineRec_lRec.FindLast() then begin
            LineNo_lInt := GJLineRec_lRec."Line No." + 10000;
            NextDocNo_lCod := NoSeriesBatch.SimulateGetNextNo(GenJnlBatch_lRec."No. Series", TODAY, GJLineRec_lRec."Document No."); //SRBC-231
        end else
            LineNo_lInt := 10000;

        if GenJnlBatch_lRec.Get(SalonRepubliSetup_lRec."Return Fee Template", SalonRepubliSetup_lRec."Return Fee Batch") then
            BalAccNo_lCod := GenJnlBatch_lRec."Bal. Account No.";
        //SRBC-231
        if NextDocNo_lCod = '' then
            //Start - AM - BC26 - 12092025 Method 'GetNextNo' is marked for removal.
            // NextDocNo_lCod := NoSeriesMgt_lCdu.GetNextNo(GenJnlBatch_lRec."No. Series", TODAY, FALSE);
            NextDocNo_lCod := NoSeries_lCdu.GetNextNo(GenJnlBatch_lRec."No. Series", TODAY);
        //End - AM - BC26
        //SRBC-231
        NewGJLine_lRec.Init();
        NewGJLine_lRec.Validate("Journal Template Name", SalonRepubliSetup_lRec."Return Fee Template");
        NewGJLine_lRec.Validate("Journal Batch Name", SalonRepubliSetup_lRec."Return Fee Batch");
        NewGJLine_lRec.Validate("Line No.", LineNo_lInt);
        NewGJLine_lRec.Validate("Posting Date", WorkDate());  //SRBC-217
        NewGJLine_lRec.Validate("Document Type", NewGJLine_lRec."Document Type"::Invoice);
        NewGJLine_lRec.Validate("Document No.", NextDocNo_lCod);
        NewGJLine_lRec.Validate("Account Type", NewGJLine_lRec."Account Type"::Customer);
        NewGJLine_lRec.Validate("Account No.", CustNo_lCod);
        //SRBC-356 Start
        if (CLE."Payment Method Code" = 'CASHIERS C') or (CLE."Payment Method Code" = 'CHECK') or (CLE."Payment Method Code" = 'MONEY ORDE') then begin
            if SalonRepubliSetup_lRec."Return Fee Amount" = 0 then
                exit;
            if SalonRepubliSetup_lRec."Return Fee -Check" then
                NewGJLine_lRec.Validate(Amount, SalonRepubliSetup_lRec."Return Fee Amount")
            else
                exit;
        end;
        //SRBC-356  End
        //NewGJLine_lRec.Validate(Description, (Lbl_1 + CLE."External Document No."));
        NewGJLine_lRec.Validate(Sr_Description, (Lbl_1 + CLE."External Document No."));  //SRBC-210
        //NewGJLine_lRec.Validate(Amount, SalonRepubliSetup_lRec."Return Fee Amount");//SRBC-356
        NewGJLine_lRec.Validate("Bal. Account Type", NewGJLine_lRec."Bal. Account Type"::"G/L Account");
        NewGJLine_lRec.Validate("Bal. Account No.", BalAccNo_lCod);
        NewGJLine_lRec.Validate("Agreement ID", CLE."Agreement ID");
        NewGJLine_lRec.Validate(License, CLE.License);
        NewGJLine_lRec.Validate("Charge Payment Type", SalonRepubliSetup_lRec."RETURNED PAYMENT FEE"); // RETURNED PAYMENT FEE SRSETUP
        NewGJLine_lRec.Insert(true);
        TempGJLineRec_lRec.Init();
        TempGJLineRec_lRec.TransferFields(NewGJLine_lRec);
        TempGJLineRec_lRec.Insert();
        if GuiAllowed then
            Message(Lbl_3);

        if SalonRepubliSetup_lRec."Auto Post Return Fee" then begin
            if TempGJLineRec_lRec.FindSet() then begin
                Commit();
                //SRBC-388 Start
                Clear(GenJnlBatch);
                if GenJnlBatch.Get(NewGJLine_lRec."Journal Template Name", NewGJLine_lRec."Journal Batch Name") then begin
                    if GenJnlBatch."Skip Error lines" then
                        GenJnlBatchPostErrorHandling.PostGenJnlBatch(NewGJLine_lRec, IsHandled, GenJnlPostBatch)
                    else
                        if not GenJnlPostBatch_lCdu.Run(NewGJLine_lRec) then
                            if GuiAllowed then
                                Message(GetLastErrorText());
                end;
                //SRBC-388 End
            end;
        end;
    end;

    //SRBC-217 Start
    //Make it local to globao for call this procedure from another CU
    // local procedure AutoCreateGJLineByEpayReverse(var CLE: Record "Cust. Ledger Entry")//SRBC-483
    procedure AutoCreateGJLineByEpayReverse(var CLE: Record "Cust. Ledger Entry")//SRBC-483
    var
        SalonRepubliSetup_lRec: Record "Salon Republic Setup";
        NewGJLine_lRec: Record "Gen. Journal Line";
        GJLineRec_lRec: Record "Gen. Journal Line";
        TempGJLineRec_lRec: Record "Gen. Journal Line" temporary;
        LineNo_lInt: Integer;
        CLE_lRec: Record "Cust. Ledger Entry";
        //Start - AM - BC26 - 12092025 - Codeunit 'NoSeriesManagement' is marked for removal.
        // NoSeriesMgt_lCdu: Codeunit NoSeriesManagement;
        NoSeries_lCdu: Codeunit "No. Series";
        //End - AM - BC26 - 12092025 
        GenJnlBatch_lRec: Record "Gen. Journal Batch";
        NoSeriesBatch: Codeunit "No. Series - Batch";
        NextDocNo_lCod: Code[20];
        CustNo_lCod: Code[20];
        BalAccNo_lCod: Code[20];
        Customer_lRec: Record Customer;
        GenJnlPostBatch_lCdu: Codeunit "Gen. Jnl.-Post Batch";
        Lbl_1: Label 'Returned payment fee for ';
        Lbl_2: Label 'Returned Payment Fee ';
        Lbl_3: Label 'Sales Journal Line is Created';
        GenJnlBatchPostErrorHandling: Codeunit "Gen Batch Post Error Handling";//SRBC-388
        IsHandled: Boolean;//SRBC-388
        GenJnlBatch: Record "Gen. Journal Batch";//SRBC-388
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";//SRBC-388
    begin
        SalonRepubliSetup_lRec.Get();
        SalonRepubliSetup_lRec.TestField("Return Fee Template");
        SalonRepubliSetup_lRec.TestField("Return Fee Batch");
        GenJnlBatch_lRec.Get(SalonRepubliSetup_lRec."Return Fee Template", SalonRepubliSetup_lRec."Return Fee Batch"); //SRBC-231

        Customer_lRec.Reset();
        Customer_lRec.get(cle."Customer No.");
        CustNo_lCod := Customer_lRec."No.";

        GJLineRec_lRec.Reset();
        GJLineRec_lRec.SetRange("Journal Template Name", SalonRepubliSetup_lRec."Return Fee Template");
        GJLineRec_lRec.SetRange("Journal Batch Name", SalonRepubliSetup_lRec."Return Fee Batch");
        if GJLineRec_lRec.FindLast() then begin
            LineNo_lInt := GJLineRec_lRec."Line No." + 10000;
            NextDocNo_lCod := NoSeriesBatch.SimulateGetNextNo(GenJnlBatch_lRec."No. Series", TODAY, GJLineRec_lRec."Document No."); //SRBC-231
        end else
            LineNo_lInt := 10000;

        if GenJnlBatch_lRec.Get(SalonRepubliSetup_lRec."Return Fee Template", SalonRepubliSetup_lRec."Return Fee Batch") then
            BalAccNo_lCod := GenJnlBatch_lRec."Bal. Account No.";
        //SRBC-231
        if NextDocNo_lCod = '' then
            //Start - AM - BC26 - 12092025 Method 'GetNextNo' is marked for removal.
            // NextDocNo_lCod := NoSeriesMgt_lCdu.GetNextNo(GenJnlBatch_lRec."No. Series", TODAY, FALSE);
            NextDocNo_lCod := NoSeries_lCdu.GetNextNo(GenJnlBatch_lRec."No. Series", TODAY);
        //End - AM - BC26 - 12092025
        //SRBC-231
        NewGJLine_lRec.Init();
        NewGJLine_lRec.Validate("Journal Template Name", SalonRepubliSetup_lRec."Return Fee Template");
        NewGJLine_lRec.Validate("Journal Batch Name", SalonRepubliSetup_lRec."Return Fee Batch");
        NewGJLine_lRec.Validate("Line No.", LineNo_lInt);
        //SRBC-217 Start
        NewGJLine_lRec.Validate("Posting Date", CLE."Stripe Payment Status Date");
        // NewGJLine_lRec.Validate("Posting Date", WorkDate());
        //SRBC-217 End
        NewGJLine_lRec.Validate("Document Type", NewGJLine_lRec."Document Type"::Invoice);
        NewGJLine_lRec.Validate("Document No.", NextDocNo_lCod);
        NewGJLine_lRec.Validate("Account Type", NewGJLine_lRec."Account Type"::Customer);
        NewGJLine_lRec.Validate("Account No.", CustNo_lCod);
        //NewGJLine_lRec.Validate(Description, (Lbl_1 + CLE."External Document No."));
        NewGJLine_lRec.Validate(Sr_Description, (Lbl_1 + CLE."External Document No."));  //SRBC-210
        //SRBC-356 -Start
        if CLE."Stripe Payment Method Type" = CLE."Stripe Payment Method Type"::"Bank Account" then begin
            if SalonRepubliSetup_lRec."Return Fee Amt - Bank Account" = 0 then
                exit;
            if SalonRepubliSetup_lRec."Return Fee - Bank Account" then
                NewGJLine_lRec.Validate(Amount, SalonRepubliSetup_lRec."Return Fee Amt - Bank Account")
            else
                exit;
        end else begin
            if CLE."Stripe Payment Method Type" = CLE."Stripe Payment Method Type"::Card then begin
                if SalonRepubliSetup_lRec."Return Fee Amount - Card" = 0 then
                    exit;
                if SalonRepubliSetup_lRec."Return Fee - Card" then
                    NewGJLine_lRec.Validate(Amount, SalonRepubliSetup_lRec."Return Fee Amount - Card")
                else
                    exit;
            end;
        end;
        // NewGJLine_lRec.Validate(Amount, SalonRepubliSetup_lRec."Return Fee Amount");
        //SRBC-356 -End
        NewGJLine_lRec.Validate("Bal. Account Type", NewGJLine_lRec."Bal. Account Type"::"G/L Account");
        NewGJLine_lRec.Validate("Bal. Account No.", BalAccNo_lCod);
        NewGJLine_lRec.Validate("Agreement ID", CLE."Agreement ID");
        NewGJLine_lRec.Validate(License, CLE.License);
        NewGJLine_lRec.Validate("Charge Payment Type", SalonRepubliSetup_lRec."RETURNED PAYMENT FEE"); // RETURNED PAYMENT FEE SRSETUP
        NewGJLine_lRec.Insert(true);
        TempGJLineRec_lRec.Init();
        TempGJLineRec_lRec.TransferFields(NewGJLine_lRec);
        TempGJLineRec_lRec.Insert();
        if not SICU.CheckSkipMessageGenJnl() then begin//SRBC-342
            if GuiAllowed then
                Message(Lbl_3);
        end;//SRBC-342

        if SalonRepubliSetup_lRec."Auto Post Return Fee" then begin
            if TempGJLineRec_lRec.FindSet() then begin
                Commit();
                //SRBC-388 Start
                Clear(GenJnlBatch);
                if GenJnlBatch.Get(NewGJLine_lRec."Journal Template Name", NewGJLine_lRec."Journal Batch Name") then begin
                    if GenJnlBatch."Skip Error lines" then
                        GenJnlBatchPostErrorHandling.PostGenJnlBatch(NewGJLine_lRec, IsHandled, GenJnlPostBatch)
                    else
                        if not GenJnlPostBatch_lCdu.Run(NewGJLine_lRec) then
                            if GuiAllowed then
                                Message(GetLastErrorText());
                end;
                //SRBC-388 End
            end;
        end;
    end;
    //SRBC-217 End

    //SRBC-225
    local procedure AutoCreateGJLineByCheckNSFIfDepositedTrue(var CLE: Record "Cust. Ledger Entry")
    var
        SalonRepubliSetup_lRec: Record "Salon Republic Setup";
        NewGJLine_lRec: Record "Gen. Journal Line";
        GJLineRec_lRec: Record "Gen. Journal Line";
        TempGJLineRec_lRec: Record "Gen. Journal Line" temporary;
        LineNo_lInt: Integer;
        CLE_lRec: Record "Cust. Ledger Entry";
        //Start - AM - BC26 - 12092025 - Codeunit 'NoSeriesManagement' is marked for removal.
        // NoSeriesMgt_lCdu: Codeunit NoSeriesManagement;
        NoSeries_lCdu: Codeunit "No. Series";
        //End - AM - BC26 - 12092025
        GenJnlBatch_lRec: Record "Gen. Journal Batch";
        NextDocNo_lCod: Code[20];
        CustNo_lCod: Code[20];
        BalAccNo_lCod: Code[20];
        Customer_lRec: Record Customer;
        GenJnlPostBatch_lCdu: Codeunit "Gen. Jnl.-Post Batch";

        Lbl_1: Label 'Check NSF for ';
        Lbl_2: Label 'Returned Payment Fee ';
        Lbl_3: Label 'Sales Journal Line is Created';
        GenJnlBatchPostErrorHandling: Codeunit "Gen Batch Post Error Handling";//SRBC-388
        IsHandled: Boolean;//SRBC-388
        GenJnlBatch: Record "Gen. Journal Batch";//SRBC-388
        GenJnlPostBatch: Codeunit "Gen. Jnl.-Post Batch";//SRBC-388
    begin
        SalonRepubliSetup_lRec.Get();
        SalonRepubliSetup_lRec.TestField("Undeposited Check Template");
        SalonRepubliSetup_lRec.TestField("Undeposited Check Batch");

        CLE.CalcFields(Amount);
        GJLineRec_lRec.Reset();
        GJLineRec_lRec.SetRange("Journal Template Name", SalonRepubliSetup_lRec."Undeposited Check Template");
        GJLineRec_lRec.SetRange("Journal Batch Name", SalonRepubliSetup_lRec."Undeposited Check Batch");
        if GJLineRec_lRec.FindLast() then
            LineNo_lInt := GJLineRec_lRec."Line No." + 10000
        else
            LineNo_lInt := 10000;

        if GenJnlBatch_lRec.Get(SalonRepubliSetup_lRec."Undeposited Check Template", SalonRepubliSetup_lRec."Undeposited Check Batch") then;
        //Start - AM - BC26 - 12092025 Method 'GetNextNo' is marked for removal.
        // NextDocNo_lCod := NoSeriesMgt_lCdu.GetNextNo(GenJnlBatch_lRec."No. Series", Today, false);
        NextDocNo_lCod := NoSeries_lCdu.GetNextNo(GenJnlBatch_lRec."No. Series", Today);
        //End - AM - BC26 - 12092025

        NewGJLine_lRec.Init();
        NewGJLine_lRec.Validate("Journal Template Name", SalonRepubliSetup_lRec."Undeposited Check Template");
        NewGJLine_lRec.Validate("Journal Batch Name", SalonRepubliSetup_lRec."Undeposited Check Batch");
        NewGJLine_lRec.Validate("Line No.", LineNo_lInt);
        NewGJLine_lRec.Validate("Posting Date", WorkDate());
        NewGJLine_lRec.Validate("Document Type", NewGJLine_lRec."Document Type"::Payment);
        NewGJLine_lRec.Validate("Document No.", NextDocNo_lCod);
        NewGJLine_lRec.Validate("Account Type", NewGJLine_lRec."Account Type"::"G/L Account");
        NewGJLine_lRec.Validate("Account No.", SalonRepubliSetup_lRec."Undeposited GL Account");
        NewGJLine_lRec.Validate(Sr_Description, (Lbl_1 + CLE."External Document No."));  //SRBC-210
        NewGJLine_lRec.Validate(Amount, Abs(CLE.Amount));
        NewGJLine_lRec.Validate("Bal. Account Type", NewGJLine_lRec."Bal. Account Type"::"Bank Account");
        NewGJLine_lRec.Validate("Bal. Account No.", SalonRepubliSetup_lRec."Undeposited Bank Account");
        NewGJLine_lRec.Validate("External Document No.", CLE."External Document No.");
        NewGJLine_lRec.Validate("Charge Payment Type", CLE."Charge/Payment Type");
        NewGJLine_lRec.Validate("Shortcut Dimension 1 Code", CLE."Global Dimension 1 Code");
        NewGJLine_lRec.Validate("Shortcut Dimension 2 Code", CLE."Global Dimension 2 Code");
        NewGJLine_lRec.Insert(true);
        TempGJLineRec_lRec.Init();
        TempGJLineRec_lRec.TransferFields(NewGJLine_lRec);
        TempGJLineRec_lRec.Insert();
        if GuiAllowed then
            Message(Lbl_3);
        if SalonRepubliSetup_lRec."Auto Post Return Fee" then begin
            if TempGJLineRec_lRec.FindSet() then begin
                Commit();
                //SRBC-388 Start
                Clear(GenJnlBatch);
                if GenJnlBatch.Get(NewGJLine_lRec."Journal Template Name", NewGJLine_lRec."Journal Batch Name") then begin
                    if GenJnlBatch."Skip Error lines" then
                        GenJnlBatchPostErrorHandling.PostGenJnlBatch(NewGJLine_lRec, IsHandled, GenJnlPostBatch)
                    else
                        if not GenJnlPostBatch_lCdu.Run(NewGJLine_lRec) then
                            if GuiAllowed then
                                Message(GetLastErrorText());
                end;
                //SRBC-388 End
            end;
        end;
    end;
    //SRBC-225
    //SRBC-301 03042025 Start
    [EventSubscriber(ObjectType::Table, Database::"Reversal Entry", OnBeforeCheckPostingDate, '', false, false)]
    local procedure "Reversal Entry_OnBeforeCheckPostingDate"(PostingDate: Date; Caption: Text[50]; EntryNo: Integer; var IsHandled: Boolean; var ReversalEntry: Record "Reversal Entry"; var MaxPostingDate: Date)
    begin
        //SRBC-445 Start
        if SICU.CheckCLEPostingDate() then
            IsHandled := true;
        //SRBC-445 End
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Check Line", OnBeforeIsDateNotAllowed, '', false, false)]
    local procedure "Gen. Jnl.-Check Line_OnBeforeIsDateNotAllowed"(PostingDate: Date; SetupRecordID: RecordId; GenJnlBatch: Record "Gen. Journal Batch"; var DateIsNotAllowed: Boolean; var IsHandled: Boolean)
    var
        GLSetup: Record "General Ledger Setup";//SRBC-445 
    begin
        //SRBC-445 Start
        if SICU.CheckCLEPostingDate() then
            IsHandled := true;
        //SRBC-445 End
    end;

    //SRBC-301 03042025 End
}