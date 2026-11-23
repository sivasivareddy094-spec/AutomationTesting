report 50008 "Monthly Trial Balance"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    dataset
    {
        dataitem(Integer; Integer)
        {
            DataItemTableView = sorting(Number) where(Number = filter(1));
            trigger OnPreDataItem()
            begin
                TempTable4.SetCurrentKey("Document No.", Name);
                TempTable4.SetFilter(Amount, '<>%1', 0);
                if TempTable4.FindSet() then
                    repeat
                        CreateBody();
                    until TempTable4.Next() = 0;
            end;

            trigger OnPostDataItem()
            begin
                if GuiAllowed then
                    Window.Close();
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
                    field(GLAccountNo_gCod; GLAccountNo_gTxt)
                    {
                        ApplicationArea = all;
                        Caption = 'GL Account No.';
                        trigger OnLookup(var Text: Text): Boolean
                        var
                            GLAccountPage: Page "G/L Account List";
                            GLAccount_lRec: Record "G/L Account";
                        begin
                            Clear(GLAccountPage);
                            GLAccount_lRec.Reset();
                            GLAccountPage.SetTableView(GLAccount_lRec);
                            GLAccountPage.LookupMode(true);
                            GLAccountPage.Editable(false);
                            if GLAccountPage.RunModal() = Action::LookupOK then
                                GLAccountPage.GetSelectedFields_gFnc(GLAccountNo_gTxt);
                        end;
                    }
                }
                group(GroupName)
                {
                    field(Month; Month)
                    {
                        ApplicationArea = All;
                        trigger OnValidate()
                        begin
                            if (Month > 12) OR (Month < 1) then
                                Error('Month must be b/w 1 to 12');
                            if (Month <> 0) And (Year <> 0) then begin
                                LastDateMonth := CalcDate('CM', DMY2Date(1, Month, Year));
                                StartDate := CalcDate('-CM', DMY2Date(1, Month, Year));
                            end;
                        end;
                    }
                    field(Year; Year)
                    {
                        ApplicationArea = All;
                        trigger OnValidate()
                        begin
                            if (Month <> 0) And (Year <> 0) then begin
                                LastDateMonth := CalcDate('CM', DMY2Date(1, Month, Year));
                                StartDate := CalcDate('-CM', DMY2Date(1, Month, Year));
                            end;
                        end;
                    }
                    field(IncomeBalance; IncomeBalance)
                    {
                        ApplicationArea = all;
                        Caption = 'Income/Balance';
                    }
                }
            }
        }

        actions { area(processing) { action(ActionName) { ApplicationArea = All; } } }
    }
    trigger OnPreReport()
    begin
        TempExcelBuffer.Reset();
        TempExcelBuffer.DeleteAll();
        CompInfo.Get();
        CreateHeader();
        if GuiAllowed then
            Window.Open('Generating.. #1##### #2######');

        TempTable.Reset();
        TempTable.DeleteAll();
        GLEntry.Reset();
        if GLAccountNo_gTxt <> '' then
            GLEntry.SetFilter("G/L Account No.", GLAccountNo_gTxt);
        GLEntry.SetFilter("Posting Date", '..%1', LastDateMonth);
        if GLEntry.FindSet() then begin
            repeat
                if GuiAllowed then
                    Window.Update(1, GLEntry."Entry No.");
                Clear(GLAccount);
                Clear(TempTable3);
                if IncomeBalance = IncomeBalance::"Balance Sheet" then begin
                    if GLAccount.Get(GLEntry."G/L Account No.") then begin
                        if GLAccount."Income/Balance" = GLAccount."Income/Balance"::"Balance Sheet" then begin
                            TempTable3.SetRange("Document No.", GLEntry."G/L Account No.");
                            TempTable3.SetRange("Location Code", GLEntry."Global Dimension 1 Code");
                            if not TempTable3.FindFirst() then
                                MonthlyTrialBalanceDetailsFromGLEntry(GLEntry);
                        end;
                    end;
                end;
                if IncomeBalance = IncomeBalance::"Income Statement" then begin
                    if GLAccount.Get(GLEntry."G/L Account No.") then begin
                        if GLAccount."Income/Balance" = GLAccount."Income/Balance"::"Income Statement" then begin
                            TempTable3.SetRange("Document No.", GLEntry."G/L Account No.");
                            TempTable3.SetRange("Location Code", GLEntry."Global Dimension 1 Code");
                            if not TempTable3.FindFirst() then
                                MonthlyTrialBalanceDetailsFromGLEntry(GLEntry);
                        end;
                    end;
                end;
                if IncomeBalance = IncomeBalance::" " then begin
                    TempTable3.SetRange("Document No.", GLEntry."G/L Account No.");
                    TempTable3.SetRange("Location Code", GLEntry."Global Dimension 1 Code");
                    if not TempTable3.FindFirst() then
                        MonthlyTrialBalanceDetailsFromGLEntry(GLEntry);
                end;
            until GLEntry.Next() = 0;
        end;
    end;

    trigger OnPostReport()
    begin
        if GLEntry.Count = 0 then
            Message('General Ledger Entry have no value with this filter');
        CreateExcelBook;

        TempTable3.Reset();
        TempTable3.DeleteAll();
    end;

    var
        Month: Integer;
        Year: Integer;
        LastDateMonth: Date;
        TempExcelBuffer: Record "Excel Buffer" temporary;
        GLAccount: Record "G/L Account";
        GLAccount1: Record "G/L Account";
        IncomeBalance: Option " ","Income Statement","Balance Sheet";
        IncomeBalance_lOptVar: Option " ","Income Statement","Balance Sheet";
        TempTable: Record "Temp Table";
        TempTable4: Record "Temp Table";
        GLEntry: Record "G/L Entry";
        GLEntry1: Record "G/L Entry";
        StartDate: Date;
        Amount: Decimal;
        TempTable3: Record "Temp Table";
        GLAccountNo_gTxt: Text[250];
        DimensionValue: Record 349;
        CompInfo: Record "Company Information";
        Window: Dialog;

    local procedure CreateExcelBook()
    begin
        TempExcelBuffer.CreateNewBook('Monthly Trial Balance');
        TempExcelBuffer.WriteSheet('Monthly Trial Balance', CompanyName, UserId);
        TempExcelBuffer.CloseBook();
        TempExcelBuffer.SetFriendlyFilename('Monthly Trial Balance');
        TempExcelBuffer.OpenExcel();
    end;

    procedure CreateHeader()
    begin
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn('Monthly Trial Balance by Location', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.NewRow();
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn('Month', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn(Month, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn('Year', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn(Year, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn('GL Acc No.', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn(GLAccountNo_gTxt, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Date);
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn('Income/Balance', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn(IncomeBalance, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn('Company', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn(CompInfo.Name, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn('User Name', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn(UserId, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.NewRow();
        TempExcelBuffer.NewRow();
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn('Posting Date', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Date);
        TempExcelBuffer.AddColumn('Account', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Account Name', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Income/Balance', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Loc Code', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Name', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn('Balance', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Number);
    end;

    procedure CreateBody()
    begin
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn(LastDateMonth, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Date);
        TempExcelBuffer.AddColumn(TempTable4."Document No.", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn(TempTable4."Account Name", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn(TempTable4."Income/Balance", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn(TempTable4."Location Code", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn(TempTable4.Name, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn(TempTable4.Amount, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Number);
    end;

    local procedure MonthlyTrialBalanceDetailsFromGLEntry(GL_Ent: Record "G/L Entry")
    begin
        Clear(IncomeBalance_lOptVar);
        Amount := 0;
        Clear(GLAccount1);
        if GLAccount1.Get(GL_Ent."G/L Account No.") then;
        GLEntry1.Reset();
        if (GLAccount1."Income/Balance" = GLAccount1."Income/Balance"::"Balance Sheet") then
            GLEntry1.SetFilter("Posting Date", '..%1', LastDateMonth);
        if GLAccount1."Income/Balance" = GLAccount1."Income/Balance"::"Income Statement" then
            GLEntry1.SetRange("Posting Date", StartDate, LastDateMonth);
        GLEntry1.SetRange("G/L Account No.", GL_Ent."G/L Account No.");
        GLEntry1.SetRange("Global Dimension 1 Code", GL_Ent."Global Dimension 1 Code");
        if GLEntry1.FindSet() then begin
            GLEntry1.SetAutoCalcFields("G/L Account Name");
            Clear(DimensionValue);
            if DimensionValue.Get('LOC', GLEntry1."Global Dimension 1 Code") then;
            repeat
                Amount += GLEntry1.Amount;
            until GLEntry1.Next() = 0;
            TempTable.Init();
            TempTable."Document No." := GLEntry1."G/L Account No.";
            TempTable."Line No." += 10000;
            TempTable."Location Code" := GLEntry1."Global Dimension 1 Code";
            TempTable."Account Name" := GLEntry1."G/L Account Name";
            TempTable.Amount := Amount;
            TempTable."Posting Date" := GLEntry1."Posting Date";
            // TempTable."Income/Balance" := GLAccount1."Income/Balance"; //AM to resolve warinings
            //Start
            if GLAccount1."Income/Balance" = GLAccount1."Income/Balance"::"Balance Sheet" then
                TempTable."Income/Balance" := TempTable."Income/Balance"::"Balance Sheet";
            if GLAccount1."Income/Balance" = GLAccount1."Income/Balance"::"Income Statement" then
                TempTable."Income/Balance" := TempTable."Income/Balance"::"Income Statement";
            //End
            TempTable.Name := DimensionValue.Name;
            TempTable.Insert();
        end;
    end;
}