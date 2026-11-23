report 50016 " ePay NSF Report"
{
    Caption = ' ePay NSF Report';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem(CustLedgerEntry; "Cust. Ledger Entry")
        {
            RequestFilterFields = "Posting Date";
            DataItemTableView = where("Payment Method Code" = filter('CHECK'), Reversed = filter(true));
            PrintOnlyIfDetail = true;
            //CalcFields = Amount;
            trigger OnPreDataItem()
            var
                myInt: Integer;
            begin
                CustLedgerEntry.SetAutoCalcFields(Amount);
                CreateExcelHeader_lFnc();
            end;

            trigger OnAfterGetRecord()
            begin
                //CustLedgerEntry.SetFilter("Posting Date", PostingDateFilter_gTxt);
                MakeExcelBody_lFnc();
            end;

        }
    }
    requestpage
    {
        SaveValues = true;
        layout
        {
            area(Content)
            {
                group(Filters)
                {
                    //field(PostingDateFilter_gTxt; PostingDateFilter_gTxt) { ApplicationArea = All; }

                }
            }
        }
    }

    trigger OnInitReport()
    begin
        ExcelBuffer_gTmpRec.Reset();
        ExcelBuffer_gTmpRec.DeleteAll();
    end;

    trigger OnPreReport()
    begin

        PostingDateFilter_gTxt := CustLedgerEntry.GetFilters;
    end;

    trigger OnPostReport()
    begin
        ExcelBuffer_gTmpRec.CreateNewBook('ePay NSF Report');
        ExcelBuffer_gTmpRec.WriteSheet('ePay NSF Report', COMPANYNAME, USERID);
        ExcelBuffer_gTmpRec.SetFriendlyFilename('ePay NSF Report');
        ExcelBuffer_gTmpRec.CloseBook();
        ExcelBuffer_gTmpRec.OpenExcel();
    end;

    local procedure CreateExcelHeader_lFnc()
    begin
        ExcelBuffer_gTmpRec.NewRow;
        ExcelBuffer_gTmpRec.AddColumn('ePay NSF Report', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.NewRow;
        ExcelBuffer_gTmpRec.NewRow;
        ExcelBuffer_gTmpRec.AddColumn(PostingDateFilter_gTxt, FALSE, '', TRUE, TRUE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.NewRow;
        ExcelBuffer_gTmpRec.NewRow;
        ExcelBuffer_gTmpRec.AddColumn('Portfolio', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Building', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Unit', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Name', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Contact Name', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Bank Account', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Type', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Payment Method', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Date', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Bank Credit/Debit Date', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Ref #', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Settlement Status', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Money In', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Money Out', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Returns', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Batch Total', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);

    end;

    local procedure MakeExcelBody_lFnc()
    var
        Contact_lRec: Record Contact;
        Customer_lRec: Record Customer;
        GLAcc_lRec: Record "G/L Account";
        DimValue1_lRec: Record "Dimension Value";
        DimValue2_lRec: Record "Dimension Value";
        Amt_lRec: Decimal;
        GB1_lTxt: Text;
        GB2_lTxt: Text;
        PostingDate_lDte: Date;
        PostingDate2_lDte: Date;


    begin
        DimValue1_lRec.Reset();
        DimValue1_lRec.SetRange("Code", CustLedgerEntry."Global Dimension 1 Code");
        DimValue1_lRec.SetFilter("Dimension Code", 'LOC');
        if DimValue1_lRec.FindFirst() then begin
            GB1_lTxt := DimValue1_lRec.Name;
        end;

        DimValue2_lRec.Reset();
        DimValue2_lRec.SetRange("Code", CustLedgerEntry."Global Dimension 2 Code");
        DimValue2_lRec.SetFilter("Dimension Code", 'STUDIO');
        if DimValue2_lRec.FindFirst() then begin
            GB2_lTxt := DimValue2_lRec.Name;
        end;

        if GLAcc_lRec.Get(CustLedgerEntry."Bal. Account No.") then;

        ExcelBuffer_gTmpRec.NewRow;
        ExcelBuffer_gTmpRec.AddColumn('Blank', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(GB1_lTxt, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(GB2_lTxt, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry."Customer Name", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Number);


        Clear(Contact_lRec);
        Contact_lRec.Reset();
        Contact_lRec.SetRange("CRM Contact ID", CustLedgerEntry.License);
        if Contact_lRec.FindFirst() then;
        ExcelBuffer_gTmpRec.AddColumn(Contact_lRec.Name, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(GLAcc_lRec.Name, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Blank', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry."Payment Method Code", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);

        if (CustLedgerEntry.Reversed = true) and (CustLedgerEntry."Reversed by Entry No." <> 0) then
            PostingDate_lDte := CustLedgerEntry."Posting Date";
        ExcelBuffer_gTmpRec.AddColumn(PostingDate_lDte, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Date);

        if (CustLedgerEntry.Reversed = true) and (CustLedgerEntry."Reversed by Entry No." <> 0) and (CustLedgerEntry."Reversed Entry No." = CustLedgerEntry."Entry No.") then
            PostingDate2_lDte := CustLedgerEntry."Posting Date";
        ExcelBuffer_gTmpRec.AddColumn(PostingDate2_lDte, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry."External Document No.", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Blank', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Blank', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        if (CustLedgerEntry.Reversed = true) and (CustLedgerEntry."Reversed by Entry No." <> 0) and (CustLedgerEntry."Reversed Entry No." = CustLedgerEntry."Entry No.") then
            Amt_lRec := CustLedgerEntry.Amount;
        ExcelBuffer_gTmpRec.AddColumn(Amt_lRec, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Blank', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);

    end;


    var
        ExcelBuffer_gTmpRec: Record "Excel Buffer" temporary;
        PostingDateFilter_gTxt: Text;
}