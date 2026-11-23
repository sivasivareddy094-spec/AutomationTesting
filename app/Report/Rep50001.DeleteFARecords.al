report 50001 "Delete FA Records"
{
    ApplicationArea = All;
    Caption = 'Delete FA Records';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    Permissions = tabledata "FA Ledger Entry" = RIMD;

    dataset
    {
    }
    trigger OnPreReport()
    var
        FAasset: Record "Fixed Asset";
        count: Integer;
        FAledgerEntries: Record "FA Ledger Entry";
    begin
        // FAasset.Reset();
        // if FAasset.FindSet then begin
        //     count := 0;
        //     repeat
        //         count += 1;
        //         FAasset.Delete;
        //     until FAasset.Next = 0;
        //     Message('Records - %1', count);
        // end;
        FAledgerEntries.Reset();
        if FAledgerEntries.FindSet then begin
            count := 0;
            repeat
                count += 1;
                FAledgerEntries.Delete;
            until FAledgerEntries.Next = 0;
            Message('Records - %1', count);
        end;
    end;

}
