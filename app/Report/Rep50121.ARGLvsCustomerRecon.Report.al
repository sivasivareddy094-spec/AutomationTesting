//SRBC-548 - NU - 29102026 - GL vs Customer Reconciliation Report.
report 50121 "AR GL vs Customer Recon"
{
    // Compares the balance of the receivables (AR) G/L accounts with the customer ledger balance
    // at every month end and exports the result to Excel.
    //
    // Sheet 1 "Month End Recon"      : Month End | G/L Account | AR G/L Balance | Customer Ledger Balance | Difference | Status
    // Sheet 2 "Discrepancy Detail"   : only documents where the G/L amount and the customer ledger amount differ
    //
    // Receivables accounts are taken from the Customer Posting Groups (Receivables Account).
    // The customer side is assigned to a G/L account through the posting group stored on each
    // customer ledger entry, so customers that changed posting group are handled correctly.
    // Difference = G/L - Customer. Amounts are in local currency (LCY).
    //
    // Change the object IDs (50121) to ones in your extension's range.
    Caption = 'AR G/L vs Customer Balance Recon';
    ProcessingOnly = true;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    Permissions = tabledata "G/L Account" = r,
                  tabledata "G/L Entry" = r,
                  tabledata "Customer Posting Group" = r,
                  tabledata "Cust. Ledger Entry" = r,
                  tabledata "Detailed Cust. Ledg. Entry" = r;

    requestpage
    {
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(FromDateField; FromDate)
                    {
                        ApplicationArea = All;
                        Caption = 'From Date';
                        ToolTip = 'The month of this date is the first month end shown. Activity before the first day of that month is not itemised; it is shown as an opening difference.';
                    }
                    field(ToDateField; ToDate)
                    {
                        ApplicationArea = All;
                        Caption = 'To Date';
                        ToolTip = 'The month of this date is the last month end shown.';
                    }
                    field(AccountFilterField; AccountFilter)
                    {
                        ApplicationArea = All;
                        Caption = 'G/L Account Filter';
                        ToolTip = 'Optional. Limits the report to these receivables accounts, for example 12000|12010. Leave blank to use every Receivables Account in the Customer Posting Groups.';
                    }
                    field(OnlyDiffField; OnlyMonthsWithDifference)
                    {
                        ApplicationArea = All;
                        Caption = 'Show Only Months With a Difference';
                        ToolTip = 'Hides the month end rows on the first sheet where the G/L and the customer ledger agree.';
                    }
                }
            }
        }

        trigger OnOpenPage()
        begin
            if ToDate = 0D then
                ToDate := CalcDate('<-CM-1D>', WorkDate());
            if FromDate = 0D then
                FromDate := CalcDate('<-CY>', ToDate);
        end;
    }

    trigger OnPreReport()
    begin
        if (FromDate = 0D) or (ToDate = 0D) then
            Error(NoDatesErr);
        if FromDate > ToDate then
            Error(DateOrderErr);

        FirstMonthStart := CalcDate('<-CM>', FromDate);
        LastMonthEnd := CalcDate('<CM>', ToDate);

        LoadAccounts();
        LoadCustomerSide();
        LoadGLSide();
        ComputeDifferences();
        ExportToExcel();
    end;

    var
        TempBuf: Record "AR Recon Buffer" temporary;
        TempExcelBuf: Record "Excel Buffer" temporary;
        GroupAccount: Dictionary of [Code[20], Code[20]];
        SelectedAcc: Dictionary of [Code[20], Boolean];
        PostingGroupByEntry: Dictionary of [Integer, Code[20]];
        OpeningCust: Dictionary of [Code[20], Decimal];
        MonthMove: Dictionary of [Text, Decimal];
        AccountList: List of [Code[20]];
        AccountFilterTxt: Text;
        FromDate: Date;
        ToDate: Date;
        FirstMonthStart: Date;
        LastMonthEnd: Date;
        AccountFilter: Text[250];
        OnlyMonthsWithDifference: Boolean;
        NextEntryNo: Integer;
        NoDatesErr: Label 'Specify a From Date and a To Date.';
        DateOrderErr: Label 'The From Date cannot be after the To Date.';
        NoAccountsErr: Label 'No receivables accounts were found. Check the Receivables Account on the Customer Posting Groups and the G/L Account Filter.';

    local procedure LoadAccounts()
    var
        CustPostingGroup: Record "Customer Posting Group";
        GLAcc: Record "G/L Account";
        AllAr: Dictionary of [Code[20], Boolean];
    begin
        Clear(GroupAccount);
        Clear(SelectedAcc);
        Clear(AccountList);
        AccountFilterTxt := '';

        CustPostingGroup.SetLoadFields(Code, "Receivables Account");
        if CustPostingGroup.FindSet() then
            repeat
                if CustPostingGroup."Receivables Account" <> '' then begin
                    GroupAccount.Set(CustPostingGroup.Code, CustPostingGroup."Receivables Account");
                    AllAr.Set(CustPostingGroup."Receivables Account", true);
                end;
            until CustPostingGroup.Next() = 0;

        GLAcc.SetLoadFields("No.");
        if AccountFilter <> '' then
            GLAcc.SetFilter("No.", AccountFilter);
        if GLAcc.FindSet() then
            repeat
                if AllAr.ContainsKey(GLAcc."No.") then begin
                    AccountList.Add(GLAcc."No.");
                    SelectedAcc.Set(GLAcc."No.", true);
                    if AccountFilterTxt <> '' then
                        AccountFilterTxt += '|';
                    AccountFilterTxt += GLAcc."No.";
                end;
            until GLAcc.Next() = 0;

        if AccountList.Count() = 0 then
            Error(NoAccountsErr);
    end;

    local procedure LoadCustomerSide()
    var
        CustLedgEntry: Record "Cust. Ledger Entry";
        DetCust: Record "Detailed Cust. Ledg. Entry";
        PostingGroup: Code[20];
        Acc: Code[20];
        MonthEnd: Date;
    begin
        Clear(PostingGroupByEntry);
        Clear(OpeningCust);
        Clear(MonthMove);

        CustLedgEntry.SetLoadFields("Entry No.", "Customer Posting Group");
        if CustLedgEntry.FindSet() then
            repeat
                PostingGroupByEntry.Set(CustLedgEntry."Entry No.", CustLedgEntry."Customer Posting Group");
            until CustLedgEntry.Next() = 0;

        DetCust.SetLoadFields("Cust. Ledger Entry No.", "Posting Date", "Document No.", "Amount (LCY)");
        DetCust.SetRange("Posting Date", 0D, LastMonthEnd);
        if DetCust.FindSet() then
            repeat
                if PostingGroupByEntry.ContainsKey(DetCust."Cust. Ledger Entry No.") then begin
                    PostingGroup := PostingGroupByEntry.Get(DetCust."Cust. Ledger Entry No.");
                    if GroupAccount.ContainsKey(PostingGroup) then begin
                        Acc := GroupAccount.Get(PostingGroup);
                        if SelectedAcc.ContainsKey(Acc) then
                            if DetCust."Posting Date" < FirstMonthStart then
                                AddToAccountDict(OpeningCust, Acc, DetCust."Amount (LCY)")
                            else begin
                                MonthEnd := CalcDate('<CM>', DetCust."Posting Date");
                                AddToTextDict(MonthMove, MoveKey(Acc, MonthEnd), DetCust."Amount (LCY)");
                                AddToBuffer(MonthEnd, Acc, DetCust."Posting Date", DetCust."Document No.", 0, DetCust."Amount (LCY)", '', '');
                            end;
                    end;
                end;
            until DetCust.Next() = 0;
    end;

    local procedure LoadGLSide()
    var
        GLEntry: Record "G/L Entry";
    begin
        GLEntry.SetLoadFields("G/L Account No.", "Posting Date", "Document No.", Amount, "Source Code", Description);
        GLEntry.SetFilter("G/L Account No.", AccountFilterTxt);
        GLEntry.SetRange("Posting Date", FirstMonthStart, LastMonthEnd);
        if GLEntry.FindSet() then
            repeat
                AddToBuffer(
                    CalcDate('<CM>', GLEntry."Posting Date"), GLEntry."G/L Account No.", GLEntry."Posting Date",
                    GLEntry."Document No.", GLEntry.Amount, 0, GLEntry."Source Code", GLEntry.Description);
            until GLEntry.Next() = 0;
    end;

    local procedure AddToBuffer(MonthEnd: Date; Acc: Code[20]; PostingDate: Date; DocNo: Code[20]; GLAmt: Decimal; CustAmt: Decimal; SourceCode: Code[10]; Descr: Text)
    begin
        TempBuf.Reset();
        TempBuf.SetCurrentKey("Month End", "G/L Account No.", "Posting Date", "Document No.");
        TempBuf.SetRange("Month End", MonthEnd);
        TempBuf.SetRange("G/L Account No.", Acc);
        TempBuf.SetRange("Posting Date", PostingDate);
        TempBuf.SetRange("Document No.", DocNo);
        if TempBuf.FindFirst() then begin
            TempBuf."G/L Amount" += GLAmt;
            TempBuf."Customer Amount" += CustAmt;
            if (TempBuf."Source Code" = '') and (SourceCode <> '') then
                TempBuf."Source Code" := SourceCode;
            if (TempBuf.Description = '') and (Descr <> '') then
                TempBuf.Description := CopyStr(Descr, 1, MaxStrLen(TempBuf.Description));
            TempBuf.Modify();
        end else begin
            NextEntryNo += 1;
            TempBuf.Init();
            TempBuf."Entry No." := NextEntryNo;
            TempBuf."Month End" := MonthEnd;
            TempBuf."G/L Account No." := Acc;
            TempBuf."Posting Date" := PostingDate;
            TempBuf."Document No." := DocNo;
            TempBuf."Source Code" := SourceCode;
            TempBuf.Description := CopyStr(Descr, 1, MaxStrLen(TempBuf.Description));
            TempBuf."G/L Amount" := GLAmt;
            TempBuf."Customer Amount" := CustAmt;
            TempBuf.Insert();
        end;
        TempBuf.Reset();
    end;

    local procedure ComputeDifferences()
    begin
        TempBuf.Reset();
        if TempBuf.FindSet() then
            repeat
                TempBuf.Difference := TempBuf."G/L Amount" - TempBuf."Customer Amount";
                TempBuf.Modify();
            until TempBuf.Next() = 0;
    end;

    local procedure ExportToExcel()
    begin
        TempExcelBuf.Reset();
        TempExcelBuf.DeleteAll();
        TempExcelBuf.ClearNewRow();

        WriteReconSheet();
        TempExcelBuf.CreateNewBook('Month End Recon');
        TempExcelBuf.WriteSheet('', CompanyName(), UserId());

        TempExcelBuf.DeleteAll();
        TempExcelBuf.ClearNewRow();
        WriteDetailSheet();
        TempExcelBuf.SelectOrAddSheet('Discrepancy Detail');
        TempExcelBuf.WriteSheet('', CompanyName(), UserId());

        TempExcelBuf.CloseBook();
        TempExcelBuf.SetFriendlyFilename('ARGLvsCustomerRecon_' + Format(LastMonthEnd, 0, '<Year4><Month,2><Day,2>'));
        TempExcelBuf.OpenExcel();
    end;

    local procedure WriteReconSheet()
    var
        GLAcc: Record "G/L Account";
        CustRun: Dictionary of [Code[20], Decimal];
        Acc: Code[20];
        MonthEnd: Date;
        GLBal: Decimal;
        CustBal: Decimal;
        Diff: Decimal;
        OpeningGL: Decimal;
        OpeningCustBal: Decimal;
    begin
        TempExcelBuf.NewRow();
        TxtCell('AR G/L Balance vs Customer Ledger Balance - Month End', true);
        TempExcelBuf.NewRow();
        TxtCell('Company', false);
        TxtCell(CompanyName(), false);
        TempExcelBuf.NewRow();
        TxtCell('Period', false);
        TxtCell(DateTxt(FirstMonthStart) + ' to ' + DateTxt(LastMonthEnd), false);
        TempExcelBuf.NewRow();
        TxtCell('G/L accounts', false);
        TxtCell(AccountFilterTxt, false);

        // Opening position (before the first month shown)
        TempExcelBuf.NewRow();
        TempExcelBuf.NewRow();
        TxtCell('Position before ' + DateTxt(FirstMonthStart) + ' (not itemised on the detail sheet)', true);
        TempExcelBuf.NewRow();
        TxtCell('G/L Account', true);
        TxtCell('AR G/L Balance', true);
        TxtCell('Customer Ledger Balance', true);
        TxtCell('Difference', true);
        foreach Acc in AccountList do begin
            GLAcc.Get(Acc);
            GLAcc.SetFilter("Date Filter", '..%1', FirstMonthStart - 1);
            GLAcc.CalcFields("Balance at Date");
            OpeningGL := GLAcc."Balance at Date";
            OpeningCustBal := 0;
            if OpeningCust.ContainsKey(Acc) then
                OpeningCustBal := OpeningCust.Get(Acc);
            CustRun.Set(Acc, OpeningCustBal);
            TempExcelBuf.NewRow();
            TxtCell(AccountLabel(Acc), false);
            NumCell(OpeningGL, false);
            NumCell(OpeningCustBal, false);
            NumCell(OpeningGL - OpeningCustBal, false);
        end;

        // Month end table
        TempExcelBuf.NewRow();
        TempExcelBuf.NewRow();
        TempExcelBuf.NewRow();
        TxtCell('Month End', true);
        TxtCell('G/L Account', true);
        TxtCell('AR G/L Balance', true);
        TxtCell('Customer Ledger Balance', true);
        TxtCell('Difference', true);
        TxtCell('Status', true);

        MonthEnd := CalcDate('<CM>', FirstMonthStart);
        while MonthEnd <= LastMonthEnd do begin
            foreach Acc in AccountList do begin
                GLAcc.Get(Acc);
                GLAcc.SetFilter("Date Filter", '..%1', MonthEnd);
                GLAcc.CalcFields("Balance at Date");
                GLBal := GLAcc."Balance at Date";

                CustBal := CustRun.Get(Acc);
                if MonthMove.ContainsKey(MoveKey(Acc, MonthEnd)) then
                    CustBal += MonthMove.Get(MoveKey(Acc, MonthEnd));
                CustRun.Set(Acc, CustBal);

                Diff := GLBal - CustBal;
                if (not OnlyMonthsWithDifference) or (Abs(Diff) >= 0.005) then begin
                    TempExcelBuf.NewRow();
                    TxtCell(DateTxt(MonthEnd), false);
                    TxtCell(AccountLabel(Acc), false);
                    NumCell(GLBal, false);
                    NumCell(CustBal, false);
                    NumCell(Diff, false);
                    if Abs(Diff) >= 0.005 then
                        TxtCell('CHECK', true)
                    else
                        TxtCell('OK', false);
                end;
            end;
            MonthEnd := CalcDate('<CM>', MonthEnd + 1);
        end;

        TempExcelBuf.NewRow();
        TempExcelBuf.NewRow();
        TxtCell('How to read', true);
        NoteRow('AR G/L Balance = balance of the G/L account at month end (all G/L entries up to that date).');
        NoteRow('Customer Ledger Balance = sum of detailed customer ledger entries (LCY) up to that date, for customers whose posting group uses that G/L account.');
        NoteRow('Difference = G/L minus Customer. Zero means reconciled. Anything else shows CHECK; the documents behind it are on the Discrepancy Detail sheet.');
    end;

    local procedure WriteDetailSheet()
    var
        Lines: Integer;
    begin
        TempExcelBuf.NewRow();
        TxtCell('Discrepancy Detail - documents posted to only one side (G/L or customer ledger), or with different amounts', true);
        TempExcelBuf.NewRow();
        TxtCell('Company', false);
        TxtCell(CompanyName(), false);
        TempExcelBuf.NewRow();
        TxtCell('Period', false);
        TxtCell(DateTxt(FirstMonthStart) + ' to ' + DateTxt(LastMonthEnd), false);

        TempExcelBuf.NewRow();
        TempExcelBuf.NewRow();
        TxtCell('Month End', true);
        TxtCell('G/L Account', true);
        TxtCell('Posting Date', true);
        TxtCell('Document No.', true);
        TxtCell('Source Code', true);
        TxtCell('G/L Amount', true);
        TxtCell('Customer Ledger Amount', true);
        TxtCell('Difference', true);
        TxtCell('Description', true);

        TempBuf.Reset();
        TempBuf.SetCurrentKey("Month End", "G/L Account No.", "Posting Date", "Document No.");
        if TempBuf.FindSet() then
            repeat
                if Abs(TempBuf.Difference) >= 0.005 then begin
                    Lines += 1;
                    TempExcelBuf.NewRow();
                    TxtCell(DateTxt(TempBuf."Month End"), false);
                    TxtCell(AccountLabel(TempBuf."G/L Account No."), false);
                    TxtCell(DateTxt(TempBuf."Posting Date"), false);
                    TxtCell(TempBuf."Document No.", false);
                    TxtCell(TempBuf."Source Code", false);
                    NumCell(TempBuf."G/L Amount", false);
                    NumCell(TempBuf."Customer Amount", false);
                    NumCell(TempBuf.Difference, false);
                    TxtCell(TempBuf.Description, false);
                end;
            until TempBuf.Next() = 0;

        if Lines = 0 then begin
            TempExcelBuf.NewRow();
            TxtCell('No discrepancies found in this period.', false);
        end;

        TempExcelBuf.NewRow();
        TempExcelBuf.NewRow();
        TxtCell('How to read', true);
        NoteRow('Documents are compared by account, posting date and document no. Matched invoices, payments and applications are left out.');
        NoteRow('A row with a Customer Ledger Amount of zero was posted to the AR G/L account without a customer entry, for example a manual general journal.');
        NoteRow('The differences listed up to a month end, plus the opening difference on the first sheet, add up to the Difference shown for that month end.');
    end;

    local procedure AccountLabel(Acc: Code[20]): Text
    var
        GLAcc: Record "G/L Account";
    begin
        if GLAcc.Get(Acc) then
            exit(Acc + ' - ' + GLAcc.Name);
        exit(Acc);
    end;

    local procedure MoveKey(Acc: Code[20]; MonthEnd: Date): Text
    begin
        exit(Acc + '|' + Format(MonthEnd, 0, '<Year4><Month,2><Day,2>'));
    end;

    local procedure AddToAccountDict(var Dict: Dictionary of [Code[20], Decimal]; KeyValue: Code[20]; Amount: Decimal)
    begin
        if Dict.ContainsKey(KeyValue) then
            Dict.Set(KeyValue, Dict.Get(KeyValue) + Amount)
        else
            Dict.Add(KeyValue, Amount);
    end;

    local procedure AddToTextDict(var Dict: Dictionary of [Text, Decimal]; KeyValue: Text; Amount: Decimal)
    begin
        if Dict.ContainsKey(KeyValue) then
            Dict.Set(KeyValue, Dict.Get(KeyValue) + Amount)
        else
            Dict.Add(KeyValue, Amount);
    end;

    local procedure DateTxt(Value: Date): Text
    begin
        if Value = 0D then
            exit('');
        exit(Format(Value, 0, '<Year4>-<Month,2>-<Day,2>'));
    end;

    local procedure TxtCell(Value: Text; Bold: Boolean)
    begin
        TempExcelBuf.AddColumn(CopyStr(Value, 1, 250), false, '', Bold, false, false, '', TempExcelBuf."Cell Type"::Text);
    end;

    local procedure NumCell(Value: Decimal; Bold: Boolean)
    begin
        TempExcelBuf.AddColumn(Value, false, '', Bold, false, false, '#,##0.00;[Red]-#,##0.00', TempExcelBuf."Cell Type"::Number);
    end;

    local procedure NoteRow(Value: Text)
    begin
        TempExcelBuf.NewRow();
        TxtCell(Value, false);
    end;
}
