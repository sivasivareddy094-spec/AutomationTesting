//SRBC-476 - AM - 13012026 - Created this report to compare Agreement Schedule and Agreement Schedule Dataverse with primary key Agreement Schedule id
report 50202 "Compare Agreement Schedule"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;

    dataset
    {
        dataitem(Integer; Integer)
        {
            DataItemTableView = sorting(Number) where(Number = filter(1));

            trigger OnAfterGetRecord()
            var
                CRMIntegrationMgmt: Codeunit "CRM Integration Management";
            begin
                if not CRMIntegrationMgmt.IsCDSIntegrationEnabled() then
                    Error('CDS Integration is Required');
                AgreementScheduleDataverse.Reset();
                if not IsNullGuid(AgreementId_gGuid) then begin
                    AgreementScheduleDataverse.SetFilter(sr_agreementid, AgreementId_gGuid);
                end;
                if not IsNullGuid(AgreementScheduleId_gGuid) then begin
                    AgreementScheduleDataverse.SetFilter(sr_agreementscheduleId, AgreementScheduleId_gGuid);
                end;
                if AgreementScheduleDataverse.FindSet() then
                    repeat
                        AgreementSchedule.Reset();
                        if AgreementSchedule.Get(AgreementScheduleDataverse.sr_agreementscheduleId) then
                            MakeExcelBody_lFnc(true)
                        else
                            MakeExcelBody_lFnc(false);
                    until AgreementScheduleDataverse.Next() = 0;
            end;


        }
    }


    requestpage
    {
        AboutTitle = 'Teaching tip title';
        AboutText = 'Teaching tip content';
        layout
        {
            area(Content)
            {
                group(Options)
                {
                    field(AgreementId; AgreementId_gGuid)
                    {
                        ApplicationArea = All;
                        Caption = 'Agreement ID';
                        ToolTip = 'Select Agreement ID to compare';
                    }
                    field(AgreementScheduleId; AgreementScheduleId_gGuid)
                    {
                        ApplicationArea = All;
                        Caption = 'Agreement Schedule ID';
                        ToolTip = 'Select Agreement Schedule ID to compare';
                    }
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
        MakeExcelHeader_lFnc();
    end;


    trigger OnPostReport()
    begin
        ExcelBuffer_gTmpRec.CreateNewBook('Agreement Schedule Compare');
        ExcelBuffer_gTmpRec.WriteSheet('Data', CompanyName, UserId);
        ExcelBuffer_gTmpRec.CloseBook();
        ExcelBuffer_gTmpRec.SetFriendlyFilename('Agreement_Schedule_Compare.xlsx');
        ExcelBuffer_gTmpRec.OpenExcel();
    end;

    local procedure MakeExcelHeader_lFnc()
    begin
        //Addind header for Dataverse and BC table
        ExcelBuffer_gTmpRec.NewRow();
        ExcelBuffer_gTmpRec.AddColumn('Agreement Schedule Dataverse', false, '', true, false, false, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('', false, '', true, false, false, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Agreement Schedule', false, '', true, false, false, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('', false, '', true, false, false, '', ExcelBuffer_gTmpRec."Cell Type"::Text);

        ExcelBuffer_gTmpRec.NewRow();
        ExcelBuffer_gTmpRec.AddColumn('Agreement Schedule ID Dataverse', false, '', true, false, false, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Agreement ID Dataverse', false, '', true, false, false, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Agreement Schedule ID', false, '', true, false, false, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn('Agreement ID', false, '', true, false, false, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
    end;

    local procedure MakeExcelBody_lFnc(BCExist: Boolean)
    var
        myInt: Integer;
    begin
        ExcelBuffer_gTmpRec.NewRow;

        ExcelBuffer_gTmpRec.AddColumn(Format(AgreementScheduleDataverse.sr_agreementscheduleId), FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        ExcelBuffer_gTmpRec.AddColumn(Format(AgreementScheduleDataverse.sr_agreementid), FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        if BCExist then begin
            ExcelBuffer_gTmpRec.AddColumn(Format(AgreementSchedule.sr_agreementscheduleId), FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
            ExcelBuffer_gTmpRec.AddColumn(Format(AgreementSchedule.sr_agreementid), FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        end else begin
            ExcelBuffer_gTmpRec.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
            ExcelBuffer_gTmpRec.AddColumn('', FALSE, '', FALSE, FALSE, FALSE, '', ExcelBuffer_gTmpRec."Cell Type"::Text);
        end;

    end;


    var
        AgreementSchedule: Record "Agreement Schedule";
        AgreementScheduleDataverse: Record "CDS sr_agreementschedule";
        ExcelBuffer_gTmpRec: Record "Excel Buffer" temporary;
        AgreementId_gGuid: Guid;
        AgreementScheduleId_gGuid: Guid;

}