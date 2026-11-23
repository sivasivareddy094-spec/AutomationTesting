/// <summary>
/// Report Create Dataverse to BC (ID 50002).
/// </summary>
report 50002 "Create Dataverse to BC"
{
    ApplicationArea = All;
    UsageCategory = ReportsAndAnalysis;
    Caption = 'Create Dataverse to BC';
    ProcessingOnly = true;
    // dataset
    // {
    //     //dataitem(; "")
    //     //{
    //     //}
    // }
    trigger OnPreReport()
    var
        IntegrationTableMapping: Record "Integration Table Mapping";
    begin
        IntegrationTableMapping.Reset();
        IntegrationTableMapping.SetRange(Name, 'SALONBUILDING');
        if IntegrationTableMapping.FindFirst() then begin
            //repeat
            IntegrationTableMapping.SynchronizeNow(true);
            //until IntegrationTableMapping.Next() = 0;
        end;

    end;
    //requestpage
    //{
    //    layout
    //    {
    //        area(content)
    //        {
    //            group(GroupName)
    //            {
    //            }
    //        }
    //    }
    //    actions
    //    {
    //        area(processing)
    //        {
    //        }
    //    }
    //}
}
