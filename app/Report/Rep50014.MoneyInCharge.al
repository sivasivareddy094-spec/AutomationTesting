//SRBC-381 - 10/07/2025 - AA - Added column "Charge/Payment Type" in header.
//                            Commented "Building Abbreviation" and "Unit Abbreviation" to rename as "Building" and "Unit".
//SRBC-381 - 10/07/2025 - AM - Updated MakeExcelBody_lFnc and MakeExcelHeader_lFnc to set dimension code value in GB2_lTxt variable for "STUDIO" and Renamed the Payee Payer Name to Agreement Name
//                              and added one more column Payee/Payer name to add the contact name in it 
//SRBC-381 - 10/07/2025 - AM - Added a procedure GetContactName to get the contact name and change the name of field in reqest page
//SRBC-424 - 05/09/2025 - AM - Added a Column Agreement Name in MakeExcelHeader_lFnc and MakeExcelBody_lFnc procedure
report 50014 "Money In - Charges"
{
    Caption = 'Money In - Charges';
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem(CustLedgerEntry; "Cust. Ledger Entry")
        {
            RequestFilterFields = "Customer No.", "Posting Date";
            DataItemTableView = sorting("Posting Date") where("Document Type" = filter(Invoice), Reversed = filter(false));
            PrintOnlyIfDetail = true;
            trigger OnPreDataItem()
            var
                myInt: Integer;
            begin
                if PostingDateFilter_gTxt <> '' then//SRBC-381
                    CustLedgerEntry.SetFilter("Posting Date", PostingDateFilter_gTxt);//SRBC-381
            end;

            trigger OnAfterGetRecord()
            begin
                // CustLedgerEntry.SetFilter("Posting Date", PostingDateFilter_gTxt);//SRBC-381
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
                    field("Posting Date"; PostingDateFilter_gTxt) { ApplicationArea = All; }//SRBC-381
                }
            }
        }
    }

    trigger OnInitReport()
    var
        myInt: Integer;
    begin
        ExcelBuffer_gTmpRec.DeleteAll();
    end;

    trigger OnPreReport()
    var
        myInt: Integer;
    begin
        ExcelBuffer_gTmpRec.NewRow;
        MakeExcelHeader_lFnc();
    end;

    trigger OnPostReport()
    var
        myInt: Integer;
    begin
        ExcelBuffer_gTmpRec.CreateNewBook('Money In - Charges');
        ExcelBuffer_gTmpRec.WriteSheet('Money In - Charges', COMPANYNAME, USERID);
        ExcelBuffer_gTmpRec.CloseBook();
        ExcelBuffer_gTmpRec.OpenExcel();
    end;

    local procedure MakeExcelHeader_lFnc()
    begin
        ExcelBuffer_gTmpRec.AddColumn('(Money In - Charges)', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.NewRow;
        ExcelBuffer_gTmpRec.NewRow;
        ExcelBuffer_gTmpRec.AddColumn('Posting Date: ' + FORMAT(PostingDateFilter_gTxt), FALSE, '', False, TRUE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.NewRow;
        ExcelBuffer_gTmpRec.AddColumn('Run Date: ' + FORMAT(CurrentDateTime), FALSE, '', False, TRUE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.NewRow;
        ExcelBuffer_gTmpRec.NewRow;
        // ExcelBuffer_gTmpRec.AddColumn('Customer Name', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);//SRBC-381
        ExcelBuffer_gTmpRec.AddColumn('Agreement Name', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);//SRBC-424
        ExcelBuffer_gTmpRec.AddColumn('Payee/Payer', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        //SRBC-381 - AA - Start
        // ExcelBuffer_gTmpRec.AddColumn('Building Abbreviation', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);//SRBC-381
        // ExcelBuffer_gTmpRec.AddColumn('Unit Abbreviation', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);//SRBC-381
        ExcelBuffer_gTmpRec.AddColumn('Building', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Unit', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        //SRBC-381 - AA - End
        ExcelBuffer_gTmpRec.AddColumn('Account Number', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        // ExcelBuffer_gTmpRec.AddColumn('Account Code', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Account Description', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Charge/Payment Type', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text); //SRBC-381
        ExcelBuffer_gTmpRec.AddColumn('Date', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Ref #', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Charge Amount', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Amount Paid', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Amount Due', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Lease Status', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Comments', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        // ExcelBuffer_gTmpRec.AddColumn('Charge/Payment Type', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text); //SRBC-381
        ExcelBuffer_gTmpRec.AddColumn('Move-In Date', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Vacated Date', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
    end;

    local procedure MakeExcelBody_lFnc()
    var
        GLAcc_lRec: Record "G/L Account";
        Agreement_lRec: Record Agreements;
        DimValue1_lRec: Record "Dimension Value";
        DimValue2_lRec: Record "Dimension Value";
        AmtApplied_lRec: Decimal;
        GB1_lTxt: Text;
        GB2_lTxt: Text;
        PayeePayer: Text;//SRBC-381
        Position: Integer;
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
            //SRBC-381 - AM - Start
            // Position := StrPos(GB2_lTxt, '-'); //SRBC-381//AM - 14072025
            Position := GB2_lTxt.LastIndexOf('-');//SRBC-381
            if Position <> 0 then
                GB2_lTxt := CopyStr(GB2_lTxt, Position + 1);
            //SRBC-381 - AM - End
        end;

        if GLAcc_lRec.Get(CustLedgerEntry."Bal. Account No.") then;
        if Agreement_lRec.Get(CustLedgerEntry."Agreement ID") then
            ContactName := GetContactName(Agreement_lRec);//SRBC-381

        CustLedgerEntry.CalcFields(Amount, "Remaining Amount");
        AmtApplied_lRec := CustLedgerEntry.Amount - CustLedgerEntry."Remaining Amount";

        ExcelBuffer_gTmpRec.NewRow;
        // ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry."Customer Name", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry."Customer Name", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);//SRBC-424
        ExcelBuffer_gTmpRec.AddColumn(ContactName, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);//SRBC-381
        ExcelBuffer_gTmpRec.AddColumn(GB1_lTxt, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(GB2_lTxt, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry."Bal. Account No.", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Number);
        // ExcelBuffer_gTmpRec.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(GLAcc_lRec.Name, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry."Charge/Payment Type", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);//SRBC-381
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry."Posting Date", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Date);
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry."External Document No.", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry.Amount, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Number);
        ExcelBuffer_gTmpRec.AddColumn(AmtApplied_lRec, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Number);
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry."Remaining Amount", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Number);
        ExcelBuffer_gTmpRec.AddColumn(Agreement_lRec."Agreement Status Reason", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry.Description, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        // ExcelBuffer_gTmpRec.AddColumn(CustLedgerEntry."Charge/Payment Type", FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);//SRBC-381
        ExcelBuffer_gTmpRec.AddColumn(Agreement_lRec.sr_moveindate, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Date);
        ExcelBuffer_gTmpRec.AddColumn(Agreement_lRec.sr_vacateddate, FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Date);
    end;


    var
        ExcelBuffer_gTmpRec: Record "Excel Buffer" temporary;
        PostingDateFilter_gTxt: Text;
        Contact_lRec: array[10] of Record Contact;//SRBC-381
        ContactName: Text;//SRBC-381

    //SRBC-381 Start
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
    //SRBC-381 End

}