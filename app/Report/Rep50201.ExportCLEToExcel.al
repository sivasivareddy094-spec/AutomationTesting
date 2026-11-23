//SRBC-444 - 25092025- PS -  Develop Export to Excel Report to check sync between CLE and Account Ledger Table

report 50201 "Export CLE To Excel"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    Caption = 'Export CLE to Excel';

    dataset
    {
        dataitem(CLE; "Cust. Ledger Entry")
        {
            RequestFilterFields = "Posting Date"; // 202511003
            DataItemTableView = sorting("Entry No.");

            trigger OnPreDataItem()
            begin
                TempExcelBuf.DeleteAll(); //20251103
                CreateExcelHeader();
                Message(Format(CLE.Count));
            end;

            trigger OnAfterGetRecord()
            var
                CDSRec: Record "CDS sr_accountledger";
            begin
                //--> Start 20251103
                TempExcelBuf.NewRow();
                TempExcelBuf.AddColumn(Format(SystemCreatedAt), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                TempExcelBuf.AddColumn(Format("Posting Date"), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Date);
                TempExcelBuf.AddColumn("Entry No.", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                TempExcelBuf.AddColumn("Schedule Charges And Payment", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                TempExcelBuf.AddColumn("Queue Table Entry No.", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text); //20251103
                CLE.CalcFields(Amount, "Remaining Amount");
                TempExcelBuf.AddColumn(Format(Amount), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                TempExcelBuf.AddColumn(Format("Remaining Amount"), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                TempExcelBuf.AddColumn("Payment Status", false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text); //20251103
                CDSRec.Reset();
                CDSRec.SetRange(sr_bccustomerledgerentryno, "Entry No.");
                if CDSRec.FindFirst() then begin
                    TempExcelBuf.AddColumn(CDSRec.sr_bccustomerledgerentryno, false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                    TempExcelBuf.AddColumn(Format(CDSRec.sr_amount), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                    TempExcelBuf.AddColumn(Format(CDSRec.sr_remainingamount), false, '', false, false, false, '', TempExcelBuf."Cell Type"::Number);
                    TempExcelBuf.AddColumn(CDSRec.sr_paymentstatus, false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text); //20251103
                end else begin
                    TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                    TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                    TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text);
                    TempExcelBuf.AddColumn('', false, '', false, false, false, '', TempExcelBuf."Cell Type"::Text); //20251103
                end;
            end;

            trigger OnPostDataItem()
            begin
                ExportToExcel();
            end;
        }
    }

    requestpage
    {
        layout
        {
            area(content)
            {
            }
        }
    }

    var
        TempExcelBuf: Record "Excel Buffer" temporary;

    local procedure CreateExcelHeader()
    begin
        TempExcelBuf.NewRow();
        TempExcelBuf.AddColumn('Created Date', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        TempExcelBuf.AddColumn('Posting Date', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        TempExcelBuf.AddColumn('Entry No', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        TempExcelBuf.AddColumn('Schedule Charges And Payment', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        TempExcelBuf.AddColumn('Queue Table Entry No.', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        TempExcelBuf.AddColumn('Amount', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        TempExcelBuf.AddColumn('Remaining Amount', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        TempExcelBuf.AddColumn('Payment Status', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        TempExcelBuf.AddColumn('BC Cust Ledg Entry No', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        TempExcelBuf.AddColumn('CDS Amount', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        TempExcelBuf.AddColumn('CDS Remaining Amount', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
        TempExcelBuf.AddColumn('CDS Payment Status', false, '', true, false, false, '', TempExcelBuf."Cell Type"::Text);
    end;

    local procedure ExportToExcel()
    begin
        TempExcelBuf.CreateNewBook('CLE_Export');
        TempExcelBuf.SetFriendlyFilename('Export_CLE_to_Excel');
        TempExcelBuf.WriteSheet('CLE_Report', CompanyName, UserId);
        TempExcelBuf.CloseBook();
        TempExcelBuf.OpenExcel();
    end;
}
