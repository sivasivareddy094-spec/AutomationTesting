report 50010 "Monthly Trial Bal. By Location"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    dataset
    {
        dataitem("G/L Account"; "G/L Account")
        {
            DataItemTableView = sorting("No.") where(Blocked = filter(false));
            PrintOnlyIfDetail = true;
            RequestFilterFields = "No.", "Date Filter", "Global Dimension 1 Filter";
            dataitem("Dimension Value"; "Dimension Value")
            {
                DataItemTableView = sorting("Dimension Code", Code) where("Dimension Code" = filter('LOC'));
                trigger OnPreDataItem() //"Dimension Value"
                begin
                    if DimValue <> '' then
                        SETFILTER(Code, DimValue);
                end;

                trigger OnAfterGetRecord() //"Dimension Value"
                begin
                    "G/L Account".SetRange("Global Dimension 1 Filter", "Dimension Value".Code);
                    "G/L Account".CalcFields("Net Change");
                    if "G/L Account"."Net Change" <> 0 then
                        CreateBody();
                end;

            }
            trigger OnPreDataItem() //"G/L Account"
            begin
                EndDate := GETRANGEMAX("Date Filter");
                CreateHeader();
            end;

            trigger OnAfterGetRecord() //"G/L Account"
            begin
                StartDate := CalcDate('-CM', EndDate);

                if "G/L Account"."Income/Balance" = "G/L Account"."Income/Balance"::"Balance Sheet" then
                    "G/L Account".SetFilter("Date Filter", '..%1', EndDate)
                else
                    "G/L Account".SetRange("Date Filter", StartDate, EndDate);
            end;
        }
    }

    trigger onprereport()
    var
        myInt: Integer;
    begin
        CompanyInfo.Get();
        TempExcelBuffer.Reset();
        TempExcelBuffer.DeleteAll();
        GLFilter := "G/L Account".GETFILTERS;
        PeriodText := "G/L Account".GETFILTER("Date Filter");
        DimValue := "G/L Account".GETFILTER("Global Dimension 1 Filter");
        "G/L Account".SETRANGE("Global Dimension 1 Filter");
        "G/L Account".SETRANGE("Date Filter");
    end;

    trigger OnPostReport()
    begin
        CreateExcelBook;
    end;

    var
        StartDate: Date;
        TotalCount_gInt: Integer;
        EndDate: Date;
        GLFilter: Text;
        PeriodText: Text;
        TempExcelBuffer: Record "Excel Buffer" temporary;
        GLAccountNo_gTxt: Text;
        CompanyInfo: Record "Company Information";
        DimValue: Text;

    local procedure CreateExcelBook()
    begin
        TempExcelBuffer.CreateNewBook('Monthly Trial Balance By Location');
        TempExcelBuffer.WriteSheet('Monthly Trial Balance By Location', CompanyName, UserId);
        TempExcelBuffer.SetFriendlyFilename('Monthly Trial Balance By Location');
        TempExcelBuffer.CloseBook();
        TempExcelBuffer.OpenExcel();
    end;

    procedure CreateHeader()
    begin
        TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn('Monthly Trial Balance by Location', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.NewRow();

        // TempExcelBuffer.AddColumn('Date', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
        // TempExcelBuffer.AddColumn(EndDate, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Date);
        // TempExcelBuffer.NewRow();
        TempExcelBuffer.AddColumn('GL Filters', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn(GLFilter, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::text);
        TempExcelBuffer.NewRow();
        // TempExcelBuffer.AddColumn('Income/Balance', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
        // TempExcelBuffer.AddColumn("G/L Account"."Income/Balance", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        // TempExcelBuffer.NewRow();
        // TempExcelBuffer.AddColumn('Company', false, '', true, false, true, '', TempExcelBuffer."Cell Type"::Text);
        // TempExcelBuffer.AddColumn(CompanyInfo.Name, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        // TempExcelBuffer.NewRow();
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
        TempExcelBuffer.AddColumn(EndDate, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Date);
        TempExcelBuffer.AddColumn("G/L Account"."No.", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Number);
        TempExcelBuffer.AddColumn("G/L Account".Name, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn("G/L Account"."Income/Balance", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn("Dimension Value".Code, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn("Dimension Value".Name, false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Text);
        TempExcelBuffer.AddColumn("G/L Account"."Net Change", false, '', false, false, false, '', TempExcelBuffer."Cell Type"::Number);
    end;

}