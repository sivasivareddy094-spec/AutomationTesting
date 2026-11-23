report 50007 "Job Que Restart"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    UseRequestPage = false;
    dataset
    {
        dataitem(Integer; Integer)
        {
            DataItemTableView = sorting(Number) where(Number = filter(1));
            trigger OnAfterGetRecord()
            var
                JobQueueEntry: Record "Job Queue Entry";
            begin
                JobQueueEntry.Reset();
                JobQueueEntry.SetFilter("Object Type to Run", '%1|%2', JobQueueEntry."Object Type to Run"::Codeunit, JobQueueEntry."Object Type to Run"::Report);
                JobQueueEntry.SetFilter("Object ID to Run", '%1|%2|%3|%4|%5|%6|%7|%8|%9', 5339, 50009, 50113, 50200, 51001, 52000, 52002, 52003, 52004);
                JobQueueEntry.SetFilter(Status, '%1|%2', JobQueueEntry.Status::"On Hold with Inactivity Timeout", JobQueueEntry.Status::Error);
                if JobQueueEntry.FindSet() then
                    repeat
                        //JobQueueEntry.SetStatus(JobQueueEntry.Status::Ready);
                        JobQueueEntry.Restart();
                    until JobQueueEntry.Next() = 0;
            end;
        }
    }
}