//SRBC-347 - SY - 21042025 - Created report "Money In-Payment" on ID - 50020
//SRBC-366 - SY - 02062025 - Did changes in procedure - ExcelColumnHeader, WriteToExcelAppliedEntries
//SRBC-411 - AM - 14082025 - Did changes in procedure - SetDimensionAbbreviation to update the unit value
//SRBC-424 - AM - 05092025 - Added column Agreement Name in Procedure ExcelColumnHeader,WriteToExcelAppliedEntries and WriteToExcelNonAppliedEntries
//              - 20022026 - Did changes to update Customer Name from customer table
report 50020 "Money In-Payment"
{
    Caption = 'Money In Payment';
    ProcessingOnly = true;
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;

    dataset
    {
        dataitem(CustLedgerEntry; "Cust. Ledger Entry")
        {
            RequestFilterFields = "Customer No.", "Posting Date";
            DataItemTableView = sorting("Posting Date") where("Document Type" = filter(Payment), "Reversed Entry No." = const(0));//SRBC-366
	    //DataItemTableView = sorting("Posting Date") where("Document Type" = filter(Payment), Reversed = filter(false));//SRBC-366
            PrintOnlyIfDetail = true;
            trigger OnPreDataItem()
            var
                myInt: Integer;
            begin

            end;

            trigger OnAfterGetRecord()
            begin
                CustLedgerEntry.SetFilter("Posting Date", PostingDate);
                ExcelRowLines();
            end;

        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                field("Posting Date"; PostingDate)
                {
                    ApplicationArea = All;
                }
            }
        }
    }

    trigger OnInitReport()
    var
        myInt: Integer;
    begin
        ExcelBuffer.DeleteAll();
    end;

    trigger OnPreReport()
    var
        myInt: Integer;
    begin
        ExcelBuffer.NewRow;
        ExcelColumnHeader();
    end;

    trigger OnPostReport()
    var
        myInt: Integer;
    begin
        ExcelBuffer.CreateNewBook('Money In Payment');
        ExcelBuffer.WriteSheet('Money In Payment', CompanyName, UserId);
        ExcelBuffer.CloseBook();
        ExcelBuffer.OpenExcel();
    end;

    local procedure ExcelColumnHeader()
    begin
        ExcelBuffer.AddColumn('Money In Payment', FALSE, '', TRUE, FALSE, TRUE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.NewRow;
        ExcelBuffer.NewRow;
        ExcelBuffer.AddColumn('Posting Date: ' + FORMAT(PostingDate), FALSE, '', False, TRUE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.NewRow;
        ExcelBuffer.AddColumn('Run Date: ' + FORMAT(CurrentDateTime), FALSE, '', False, TRUE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.NewRow;
        ExcelBuffer.NewRow;
        ExcelBuffer.AddColumn('Agreement Name', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);//SRBC-424
        ExcelBuffer.AddColumn('Payee/Payer', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        //SRBC-411 Start
        // ExcelBuffer.AddColumn('Building Abbreviation', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        // ExcelBuffer.AddColumn('Unit Abbreviation', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Building', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Unit', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        //SRBC-411 Start
        ExcelBuffer.AddColumn('Charge Date', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Charge Amount', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Charge Ref #', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Account Number', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Account Description', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Payment Date', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Payment Amount', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Payment Type', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Payment Ref #', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Payment Applied Date', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Payment Amount Applied to Charge', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Deposit Date', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);//SRBC-366
        ExcelBuffer.AddColumn('Deposit #', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);//SRBC-366
        ExcelBuffer.AddColumn('Prepay Payment Type', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Charge Status', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Charge Comments', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('NSF', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);//SRBC-366  
        ExcelBuffer.AddColumn('Charge Entry No', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Charge Document No', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Payment Entry No', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Payment Document No', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('Remaining Amount to Apply', FALSE, '', TRUE, FALSE, FALSE, '', ExcelBuffer."Cell Type"::Text);
    end;

    local procedure ExcelRowLines()
    var
        GL_Account: Record "G/L Account";
        Agreement: Record Agreements;
        Location_Code: Record "Dimension Value";
        Studio_Code: Record "Dimension Value";
    begin
        Clear(Payee_Payer);//SRBC-424
        if Customer_gRec.Get(CustLedgerEntry."Customer No.") then;//SRBC-424
        SetDimensionAbbreviation('LOC', CustLedgerEntry."Global Dimension 1 Code", Building_Abbreviation);
        SetDimensionAbbreviation('STUDIO', CustLedgerEntry."Global Dimension 2 Code", Unit_Abbreviation);
        Contact.Reset();
        Contact.SetRange("CRM Contact ID", CustLedgerEntry.License);
        if Contact.FindFirst() then
            Payee_Payer := Contact.Name;
        if GL_Account.Get(CustLedgerEntry."Bal. Account No.") then;
        if Agreement.Get(CustLedgerEntry."Agreement ID") then;
        CustLedgerEntry.CalcFields(Amount, "Remaining Amount", "Original Amount");
        if (CustLedgerEntry."Remaining Amount" = 0) then begin
            FindApplnEntriesDtldtLedgEntry()
        end else if (CustLedgerEntry."Remaining Amount" <> 0) and (CustLedgerEntry."Remaining Amount" = CustLedgerEntry."Original Amount") then begin
            WriteToExcelNonAppliedEntries()
        end else if (CustLedgerEntry."Remaining Amount" <> 0) and (CustLedgerEntry."Remaining Amount" <> CustLedgerEntry."Original Amount") then begin
            FindApplnEntriesDtldtLedgEntry();
            WriteToExcelNonAppliedEntries()
        end;
    end;

    local procedure SetDimensionAbbreviation(DimCode: Code[20]; DimValue: Code[20]; var Abbreviation: Text[100])
    var
        DimTable: Record "Dimension Value";
        Position: Integer;//SRBC-411
    begin
        DimTable.Reset();
        DimTable.SetRange("Code", DimValue);
        DimTable.SetFilter("Dimension Code", DimCode);
        //SRBC-411 Start
        // if DimTable.FindFirst() then
        //     Abbreviation := DimTable.Name;

        if DimTable.FindFirst() then begin
            Abbreviation := DimTable.Name;
            if DimCode = 'STUDIO' then begin
                Position := Abbreviation.LastIndexOf('-');
                if Position <> 0 then
                    Abbreviation := CopyStr(Abbreviation, Position + 1);
            end;
        end;
        //SRBC-411 End
    end;

    local procedure FindApplnEntriesDtldtLedgEntry()
    begin
        DtldCustLedgEntry1.Reset();
        DtldCustLedgEntry1.SetCurrentKey("Cust. Ledger Entry No.");
        DtldCustLedgEntry1.SetRange("Cust. Ledger Entry No.", CustLedgerEntry."Entry No.");
        DtldCustLedgEntry1.SetRange("Entry Type", DtldCustLedgEntry1."Entry Type"::Application);
        DtldCustLedgEntry1.SetRange(Unapplied, false);
        if DtldCustLedgEntry1.FindSet() then begin
            RepeatCount := 0;
            repeat
                if DtldCustLedgEntry1."Cust. Ledger Entry No." = DtldCustLedgEntry1."Applied Cust. Ledger Entry No." then begin
                    DtldCustLedgEntry2.Reset();
                    DtldCustLedgEntry2.SetCurrentKey("Applied Cust. Ledger Entry No.", "Entry Type");
                    DtldCustLedgEntry2.SetRange("Applied Cust. Ledger Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                    DtldCustLedgEntry2.Setfilter("Cust. Ledger Entry No.", '<>%1', DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                    DtldCustLedgEntry2.SetRange("Entry Type", DtldCustLedgEntry2."Entry Type"::Application);
                    DtldCustLedgEntry2.SetRange(Unapplied, false);
                    if DtldCustLedgEntry2.FindSet() then
                        CountDtldCustLedgEntry2 := DtldCustLedgEntry2.Count;
                    repeat
                        if DtldCustLedgEntry2."Cust. Ledger Entry No." <> DtldCustLedgEntry2."Applied Cust. Ledger Entry No." then begin
                            RepeatCount := RepeatCount + 1;
                            if CountDtldCustLedgEntry2 >= RepeatCount then begin
                                AppliedCustLedgEntry.Reset();
                                AppliedCustLedgEntry.SetCurrentKey("Entry No.");
                                AppliedCustLedgEntry.SetRange("Entry No.", DtldCustLedgEntry2."Cust. Ledger Entry No.");
                                if AppliedCustLedgEntry.FindFirst() then
                                    AppliedCustLedgEntry.Mark(true);
                                AppliedCustLedgEntry.CalcFields(Amount);
                                WriteToExcelAppliedEntries(DtldCustLedgEntry2, false)
                            end;
                        end;
                    until DtldCustLedgEntry2.Next() = 0;
                end else begin
                    AppliedCustLedgEntry.Reset();
                    AppliedCustLedgEntry.SetCurrentKey("Entry No.");
                    AppliedCustLedgEntry.SetRange("Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                    if AppliedCustLedgEntry.FindFirst() then
                        AppliedCustLedgEntry.Mark(true);
                    AppliedCustLedgEntry.CalcFields(Amount);
                    WriteToExcelAppliedEntries(DtldCustLedgEntry1, true)
                end;

            until DtldCustLedgEntry1.Next() = 0;
        end;
    end;
    //SRBC-366 Start
    local procedure WriteToExcelAppliedEntries(DtldEntry: Record "Detailed Cust. Ledg. Entry"; IsDCLEAmountPositive: Boolean)
    begin
        ExcelBuffer.NewRow;
        //ExcelBuffer.AddColumn(CustLedgerEntry."Customer Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);//SRBC-424
        ExcelBuffer.AddColumn(Customer_gRec.Name, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);//SRBC-424
        ExcelBuffer.AddColumn(Payee_Payer, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(Building_Abbreviation, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(Unit_Abbreviation, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(AppliedCustLedgEntry."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(AppliedCustLedgEntry.Amount, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn(AppliedCustLedgEntry."External Document No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(AppliedCustLedgEntry."Bal. Account No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn(AppliedCustLedgEntry."Account Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CustLedgerEntry."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(Abs(CustLedgerEntry.Amount), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn(CustLedgerEntry."Charge/Payment Type", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CustLedgerEntry."External Document No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(DtldEntry."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        If IsDCLEAmountPositive then
            ExcelBuffer.AddColumn(DtldEntry.Amount, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number)
        else
            ExcelBuffer.AddColumn(Abs(DtldEntry.Amount), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        //SRBC-366 Start
        ExcelBuffer.AddColumn(Format(CustLedgerEntry."Deposit date"), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(CustLedgerEntry."Deposit No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        //SRBC-366 End
        ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(AppliedCustLedgEntry."Payment Status", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        Sr_DescriptionLength := STRLEN(AppliedCustLedgEntry."Sr_Description");
        If Sr_DescriptionLength > 250 then begin
            SR_Description250 := COPYSTR(AppliedCustLedgEntry."Sr_Description", 1, 250);
            ExcelBuffer.AddColumn(SR_Description250, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        end else
            ExcelBuffer.AddColumn(AppliedCustLedgEntry.Sr_Description, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(Format(CustLedgerEntry.NSF), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);//SRBC-366
        // ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);//SRBC-366
        ExcelBuffer.AddColumn(AppliedCustLedgEntry."Entry No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(AppliedCustLedgEntry."Document No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CustLedgerEntry."Entry No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CustLedgerEntry."Document No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
    end;

    local procedure WriteToExcelNonAppliedEntries()
    begin
        ExcelBuffer.NewRow;
        // ExcelBuffer.AddColumn(CustLedgerEntry."Customer Name", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);//SRBC-424
        ExcelBuffer.AddColumn(Customer_gRec.Name, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);//SRBC-424
        ExcelBuffer.AddColumn(Payee_Payer, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(Building_Abbreviation, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(Unit_Abbreviation, false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CustLedgerEntry."Posting Date", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(Abs(CustLedgerEntry.Amount), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        ExcelBuffer.AddColumn(CustLedgerEntry."Charge/Payment Type", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CustLedgerEntry."External Document No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
        //SRBC-366 Start
        ExcelBuffer.AddColumn(Format(CustLedgerEntry."Deposit date"), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Date);
        ExcelBuffer.AddColumn(CustLedgerEntry."Deposit No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        //SRBC-366 End
        ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(Format(CustLedgerEntry.NSF), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);  //SRBC-366
        // ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);//SRBC-366
        ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn('', false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CustLedgerEntry."Entry No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(CustLedgerEntry."Document No.", false, '', false, false, false, '', ExcelBuffer."Cell Type"::Text);
        ExcelBuffer.AddColumn(Abs(CustLedgerEntry."Remaining Amount"), false, '', false, false, false, '', ExcelBuffer."Cell Type"::Number);
    end;

    var
        AppliedCustLedgEntry: Record "Cust. Ledger Entry";
        Contact: Record Contact;
        ExcelBuffer: Record "Excel Buffer" temporary;
        PostingDate: Text;
        Building_Abbreviation: Text;
        Unit_Abbreviation: Text;
        Payee_Payer: Text;
        DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
        CountDtldCustLedgEntry2: Integer;
        RepeatCount: Integer;
        Sr_DescriptionLength: Integer;
        SR_Description250: Text;
        Customer_gRec: Record Customer; //SRBC-424
}