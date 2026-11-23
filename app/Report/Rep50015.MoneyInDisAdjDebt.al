//SRBC-411 - AM - 14082025 - Did changes in procedure - MakeExcelBody_lFnc, and created a new procedure GetContactName to get the contact name based on agreemnet id
//SRBC-417 - AM - 26082025 - Did changes in procedure - CreateExcelHeader_lFnc and MakeExcelBody_lFnc to add the charge/Payment type column
//SRBC-424 - AM - 05092025 - Did changes in procedure - CreateExcelHeader_lFnc and MakeExcelBody_lFnc to add the Agreement Name column
report 50015 "Money In - Disc, Adj & Debt"
{
    Caption = 'Money In - Disc, Adj & Debt';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem(CustLedgerEntry; "Cust. Ledger Entry")
        {
            RequestFilterFields = "Customer No.", "Posting Date";
            DataItemTableView = sorting("Posting Date") where("Document Type" = filter('Credit Memo'), Reversed = filter(false), "Remaining Amount" = filter(0));
            PrintOnlyIfDetail = true;
            trigger OnPreDataItem()
            begin
                CreateExcelHeader_lFnc();
                CustLedgerEntry.SetFilter("Posting Date", PostingDateFilter_gTxt);
            end;

            trigger OnAfterGetRecord()
            begin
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
                    // field(PostingDateFilter_gTxt; PostingDateFilter_gTxt) { ApplicationArea = All; }
                    field("Posting Date"; PostingDateFilter_gTxt) { ApplicationArea = All; }  //SRBC-411

                }
            }
        }
    }


    trigger OnInitReport()
    begin
        ExcelBuffer_gTmpRec.DeleteAll();
    end;

    trigger OnPreReport()
    begin
        ExcelBuffer_gTmpRec.Reset();
        ExcelBuffer_gTmpRec.DeleteAll();
    end;

    trigger OnPostReport()
    begin
        ExcelBuffer_gTmpRec.CreateNewBook('Money In - Disc, Adj & Debt');
        ExcelBuffer_gTmpRec.WriteSheet('Money In - Disc, Adj & Debt', COMPANYNAME, USERID);
        ExcelBuffer_gTmpRec.SetFriendlyFilename('Money In - Disc, Adj & Debt');
        ExcelBuffer_gTmpRec.CloseBook();
        ExcelBuffer_gTmpRec.OpenExcel();
    end;

    local procedure CreateExcelHeader_lFnc()
    begin
        ExcelBuffer_gTmpRec.NewRow;
        ExcelBuffer_gTmpRec.AddColumn('(Money In - Disc, Adj & Debt)', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.NewRow;
        ExcelBuffer_gTmpRec.NewRow;
        ExcelBuffer_gTmpRec.AddColumn('Posting Date: ' + FORMAT(PostingDateFilter_gTxt), FALSE, '', False, TRUE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.NewRow;
        ExcelBuffer_gTmpRec.AddColumn('Run Date: ' + FORMAT(CurrentDateTime), FALSE, '', False, TRUE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.NewRow;
        ExcelBuffer_gTmpRec.NewRow;
        ExcelBuffer_gTmpRec.AddColumn('Agreement Name', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);//SRBC-424
        ExcelBuffer_gTmpRec.AddColumn('Payee/Payer', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Building', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Unit', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Account Number', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Account Description', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Account Type', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Charge/Payment Type', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text); //SRBC-417
        ExcelBuffer_gTmpRec.AddColumn('Date', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Ref #', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Amount', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Amount Applied', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Percentage Applied', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Comments', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
    end;

    local procedure MakeExcelBody_lFnc()
    var
        GLAcc_lRec: Record "G/L Account";
        DimValue1_lRec: Record "Dimension Value";
        DimValue2_lRec: Record "Dimension Value";
        AmtApplied_lRec: Decimal;
        PercentApplied_lRec: Decimal;
        Amt_lRec: Decimal;
        GB1_lTxt: Text;
        GB2_lTxt: Text;
        TotalPer_lTxt: Text;
        Position: Integer;//SRBC-411
        Agreement_lRec: Record Agreements;//SRBC-411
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
            //SRBC-411 - AM - Start
            Position := GB2_lTxt.LastIndexOf('-');
            if Position <> 0 then
                GB2_lTxt := CopyStr(GB2_lTxt, Position + 1);
            //SRBC-411 - AM - End
        end;

        if GLAcc_lRec.Get(CustLedgerEntry."Bal. Account No.") then;
        if Agreement_lRec.Get(CustLedgerEntry."Agreement ID") then//SRBC-411
            ContactName := GetContactName(Agreement_lRec);//SRBC-411
        CustLedgerEntry.CalcFields(Amount, "Remaining Amount");
        AmtApplied_lRec := CustLedgerEntry.Amount - CustLedgerEntry."Remaining Amount";
        //PercentApplied_lRec := AmtApplied_lRec * 100 / AmtApplied_lRec + '%';
        Amt_lRec := CustLedgerEntry.Amount;
        PercentApplied_lRec := AmtApplied_lRec * 100 / Amt_lRec;
        TotalPer_lTxt := Format(PercentApplied_lRec) + '%';

        ExcelBuffer_gTmpRec.NewRow;
        // ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry."Customer Name", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text); //SRBC-411
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry."Customer Name", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text); //SRBC-424
        ExcelBuffer_gTmpRec.AddColumn(ContactName, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);//SRBC-411
        ExcelBuffer_gTmpRec.AddColumn(GB1_lTxt, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(GB2_lTxt, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry."Bal. Account No.", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Number);
        ExcelBuffer_gTmpRec.AddColumn(GLAcc_lRec.Name, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(GLAcc_lRec."Income/Balance", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry."Charge/Payment Type", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);//SRBC-417
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry."Posting Date", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Date);
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry."External Document No.", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry.Amount, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Number);
        ExcelBuffer_gTmpRec.AddColumn(AmtApplied_lRec, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Number);
        ExcelBuffer_gTmpRec.AddColumn(TotalPer_lTxt, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry.Description, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
    end;

    var
        ExcelBuffer_gTmpRec: Record "Excel Buffer" temporary;
        PostingDateFilter_gTxt: Text;
        Contact_lRec: array[10] of Record Contact;//SRBC-411
        ContactName: Text;//SRBC-411

    //SRBC-411 Start
    procedure GetContactName(Agreement_vRec: Record Agreements) LicenseName: Text
    begin
        Contact_lRec[1].Reset();
        Contact_lRec[1].SetRange("CRM Contact ID", Agreement_vRec."Licensee 1");
        if Contact_lRec[1].FindFirst() then
            LicenseName := Contact_lRec[1].Name;

        Contact_lRec[2].Reset();
        Contact_lRec[2].SetRange("CRM Contact ID", Agreement_vRec."Licensee 2");
        if Contact_lRec[2].FindFirst() then begin
            if LicenseName = '' then
                LicenseName := Contact_lRec[2].Name
            else
                LicenseName += ' - ' + Contact_lRec[2].Name;
        end;

        Contact_lRec[3].Reset();
        Contact_lRec[3].SetRange("CRM Contact ID", Agreement_vRec."Licensee 3");
        if Contact_lRec[3].FindFirst() then begin
            if LicenseName = '' then
                LicenseName := Contact_lRec[3].Name
            else
                LicenseName += ' - ' + Contact_lRec[3].Name;
        end;

        Contact_lRec[4].Reset();
        Contact_lRec[4].SetRange("CRM Contact ID", Agreement_vRec."Licensee 4");
        if Contact_lRec[4].FindFirst() then begin
            if LicenseName = '' then
                LicenseName := Contact_lRec[4].Name
            else
                LicenseName += ' - ' + Contact_lRec[4].Name;
        end;

        Contact_lRec[5].Reset();
        Contact_lRec[5].SetRange("CRM Contact ID", Agreement_vRec."Licensee 5");
        if Contact_lRec[5].FindFirst() then begin
            if LicenseName = '' then
                LicenseName := Contact_lRec[5].Name
            else
                LicenseName += ' - ' + Contact_lRec[5].Name;
        end;

        Contact_lRec[6].Reset();
        Contact_lRec[6].SetRange("CRM Contact ID", Agreement_vRec."Licensee 6");
        if Contact_lRec[6].FindFirst() then begin
            if LicenseName = '' then
                LicenseName := Contact_lRec[6].Name
            else
                LicenseName += ' - ' + Contact_lRec[6].Name;
        end;
        Contact_lRec[7].Reset();
        Contact_lRec[7].SetRange("CRM Contact ID", Agreement_vRec."Licensee 7");
        if Contact_lRec[7].FindFirst() then begin
            if LicenseName = '' then
                LicenseName := Contact_lRec[7].Name
            else
                LicenseName += ' - ' + Contact_lRec[7].Name;
        end;

        Contact_lRec[8].Reset();
        Contact_lRec[8].SetRange("CRM Contact ID", Agreement_vRec."Licensee 8");
        if Contact_lRec[8].FindFirst() then begin
            if LicenseName = '' then
                LicenseName := Contact_lRec[8].Name
            else
                LicenseName += ' - ' + Contact_lRec[8].Name;
        end;
        Contact_lRec[9].Reset();
        Contact_lRec[9].SetRange("CRM Contact ID", Agreement_vRec."Licensee 9");
        if Contact_lRec[9].FindFirst() then begin
            if LicenseName = '' then
                LicenseName := Contact_lRec[9].Name
            else
                LicenseName += ' - ' + Contact_lRec[9].Name;
        end;
        Contact_lRec[10].Reset();
        Contact_lRec[10].SetRange("CRM Contact ID", Agreement_vRec."Licensee 10");
        if Contact_lRec[10].FindFirst() then begin
            if LicenseName = '' then
                LicenseName := Contact_lRec[10].Name
            else
                LicenseName += ' - ' + Contact_lRec[10].Name;
        end;
    end;
    //SRBC-411 End
}