page 50152 "API Page Log Details"
{
    APIGroup = 'APILogDetails';
    APIPublisher = 'Dataverse';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'apiLogDetails';
    DelayedInsert = true;
    EntityName = 'apilogdetail';
    EntitySetName = 'apilogdetails';
    PageType = API;
    SourceTable = "API Log Details";
    ODataKeyFields = SystemId;
    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(SystemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(EntryNo; Rec."Entry No.")
                {
                    Caption = 'EntryNo';
                }
                field(Time_stamp; Rec.Time_stamp)
                {
                    Caption = 'Time_stamp';
                }
                // field(LogLevel; Rec."Log Level")
                // {
                //     Caption = 'LogLevel';
                // }
                field(Environment; Rec.Environment)
                {
                    Caption = 'Environment';
                }
                // field(ServiceName; Rec."Service Name")
                // {
                //     Caption = 'ServiceName';
                // }
                // field(APIEndpoint; Rec."API Endpoint")
                // {
                //     Caption = 'APIEndpoint';
                // }
                field(HTTPMethod; Rec."HTTP Method")
                {
                    Caption = 'HTTPMethod';
                }
                // field(RequestID; Rec."Request ID")
                // {
                //     Caption = 'RequestID';
                // }
                // field(CorrelationID; Rec."Correlation ID")
                // {
                //     Caption = 'CorrelationID';
                // }
                // field(RequestPayload; Rec."Request Payload")
                // {
                //     Caption = 'RequestPayload';
                // }
                // field(ResponsePayload; Rec."Response Payload")
                // {
                //     Caption = 'ResponsePayload';
                // }
                // field(ResponseStatus; Rec."Response Status")
                // {
                //     Caption = 'ResponseStatus';
                // }
                // field(Latency; Rec."Latency(ms)")
                // {
                //     Caption = 'Latency(ms)';
                // }
                // field(SourceIP; Rec."Source IP")
                // {
                //     Caption = 'SourceIP';
                // }
                field(UserAgent; Rec."User Agent")
                {
                    Caption = 'UserAgent';
                }
                field(ErrorMessage; Rec."Error Message")
                {
                    Caption = 'ErrorMessage';
                }
                field(paymentType; Rec."Payment Type")
                {
                    Caption = 'Payment Type';
                }
                field(journalTemplateName; Rec."Journal Template Name")
                {
                    Caption = 'Journal Template Name';
                }
                field(journalBatchName; Rec."Journal Batch Name")
                {
                    Caption = 'Journal Batch Name';
                }
                field(genJnlLineNo; Rec."Gen Jnl Line No.")
                {
                    Caption = 'Line No.';
                }
                field(amount; Rec.Amount)
                {
                    Caption = 'Amount';
                }
            }
        }
    }

}
