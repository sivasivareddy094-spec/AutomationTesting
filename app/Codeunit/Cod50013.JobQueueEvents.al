codeunit 50013 "Job Queue Events"
{
    [EventSubscriber(ObjectType::Table, Database::"Job Queue Entry", OnAfterModifyEvent, '', false, false)]
    local procedure T472_OnAfterModifyEvent(var Rec: Record "Job Queue Entry")
    var
        JQEntry: Record "Job Queue Entry";
    begin
        //JQEntry.Reset();
        // Rec.SetRange(Description, 'CUSTLEDGERENTRIES - Dataverse synchronization job.');
        // Rec.SetRange("Object ID to Run", 5339);
        // if Rec.FindFirst() then begin
        //     if Rec.Status = Rec.Status::"On Hold with Inactivity Timeout" then begin
        //         //Rec.SetStatus(Rec.Status::Ready);
        //         Rec.Restart();
        //     end;
        // end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"CDS sr_bankingaccountinfo", OnAfterInsertEvent, '', false, false)]
    local procedure MyProcedure()
    begin
        RestartBankingAccInfoJQ;
    end;

    procedure RestartBankingAccInfoJQ()
    var
        JQEntry: Record "Job Queue Entry";
        JQLogEntry: Record "Job Queue Log Entry";
    begin
        JQEntry.Reset();
        JQEntry.SetRange("Object ID to Run", 5339);
        JQEntry.SetRange("Object Type to Run", JQEntry."Object Type to Run"::Codeunit);
        JQEntry.setfilter(Description, '%1', '@*BANKINGACCOUNTINFO*');
        JQEntry.SetFilter(Status, '%1|%2|%3', JQEntry.Status::"On Hold with Inactivity Timeout", JQEntry.Status::Error, JQEntry.Status::Ready);
        if JQEntry.FindFirst() then begin
            JQLogEntry.Reset();
            JQLogEntry.SetRange(ID, JQEntry.ID);
            if JQLogEntry.FindLast() then begin
                if JQLogEntry.Status <> JQLogEntry.Status::"In Process" then begin
                    JQEntry.Restart();
                    JQEntry.Modify();
                end;
            end;

        end;
    end;

    procedure RestartCLEJobQueue()
    var
        JQEntry: Record "Job Queue Entry";
        JQLogEntry: Record "Job Queue Log Entry";
    begin
        JQEntry.Reset();
        JQEntry.SetRange("Object ID to Run", 5339);
        JQEntry.SetRange("Object Type to Run", JQEntry."Object Type to Run"::Codeunit);
        JQEntry.setfilter(Description, '%1', '@*Ledger*');
        JQEntry.SetFilter(Status, '%1|%2|%3', JQEntry.Status::"On Hold with Inactivity Timeout", JQEntry.Status::Error, JQEntry.Status::Ready);
        if JQEntry.FindFirst() then begin
            JQLogEntry.Reset();
            JQLogEntry.SetRange(ID, JQEntry.ID);
            if JQLogEntry.FindLast() then begin
                if JQLogEntry.Status <> JQLogEntry.Status::"In Process" then begin
                    JQEntry.Restart();
                    JQEntry.Modify();
                end;
            end;
        end;
    end;

    procedure RestartCDSAgreementsJQ()
    var
        JQEntry: Record "Job Queue Entry";
        JQLogEntry: Record "Job Queue Log Entry";
    begin
        JQEntry.Reset();
        JQEntry.SetRange("Object ID to Run", 5339);
        JQEntry.SetRange("Object Type to Run", JQEntry."Object Type to Run"::Codeunit);
        JQEntry.setfilter(Description, '%1', '@*agreements*');
        JQEntry.SetFilter(Status, '%1|%2|%3', JQEntry.Status::"On Hold with Inactivity Timeout", JQEntry.Status::Error, JQEntry.Status::Ready);
        if JQEntry.FindFirst() then begin
            JQLogEntry.Reset();
            JQLogEntry.SetRange(ID, JQEntry.ID);
            if JQLogEntry.FindLast() then begin
                if JQLogEntry.Status <> JQLogEntry.Status::"In Process" then begin
                    JQEntry.Restart();
                    JQEntry.Modify();
                end;
            end;

        end;
    end;


}
