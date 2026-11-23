codeunit 50132 "Scheduled Task Cleanup"
{
    Permissions = tabledata "Scheduled Task" = rimd;
    trigger OnRun()
    var
        ScheduledTask: Record "Scheduled Task";
    begin
        ScheduledTask.reset();
        ScheduledTask.SetFilter("SystemModifiedAt", '<%1', CurrentDateTime);
        if ScheduledTask.FindSet() then
            repeat
                ScheduledTask.Delete(true);
            until ScheduledTask.Next() = 0;
    end;
}