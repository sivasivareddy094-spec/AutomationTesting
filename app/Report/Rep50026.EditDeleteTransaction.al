//SRBC-378
//SRBC-455 - AM - 28012026 - Did changes in the Trigger OnPreDataItem
report 50026 "Edit Delete Transaction"
{
    UsageCategory = ReportsAndAnalysis;
    ApplicationArea = All;
    ProcessingOnly = true;
    dataset
    {
        dataitem(Integer; Integer)
        {
            DataItemTableView = sorting(Number) where(Number = filter(1));
            trigger OnPreDataItem()
            var
                EditDeleteTransaction: Codeunit EditDeleteTransaction;
            begin
                EditDeleteTransaction.EditDeleteTransaction();
                Codeunit.Run(50126); //SRBC-455
            end;
        }
    }
}