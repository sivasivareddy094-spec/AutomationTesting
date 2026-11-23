//SRBC-479 SY 13022026 Created codeunit 
codeunit 50121 "Create Jouranl From Queue"
{
    trigger OnRun()
    begin
        EditDeleteTransaction.CreateChargeAndPaymentJournals();
    end;

    var
        EditDeleteTransaction: Codeunit EditDeleteTransaction;

}