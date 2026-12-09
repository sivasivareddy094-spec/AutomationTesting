codeunit 50006 "Auto Apply Entries"
{
    var
        TempApplyingCustLedgEntry: Record "Cust. Ledger Entry" temporary;
        GenJnlLine: Record "Gen. Journal Line";
        OrigCustLedgEntry: Record "Cust. Ledger Entry";
        GenJnlApply: Codeunit "Gen. Jnl.-Apply";
        CustEntrySetApplID: Codeunit "Cust. Entry-SetAppl.ID";
        CalcType: Enum "Customer Apply Calculation Type";
        ApplnCurrencyCode: Code[10];
        GLSetup: Record "General Ledger Setup";
        Currency: Record Currency;
        CurrExchRate: Record "Currency Exchange Rate";
        PaymentToleranceMgt: Codeunit "Payment Tolerance Management";
        AccNo: Code[20];
        CurrencyCode2: Code[10];
        EntrySelected: Boolean;
        AccType: Enum "Gen. Journal Account Type";

        Text000: Label 'You must specify %1 or %2.';
        ConfirmChangeQst: Label 'CurrencyCode in the %1 will be changed from %2 to %3.\Do you wish to continue?', Comment = '%1 = Table Name, %2 and %3 = Currency Code';
        UpdateInterruptedErr: Label 'The update has been interrupted to respect the warning.';
        Text005: Label 'The %1 or %2 must be Customer or Vendor.';
        Text006: Label 'All entries in one application must be in the same currency.';
        Text007: Label 'All entries in one application must be in the same currency or one or more of the EMU currencies. ';
        EarlierPostingDateErr: Label 'You cannot apply and post an entry to an entry with an earlier posting date. Instead, post the document of type %1 with the number %2 and then apply it to the document of type %3 with the number %4.', Comment = '%1 = Applying document type, %2 = Applying document number, %3 = Entry document type, %4 = Entry document number';

        GenJnlLineApply: Boolean;
        AppliedAmount: Decimal;
        ApplyingAmount: Decimal;
        ApplnDate: Date;
        ApplnType: Enum "Customer Apply-to Type";
        PmtDiscAmount: Decimal;
        DifferentCurrenciesInAppln: Boolean;
        GenJnlLine2: Record "Gen. Journal Line";
        AppliedCustLedgEntry: Record "Cust. Ledger Entry";
        AmountRoundingPrecision: Decimal;
        CustLedgEntry: Record "Cust. Ledger Entry";
        ApplnRoundingPrecision: Decimal;
        ApplnRounding: Decimal;
        CustomAppliesToID: Code[50];
        TimesSetCustomAppliesToID: Integer;
        GenJnlManagement: Codeunit GenJnlManagement;
        AccName: Text[100];
        BalAccName: Text[100];
        OrigGenJnlLine: Record "Gen. Journal Line";

        EntryNo: Integer;
        Amount: Decimal;
        SingleInstanceCU: Codeunit "SL Single Instance Codeunit";
        CLEPipe: Text;
    /// <summary>
    /// ApplyEntryForNewPaymentTEST.
    /// </summary>
    /// <param name="GenJnlLine_vRec">VAR Record "Gen. Journal Line".</param>
    procedure ApplyEntryForNewPaymentTEST(var GenJnlLine_vRec: Record "Gen. Journal Line")
    //Edit Payment - Delete Payment
    var
        EntrySelected: Boolean;
        TempCustLedgEntry: Record "Cust. Ledger Entry" temporary;
        AppliedAmount: Decimal;
        CustomAppliesToId: Code[50];
        AccNo: Code[20];
        AccType: Enum "Gen. Journal Account Type";
        IsHandled: Boolean;
    begin
        OrigGenJnlLine.copy(GenJnlLine_vRec);
        GenJnlLine.COPY(GenJnlLine_vRec);
        GetCurrency(GenJnlLine);//
        IF GenJnlLine."Bal. Account Type" IN
           [GenJnlLine."Bal. Account Type"::Customer, GenJnlLine."Bal. Account Type"::Vendor, GenJnlLine."Bal. Account Type"::Employee]
        THEN BEGIN
            AccType := GenJnlLine."Bal. Account Type";
            AccNo := GenJnlLine."Bal. Account No.";
        END ELSE BEGIN
            AccType := GenJnlLine."Account Type";
            AccNo := GenJnlLine."Account No.";
        END;
        EntrySelected := SelectCustLedgEntry(GenJnlLine, CustomAppliesToId);
        // IF NOT EntrySelected THEN
        //     EXIT;

        OrigCustLedgEntry.RESET;
        OrigCustLedgEntry.SETCURRENTKEY("Customer No.", Open, Positive);
        OrigCustLedgEntry.SETRANGE("Customer No.", AccNo);
        OrigCustLedgEntry.SETRANGE(Open, TRUE);
        OrigCustLedgEntry.SETRANGE("Applies-to ID", GenJnlLine."Applies-to ID");
        IF OrigCustLedgEntry.FIND('-') THEN BEGIN
            CurrencyCode2 := OrigCustLedgEntry."Currency Code";
            IF GenJnlLine.Amount = 0 THEN BEGIN
                REPEAT
                    PaymentToleranceMgt.DelPmtTolApllnDocNo(GenJnlLine, OrigCustLedgEntry."Document No.");
                    CheckAgainstApplnCurrency(CurrencyCode2, OrigCustLedgEntry."Currency Code", AccType::Customer, TRUE);
                    UpdateCustLedgEntry(OrigCustLedgEntry);
                    IsHandled := FALSE;
                    IF NOT IsHandled THEN
                        IF PaymentToleranceMgt.CheckCalcPmtDiscGenJnlCust(GenJnlLine, OrigCustLedgEntry, 0, FALSE) AND
                           (ABS(OrigCustLedgEntry."Amount to Apply") >=
                            ABS(OrigCustLedgEntry."Remaining Amount" - OrigCustLedgEntry."Remaining Pmt. Disc. Possible"))
                        THEN
                            GenJnlLine.Amount := GenJnlLine.Amount - (OrigCustLedgEntry."Amount to Apply" - OrigCustLedgEntry."Remaining Pmt. Disc. Possible")
                        ELSE
                            GenJnlLine.Amount := GenJnlLine.Amount - OrigCustLedgEntry."Amount to Apply";
                UNTIL OrigCustLedgEntry.NEXT = 0;
                IF (GenJnlLine."Bal. Account Type" = GenJnlLine."Bal. Account Type"::Customer) OR (GenJnlLine."Bal. Account Type" = GenJnlLine."Bal. Account Type"::Vendor) THEN
                    GenJnlLine.Amount := -GenJnlLine.Amount;
                GenJnlLine.VALIDATE(Amount);
            END ELSE
                REPEAT
                    CheckAgainstApplnCurrency(CurrencyCode2, OrigCustLedgEntry."Currency Code", AccType::Customer, TRUE);
                UNTIL OrigCustLedgEntry.NEXT = 0;
            IF GenJnlLine."Currency Code" <> CurrencyCode2 THEN
                IF GenJnlLine.Amount = 0 THEN BEGIN
                    ConfirmCurrencyUpdate(GenJnlLine, OrigCustLedgEntry."Currency Code");
                    GenJnlLine."Currency Code" := OrigCustLedgEntry."Currency Code"
                END ELSE
                    CheckAgainstApplnCurrency(GenJnlLine."Currency Code", OrigCustLedgEntry."Currency Code", AccType::Customer, TRUE);
            // GenJnlLine."Applies-to Doc. Type" := 0; //AM for remove Yellow mark
            GenJnlLine."Applies-to Doc. Type" := GenJnlLine."Applies-to Doc. Type"::" ";
            GenJnlLine."Applies-to Doc. No." := '';
        END ELSE
            GenJnlLine."Applies-to ID" := '';

        GenJnlLine.SetJournalLineFieldsFromApplication;

        IF GenJnlLine.MODIFY THEN;
        IF GenJnlLine.Amount <> 0 THEN
            IF NOT PaymentToleranceMgt.PmtTolGenJnl(GenJnlLine) THEN
                EXIT;
        // CODEUNIT.RUN(CODEUNIT::"Gen. Jnl.-Apply", GenJnlLine);

        // GenJnlManagement.GetAccounts(GenJnlLine, AccName, BalAccName);
        // UpdateBalance();
        // If OrigCustLedgEntry.FindSet() then
        //     repeat
        //         OrigCustLedgEntry.Validate("Applies-to ID", GenJnlLine."Document No.");
        //         OrigCustLedgEntry.Validate("Amount to Apply", EntryAmt);
        //         CODEUNIT.RUN(CODEUNIT::"Cust. Entry-Edit", OrigCustLedgEntry);
        //     // IF OrigCustLedgEntry."Applies-to ID" <> xRec."Applies-to ID" THEN
        //     //     CalcApplnAmount;
        //     until OrigCustLedgEntry.Next() = 0;
    end;

    local procedure UpdateBalance()
    var
        IsHandled: Boolean;
        Balance: Decimal;
        TotalBalance: Decimal;
        ShowBalance: Boolean;
        ShowTotalBalance: Boolean;
    begin
        IsHandled := false;
        if not IsHandled then
            GenJnlManagement.CalcBalance(
              GenJnlLine, OrigGenJnlLine, Balance, TotalBalance, ShowBalance, ShowTotalBalance);
        // BalanceVisible := ShowBalance;
        // TotalBalanceVisible := ShowTotalBalance;
        // if ShowTotalBalance then
        //     NumberOfRecords := Rec.Count();
        // OnAfterUpdateBalance(Rec, xRec, Balance, TotalBalance);
    end;

    local procedure SelectCustLedgEntry(var GenJnlLine: Record "Gen. Journal Line"; var CustomAppliesToId: Code[50]) Selected: Boolean
    var
        CustLedgEntry: Record "Cust. Ledger Entry";
        ApplyCustEntries: Page "Apply Customer Entries";
        IsHandled: Boolean;
    begin
        CLEPipe := '';
        IsHandled := false;
        if IsHandled then
            exit(Selected);
        CLEPipe := SingleInstanceCU.GetPipe();
        if CLEPipe = '' then
            exit;
        // OrigCustLedgEntry.SetCurrentKey("Customer No.", Open, Positive);
        // OrigCustLedgEntry.SetRange("Customer No.", AccNo);
        // OrigCustLedgEntry.SetRange(Open, true);
        //OrigCustLedgEntry.SetFilter("Entry No.", '%1|%2', 12121, 12133);
        OrigCustLedgEntry.SetFilter("Entry No.", CLEPipe);
        if GenJnlLine."Applies-to ID" = '' then
            GenJnlLine."Applies-to ID" := GenJnlLine."Document No.";
        if GenJnlLine."Applies-to ID" = '' then
            Error(
              Text000,
              GenJnlLine.FieldCaption("Document No."), GenJnlLine.FieldCaption("Applies-to ID"));

        If OrigCustLedgEntry.IsEmpty then
            exit;

        GenJnlLineApply := true;
        if GenJnlLine."Account Type" = GenJnlLine."Account Type"::Customer then
            ApplyingAmount := GenJnlLine.Amount;
        if GenJnlLine."Bal. Account Type" = GenJnlLine."Bal. Account Type"::Customer then
            ApplyingAmount := -GenJnlLine.Amount;
        ApplnDate := GenJnlLine."Posting Date";
        ApplnCurrencyCode := GenJnlLine."Currency Code";
        CalcType := CalcType::"Gen. Jnl. Line";
        ApplnType := ApplnType::"Applies-to ID";

        OrigCustLedgEntry.FindSet();
        SetApplyingCustLedgEntryGenJnlLine(GenJnlLine);
        SetCustApplId(OrigCustLedgEntry, false);

        // If OrigCustLedgEntry.FindSet() then
        //     repeat
        //         CODEUNIT.RUN(CODEUNIT::"Cust. Entry-Edit", OrigCustLedgEntry);
        //     // IF OrigCustLedgEntry."Applies-to ID" <> xRec."Applies-to ID" THEN
        //     //     CalcApplnAmount;
        //     until OrigCustLedgEntry.Next() = 0;
        CustomAppliesToId := GetCustomAppliesToID();
        Clear(ApplyCustEntries);



    end;

    /// <summary>
    /// SetCustApplId.
    /// </summary>
    /// <param name="CustLedEntry_vRec">VAR Record "Cust. Ledger Entry".</param>
    /// <param name="CurrentRec">Boolean.</param>
    procedure SetCustApplId(var CustLedEntry_vRec: Record "Cust. Ledger Entry"; CurrentRec: Boolean)
    begin
        //CurrPage.SetSelectionFilter(CustLedgEntry);
        CustLedgEntry.Copy(CustLedEntry_vRec);
        CheckCustLedgEntry(CustLedgEntry);

        SetCustEntryApplID(CustLedgEntry, CurrentRec);

        CalcApplnAmount();
    end;

    local procedure SetCustEntryApplID(var CustLedEntry_vRec: Record "Cust. Ledger Entry"; CurrentRec: Boolean)
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        if IsHandled then
            exit;

        CustLedgEntry.Copy(CustLedEntry_vRec);
        CustEntrySetApplID.SetApplId(CustLedgEntry, TempApplyingCustLedgEntry, GetAppliesToID())

    end;

    internal procedure GetCustomAppliesToID(): Code[50]
    begin
        if TimesSetCustomAppliesToID <> 1 then
            exit('');
        exit(CustomAppliesToID);
    end;

    local procedure ConfirmCurrencyUpdate(GenJournalLine: Record "Gen. Journal Line"; CurrencyCode: Code[10])
    var
        ConfirmManagement: Codeunit "Confirm Management";
    begin
        if not ConfirmManagement.GetResponseOrDefault(
             StrSubstNo(
               ConfirmChangeQst, GenJournalLine.TableCaption(), GenJournalLine."Currency Code",
               CurrencyCode), true)
        then
            Error(UpdateInterruptedErr);
    end;

    local procedure UpdateCustLedgEntry(var CustLedgEntry: Record "Cust. Ledger Entry")
    begin
        OrigCustLedgEntry.CalcFields("Remaining Amount");
        OrigCustLedgEntry."Remaining Amount" :=
          CurrExchRate.ExchangeAmount(
            OrigCustLedgEntry."Remaining Amount", OrigCustLedgEntry."Currency Code", GenJnlLine."Currency Code", GenJnlLine."Posting Date");
        OrigCustLedgEntry."Remaining Amount" :=
          Round(OrigCustLedgEntry."Remaining Amount", Currency."Amount Rounding Precision");
        OrigCustLedgEntry."Remaining Pmt. Disc. Possible" :=
          CurrExchRate.ExchangeAmount(
            OrigCustLedgEntry."Remaining Pmt. Disc. Possible", OrigCustLedgEntry."Currency Code", GenJnlLine."Currency Code", GenJnlLine."Posting Date");
        OrigCustLedgEntry."Remaining Pmt. Disc. Possible" :=
          Round(OrigCustLedgEntry."Remaining Pmt. Disc. Possible", Currency."Amount Rounding Precision");
        OrigCustLedgEntry."Amount to Apply" :=
          CurrExchRate.ExchangeAmount(
            OrigCustLedgEntry."Amount to Apply", OrigCustLedgEntry."Currency Code", GenJnlLine."Currency Code", GenJnlLine."Posting Date");
        OrigCustLedgEntry."Amount to Apply" :=
          Round(OrigCustLedgEntry."Amount to Apply", Currency."Amount Rounding Precision");
    end;

    //end;
    local procedure SetApplyingCustLedgEntryGenJnlLine(var GenJlines: Record "Gen. Journal Line")
    var
        Customer: Record Customer;
    begin
        TempApplyingCustLedgEntry."Entry No." := 1;
        TempApplyingCustLedgEntry."Posting Date" := GenJnlLine."Posting Date";
        TempApplyingCustLedgEntry."Document Type" := GenJnlLine."Document Type";
        TempApplyingCustLedgEntry."Document No." := GenJnlLine."Document No.";
        if GenJnlLine."Bal. Account Type" = GenJnlLine."Account Type"::Customer then begin
            TempApplyingCustLedgEntry."Customer No." := GenJnlLine."Bal. Account No.";
            Customer.Get(TempApplyingCustLedgEntry."Customer No.");
            TempApplyingCustLedgEntry.Description := Customer.Name;
        end else begin
            TempApplyingCustLedgEntry."Customer No." := GenJnlLine."Account No.";
            TempApplyingCustLedgEntry.Description := GenJnlLine.Description;
        end;
        TempApplyingCustLedgEntry."Currency Code" := GenJnlLine."Currency Code";
        TempApplyingCustLedgEntry.Amount := GenJnlLine.Amount;
        TempApplyingCustLedgEntry."Remaining Amount" := GenJnlLine.Amount;
    end;

    /// <summary>
    /// CheckCustLedgEntry.
    /// </summary>
    /// <param name="CustLedgerEntry">VAR Record "Cust. Ledger Entry".</param>
    procedure CheckCustLedgEntry(var CustLedgerEntry: Record "Cust. Ledger Entry")
    var
        RaiseError: Boolean;
    begin
        if CustLedgerEntry.FindSet() then
            repeat
                if CalcType = CalcType::"Gen. Jnl. Line" then begin
                    RaiseError := TempApplyingCustLedgEntry."Posting Date" < CustLedgerEntry."Posting Date";
                    if RaiseError then
                        Error(
                            EarlierPostingDateErr, TempApplyingCustLedgEntry."Document Type", TempApplyingCustLedgEntry."Document No.",
                            CustLedgerEntry."Document Type", CustLedgerEntry."Document No.");

                end;


                if TempApplyingCustLedgEntry."Entry No." <> 0 then begin
                    GenJnlApply.CheckAgainstApplnCurrency(
                        ApplnCurrencyCode, CustLedgerEntry."Currency Code", GenJnlLine."Account Type"::Customer, true);
                end;
            until CustLedgerEntry.Next() = 0;
    end;

    local procedure SetCustEntryApplyID(var CustLEntry: Record "Cust. Ledger Entry"; GJlines: Record "Gen. Journal Line")
    var
        myInt: Integer;
    begin
        // OrigCustLedgEntry.Copy(CustLEntry);
        // OrigCustLedgEntry.SetRecFilter();
        CustEntrySetApplID.SetApplId(CustLedgEntry, TempApplyingCustLedgEntry, GJlines."Document No.");
    end;

    local procedure GetAppliesToID() AppliesToID: Code[50]
    begin
        case CalcType of
            CalcType::"Gen. Jnl. Line":
                AppliesToID := GenJnlLine."Applies-to ID";
        // CalcType::"Sales Header":
        //     AppliesToID := SalesHeader."Applies-to ID";
        // CalcType::"Service Header":
        //     AppliesToID := ServHeader."Applies-to ID";
        end;
    end;

    local procedure GetCurrency(GenJnlLine: Record "Gen. Journal Line")
    begin
        // WITH GenJnlLine DO // // Commented out to avoid AL compiler warning — 'WITH' is deprecated and not recommended for future compatibility.
        // Replaced with fully qualified field access: GenJnlLine."Currency Code", etc
        IF GenJnlLine."Currency Code" = '' THEN
            Currency.InitRoundingPrecision()
        ELSE BEGIN
            Currency.GET(GenJnlLine."Currency Code");
            Currency.TESTFIELD("Amount Rounding Precision");
        END;
    end;

    /// <summary>
    /// CheckAgainstApplnCurrency.
    /// </summary>
    /// <param name="ApplnCurrencyCode">Code[10].</param>
    /// <param name="CompareCurrencyCode">Code[10].</param>
    /// <param name="AccType">Enum "Gen. Journal Account Type".</param>
    /// <param name="Message">Boolean.</param>
    /// <returns>Return value of type Boolean.</returns>
    procedure CheckAgainstApplnCurrency(ApplnCurrencyCode: Code[10]; CompareCurrencyCode: Code[10]; AccType: Enum "Gen. Journal Account Type"; Message: Boolean): Boolean
    var
        Currency: Record Currency;
        Currency2: Record Currency;
        SalesSetup: Record "Sales & Receivables Setup";
        PurchSetup: Record "Purchases & Payables Setup";
        CurrencyAppln: Option No,EMU,All;
    begin
        if ApplnCurrencyCode = CompareCurrencyCode then
            exit(true);

        case AccType of
            AccType::Customer:
                begin
                    SalesSetup.Get();
                    CurrencyAppln := SalesSetup."Appln. between Currencies";
                    case CurrencyAppln of
                        CurrencyAppln::No:
                            if ApplnCurrencyCode <> CompareCurrencyCode then
                                if Message then
                                    Error(Text006)
                                else
                                    exit(false);
                        CurrencyAppln::EMU:
                            begin
                                GLSetup.Get();
                                if not Currency.Get(ApplnCurrencyCode) then
                                    Currency."EMU Currency" := GLSetup."EMU Currency";
                                if not Currency2.Get(CompareCurrencyCode) then
                                    Currency2."EMU Currency" := GLSetup."EMU Currency";
                                if not Currency."EMU Currency" or not Currency2."EMU Currency" then
                                    if Message then
                                        Error(Text007)
                                    else
                                        exit(false);
                            end;
                    end;
                end;
            AccType::Vendor:
                begin
                    PurchSetup.Get();
                    CurrencyAppln := PurchSetup."Appln. between Currencies";
                    case CurrencyAppln of
                        CurrencyAppln::No:
                            if ApplnCurrencyCode <> CompareCurrencyCode then
                                if Message then
                                    Error(Text006)
                                else
                                    exit(false);
                        CurrencyAppln::EMU:
                            begin
                                GLSetup.Get();
                                if not Currency.Get(ApplnCurrencyCode) then
                                    Currency."EMU Currency" := GLSetup."EMU Currency";
                                if not Currency2.Get(CompareCurrencyCode) then
                                    Currency2."EMU Currency" := GLSetup."EMU Currency";
                                if not Currency."EMU Currency" or not Currency2."EMU Currency" then
                                    if Message then
                                        Error(Text007)
                                    else
                                        exit(false);
                            end;
                    end;
                end;
        end;

        exit(true);
    end;

    procedure CalcApplnAmount()
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;

        if not IsHandled then begin
            AppliedAmount := 0;
            PmtDiscAmount := 0;
            DifferentCurrenciesInAppln := false;

            case CalcType of
                CalcType::"Gen. Jnl. Line":
                    begin
                        FindAmountRounding();
                        if GenJnlLine."Bal. Account Type" = GenJnlLine."Bal. Account Type"::Customer then
                            CODEUNIT.Run(CODEUNIT::"Exchange Acc. G/L Journal Line", GenJnlLine);

                        case ApplnType of
                            ApplnType::"Applies-to ID":
                                begin
                                    GenJnlLine2 := GenJnlLine;
                                    AppliedCustLedgEntry.SetCurrentKey("Customer No.", Open, Positive);
                                    AppliedCustLedgEntry.SetRange("Customer No.", GenJnlLine."Account No.");
                                    AppliedCustLedgEntry.SetRange(Open, true);
                                    AppliedCustLedgEntry.SetRange("Applies-to ID", GenJnlLine."Applies-to ID");

                                    HandleChosenEntries(
                                        CalcType::"Gen. Jnl. Line", GenJnlLine2.Amount, GenJnlLine2."Currency Code", GenJnlLine2."Posting Date");
                                end;
                        end;
                    end;
            end;
        end;
    end;

    /// <summary>
    /// FindAmountRounding.
    /// </summary>
    procedure FindAmountRounding()
    begin
        if ApplnCurrencyCode = '' then begin
            Currency.Init();
            Currency.Code := '';
            Currency.InitRoundingPrecision();
        end else
            if ApplnCurrencyCode <> Currency.Code then
                Currency.Get(ApplnCurrencyCode);

        AmountRoundingPrecision := Currency."Amount Rounding Precision";
    end;

    /// <summary>
    /// HandleChosenEntries.
    /// </summary>
    /// <param name="Type">Enum "Customer Apply Calculation Type".</param>
    /// <param name="CurrentAmount">Decimal.</param>
    /// <param name="CurrencyCode">Code[10].</param>
    /// <param name="PostingDate">Date.</param>
    procedure HandleChosenEntries(Type: Enum "Customer Apply Calculation Type"; CurrentAmount: Decimal; CurrencyCode: Code[10]; PostingDate: Date)
    var
        TempAppliedCustLedgEntry: Record "Cust. Ledger Entry" temporary;
        PossiblePmtDisc: Decimal;
        OldPmtDisc: Decimal;
        CorrectionAmount: Decimal;
        RemainingAmountExclDiscounts: Decimal;
        CanUseDisc: Boolean;
        FromZeroGenJnl: Boolean;
        IsHandled: Boolean;
    begin
        IsHandled := false;
        if IsHandled then
            exit;

        if not AppliedCustLedgEntry.FindSet(false) then
            exit;

        repeat
            TempAppliedCustLedgEntry := AppliedCustLedgEntry;
            TempAppliedCustLedgEntry.Insert();
        until AppliedCustLedgEntry.Next() = 0;

        FromZeroGenJnl := (CurrentAmount = 0) and (Type = Type::"Gen. Jnl. Line");

        repeat
            if not FromZeroGenJnl then
                TempAppliedCustLedgEntry.SetRange(Positive, CurrentAmount < 0);
            if TempAppliedCustLedgEntry.FindFirst() then begin
                ExchangeLedgerEntryAmounts(Type, CurrencyCode, TempAppliedCustLedgEntry, PostingDate);

                case Type of
                    Type::Direct:
                        CanUseDisc := PaymentToleranceMgt.CheckCalcPmtDiscCust(CustLedgEntry, TempAppliedCustLedgEntry, 0, false, false);
                    Type::"Gen. Jnl. Line":
                        CanUseDisc := PaymentToleranceMgt.CheckCalcPmtDiscGenJnlCust(GenJnlLine2, TempAppliedCustLedgEntry, 0, false)
                    else
                        CanUseDisc := false;
                end;

                if CanUseDisc and
                   (Abs(TempAppliedCustLedgEntry."Amount to Apply") >=
                    Abs(TempAppliedCustLedgEntry."Remaining Amount" - TempAppliedCustLedgEntry.GetRemainingPmtDiscPossible(PostingDate)))
                then
                    if Abs(CurrentAmount) >
                       Abs(TempAppliedCustLedgEntry."Remaining Amount" - TempAppliedCustLedgEntry.GetRemainingPmtDiscPossible(PostingDate))
                    then begin
                        PmtDiscAmount += TempAppliedCustLedgEntry.GetRemainingPmtDiscPossible(PostingDate);
                        CurrentAmount += TempAppliedCustLedgEntry."Remaining Amount" - TempAppliedCustLedgEntry.GetRemainingPmtDiscPossible(PostingDate);
                    end else
                        if Abs(CurrentAmount) =
                           Abs(TempAppliedCustLedgEntry."Remaining Amount" - TempAppliedCustLedgEntry.GetRemainingPmtDiscPossible(PostingDate))
                        then begin
                            PmtDiscAmount += TempAppliedCustLedgEntry.GetRemainingPmtDiscPossible(PostingDate);
                            CurrentAmount +=
                              TempAppliedCustLedgEntry."Remaining Amount" - TempAppliedCustLedgEntry.GetRemainingPmtDiscPossible(PostingDate);
                            AppliedAmount += CorrectionAmount;
                        end else
                            if FromZeroGenJnl then begin
                                PmtDiscAmount += TempAppliedCustLedgEntry.GetRemainingPmtDiscPossible(PostingDate);
                                CurrentAmount +=
                                  TempAppliedCustLedgEntry."Remaining Amount" - TempAppliedCustLedgEntry.GetRemainingPmtDiscPossible(PostingDate);
                            end else begin
                                PossiblePmtDisc := TempAppliedCustLedgEntry.GetRemainingPmtDiscPossible(PostingDate);
                                RemainingAmountExclDiscounts :=
                                  TempAppliedCustLedgEntry."Remaining Amount" - PossiblePmtDisc - TempAppliedCustLedgEntry."Max. Payment Tolerance";
                                if Abs(CurrentAmount) + Abs(CalcOppositeEntriesAmount(TempAppliedCustLedgEntry)) >=
                                   Abs(RemainingAmountExclDiscounts)
                                then begin
                                    PmtDiscAmount += PossiblePmtDisc;
                                    AppliedAmount += CorrectionAmount;
                                end;
                                CurrentAmount +=
                                  TempAppliedCustLedgEntry."Remaining Amount" - TempAppliedCustLedgEntry.GetRemainingPmtDiscPossible(PostingDate);
                            end
                else begin
                    if ((CurrentAmount + TempAppliedCustLedgEntry."Amount to Apply") * CurrentAmount) <= 0 then
                        AppliedAmount += CorrectionAmount;
                    CurrentAmount += TempAppliedCustLedgEntry."Amount to Apply";
                end;
            end else begin
                TempAppliedCustLedgEntry.SetRange(Positive);
                TempAppliedCustLedgEntry.FindFirst();
                ExchangeLedgerEntryAmounts(Type, CurrencyCode, TempAppliedCustLedgEntry, PostingDate);
            end;

            if OldPmtDisc <> PmtDiscAmount then
                AppliedAmount += TempAppliedCustLedgEntry."Remaining Amount"
            else
                AppliedAmount += TempAppliedCustLedgEntry."Amount to Apply";
            OldPmtDisc := PmtDiscAmount;

            if PossiblePmtDisc <> 0 then
                CorrectionAmount := TempAppliedCustLedgEntry."Remaining Amount" - TempAppliedCustLedgEntry."Amount to Apply"
            else
                CorrectionAmount := 0;

            if not DifferentCurrenciesInAppln then
                DifferentCurrenciesInAppln := ApplnCurrencyCode <> TempAppliedCustLedgEntry."Currency Code";

            TempAppliedCustLedgEntry.Delete();
            TempAppliedCustLedgEntry.SetRange(Positive);

        until not TempAppliedCustLedgEntry.FindFirst();
        CheckRounding();
    end;

    /// <summary>
    /// CheckRounding.
    /// </summary>
    procedure CheckRounding()
    var
        IsHandled: Boolean;
    begin
        IsHandled := false;
        if IsHandled then
            exit;

        ApplnRounding := 0;

        case CalcType of
            CalcType::"Sales Header", CalcType::"Service Header":
                exit;
            CalcType::"Gen. Jnl. Line":
                if (GenJnlLine."Document Type" <> GenJnlLine."Document Type"::Payment) and
                   (GenJnlLine."Document Type" <> GenJnlLine."Document Type"::Refund)
                then
                    exit;
        end;

        if ApplnCurrencyCode = '' then
            ApplnRoundingPrecision := GLSetup."Appln. Rounding Precision"
        else begin
            if ApplnCurrencyCode <> GenJnlLine."Currency Code" then
                Currency.Get(ApplnCurrencyCode);
            ApplnRoundingPrecision := Currency."Appln. Rounding Precision";
        end;

        if (Abs((AppliedAmount - PmtDiscAmount) + ApplyingAmount) <= ApplnRoundingPrecision) and DifferentCurrenciesInAppln then
            ApplnRounding := -((AppliedAmount - PmtDiscAmount) + ApplyingAmount);
    end;
    /// <summary>
    /// ExchangeLedgerEntryAmounts.
    /// </summary>
    /// <param name="Type">Enum "Customer Apply Calculation Type".</param>
    /// <param name="CurrencyCode">Code[10].</param>
    /// <param name="CalcCustLedgEntry">VAR Record "Cust. Ledger Entry".</param>
    /// <param name="PostingDate">Date.</param>
    procedure ExchangeLedgerEntryAmounts(Type: Enum "Customer Apply Calculation Type"; CurrencyCode: Code[10]; var CalcCustLedgEntry: Record "Cust. Ledger Entry"; PostingDate: Date)
    var
        CalculateCurrency, IsHandled : Boolean;
    begin
        CalcCustLedgEntry.CalcFields("Remaining Amount");

        if Type = Type::Direct then
            CalculateCurrency := TempApplyingCustLedgEntry."Entry No." <> 0
        else
            CalculateCurrency := true;

        IsHandled := false;
        if IsHandled then
            exit;

        if (CurrencyCode <> CalcCustLedgEntry."Currency Code") and CalculateCurrency then begin
            CalcCustLedgEntry."Remaining Amount" :=
              CurrExchRate.ExchangeAmount(
                CalcCustLedgEntry."Remaining Amount", CalcCustLedgEntry."Currency Code", CurrencyCode, PostingDate);
            CalcCustLedgEntry."Remaining Pmt. Disc. Possible" :=
              CurrExchRate.ExchangeAmount(
                CalcCustLedgEntry."Remaining Pmt. Disc. Possible", CalcCustLedgEntry."Currency Code", CurrencyCode, PostingDate);
            CalcCustLedgEntry."Amount to Apply" :=
              CurrExchRate.ExchangeAmount(
                CalcCustLedgEntry."Amount to Apply", CalcCustLedgEntry."Currency Code", CurrencyCode, PostingDate);
        end;

    end;

    /// <summary>
    /// CalcOppositeEntriesAmount.
    /// </summary>
    /// <param name="TempAppliedCustLedgerEntry">Temporary VAR Record "Cust. Ledger Entry".</param>
    /// <returns>Return variable Result of type Decimal.</returns>
    procedure CalcOppositeEntriesAmount(var TempAppliedCustLedgerEntry: Record "Cust. Ledger Entry" temporary) Result: Decimal
    var
        SavedAppliedCustLedgerEntry: Record "Cust. Ledger Entry";
        CurrPosFilter: Text;
    begin
        CurrPosFilter := TempAppliedCustLedgerEntry.GetFilter(Positive);
        if CurrPosFilter <> '' then begin
            SavedAppliedCustLedgerEntry := TempAppliedCustLedgerEntry;
            TempAppliedCustLedgerEntry.SetRange(Positive, not TempAppliedCustLedgerEntry.Positive);
            if TempAppliedCustLedgerEntry.FindSet() then
                repeat
                    TempAppliedCustLedgerEntry.CalcFields("Remaining Amount");
                    Result += TempAppliedCustLedgerEntry."Remaining Amount";
                until TempAppliedCustLedgerEntry.Next() = 0;
            TempAppliedCustLedgerEntry.SetFilter(Positive, CurrPosFilter);
            TempAppliedCustLedgerEntry := SavedAppliedCustLedgerEntry;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Cust. Entry-SetAppl.ID", OnUpdateCustLedgerEntryOnBeforeCustLedgerEntryModify, '', false, false)]
    local procedure "Cust. Entry-SetAppl.ID_OnUpdateCustLedgerEntryOnBeforeCustLedgerEntryModify"(var CustLedgerEntry: Record "Cust. Ledger Entry"; var TempCustLedgerEntry: Record "Cust. Ledger Entry" temporary; ApplyingCustLedgerEntry: Record "Cust. Ledger Entry"; AppliesToID: Code[50])
    var
        AmountToApply: Decimal;
    begin
        AmountToApply := SingleInstanceCU.GetAmountToApply(CustLedgerEntry."Entry No.");
        if AmountToApply <> 0 then
            CustLedgerEntry."Amount to Apply" := AmountToApply;
    end;

    procedure RunHandleChosenEntriesForTest(
    var AppliedEntries: Record "Cust. Ledger Entry";
    ApplyingJournalLine: Record "Gen. Journal Line";
    var ResultAppliedAmount: Decimal;
    var ResultPmtDiscAmount: Decimal;
    var ResultDifferentCurrencies: Boolean)
    begin
        // Initialize global variables
        Clear(AppliedAmount);
        Clear(PmtDiscAmount);
        DifferentCurrenciesInAppln := false;

        // Initialize the calculation records
        AppliedCustLedgEntry.Copy(AppliedEntries);
        GenJnlLine2 := ApplyingJournalLine;
        GenJnlLine := ApplyingJournalLine;

        // Initialize calculation settings
        CalcType := CalcType::"Gen. Jnl. Line";
        ApplnCurrencyCode := ApplyingJournalLine."Currency Code";
        ApplyingAmount := ApplyingJournalLine.Amount;

        // Load setup
        GLSetup.Get();

        // Execute the actual procedure
        HandleChosenEntries(
            CalcType::"Gen. Jnl. Line",
            ApplyingJournalLine.Amount,
            ApplyingJournalLine."Currency Code",
            ApplyingJournalLine."Posting Date");

        // Return calculated results
        ResultAppliedAmount := AppliedAmount;
        ResultPmtDiscAmount := PmtDiscAmount;
        ResultDifferentCurrencies := DifferentCurrenciesInAppln;
    end;

}
