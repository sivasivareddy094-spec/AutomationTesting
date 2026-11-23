//SRBC-481 - NT - 23042026 - Created this job queue codeunit to process data in edit delete table.
codeunit 50131 ProcessChargePaymentPayloadQue
{
    trigger OnRun()
    var
        ChargePaymentPayload: Record "Charge Payment Payload";
        EditDeleteTransaction: Codeunit EditDeleteTransaction;
    begin
        ChargePaymentPayload.SetRange("Queue Inserted", false);
        if ChargePaymentPayload.FindSet() then
            repeat
                EditDeleteTransaction.ProcessPayloadRecordIntoEditDelete(ChargePaymentPayload);
                ChargePaymentPayload."Queue Inserted" := true;
                ChargePaymentPayload.Modify();
            until ChargePaymentPayload.Next() = 0;
    end;
}