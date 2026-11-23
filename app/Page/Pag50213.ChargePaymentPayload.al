//SRBC-481 - NT - 10042026 - Created ProcessPayload action to insert data in edit delete table. 
page 50213 "Charge Payment Payload List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Charge Payment Payload";

    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the value of the Entry No. field.', Comment = '%';
                }
                field("Created DateTime"; Rec."Created DateTime")
                {
                    ToolTip = 'Specifies the value of the Created DateTime field.', Comment = '%';
                }
                field("Procedure Name"; Rec."Procedure Name")
                {
                    ToolTip = 'Specifies the value of the Procedure Name field.', Comment = '%';
                }
                field("Queue Inserted"; Rec."Queue Inserted")
                {
                    ToolTip = 'Specifies the value of the Queue Inserted field.', Comment = '%';
                }
                field("Json Payload"; JsonText)
                {
                    MultiLine = true;
                    ToolTip = 'Specifies the value of the Json Payload field.', Comment = '%';
                }
            }
        }
        area(Factboxes)
        {

        }
    }

    actions
    {
        area(Processing)
        {
            action(ActionName)
            {

                trigger OnAction()
                begin

                end;
            }//SRBC-481 Start NT09042026
            // action(ProcessPayload)
            // {
            //     Caption = 'Process Payload into edit delete table';
            //     Image = Process;
            //     ApplicationArea = All;
            //     trigger OnAction()
            //     var
            //         PayloadRec: Record "Charge Payment Payload";
            //         Processor: Codeunit 50119;
            //     begin
            //         CurrPage.SetSelectionFilter(PayloadRec);

            //         if not PayloadRec.FindSet() then
            //             Error('Please select at least one record.');
            //         repeat
            //             if not PayloadRec."Queue Inserted" then begin
            //                 Processor.ProcessPayloadRecordIntoEditDelete(PayloadRec);
            //                 PayloadRec."Queue Inserted" := true;
            //                 PayloadRec.Modify();
            //             end;
            //         until PayloadRec.Next() = 0;
            //         Message('Payload processed successfully.');
            //     end;
            // }
            // action(ProcessPayload)
            // {
            //     Caption = 'Process Payload into edit delete table';
            //     Image = Process;
            //     ApplicationArea = All;

            //     trigger OnAction()
            //     // var
            //     //     PayloadRec: Record "Charge Payment Payload";
            //     //     Processor: Codeunit 50119;
            //     // begin
            //     //     PayloadRec.Reset();
            //     //     PayloadRec.SetRange("Queue Inserted", false);
            //     //     if not PayloadRec.FindSet() then
            //     //         Error('No records found to process.');
            //     //     repeat
            //     //         Processor.ProcessPayloadRecordIntoEditDelete(PayloadRec);
            //     //         PayloadRec."Queue Inserted" := true;
            //     //         PayloadRec.Modify();
            //     //     until PayloadRec.Next() = 0;
            //     //     Message('All pending payloads processed successfully.');
            //     // end;
            //     var
            //         JobQueEntry: Record "Job Queue Entry";
            //         InStr: InStream;
            //         JsonText: Text;
            //         JsonObject: JsonObject;
            //         JsonToken: JsonToken;
            //         JsonArray: JsonArray;
            //         JsonObject1: JsonObject;
            //         IslastRow: Boolean;
            //         SalonSetUp: Record "Salon Republic Setup";
            //     begin
            //         // Read JSON from BLOB
            //         Rec.CalcFields("Json Payload");
            //         Rec."Json Payload".CreateInStream(InStr, TextEncoding::UTF8);
            //         InStr.ReadText(JsonText);
            //         JsonObject.ReadFrom(JsonText);

            //         if JsonObject.Get('bulkinsert', JsonToken) then begin
            //             JsonArray := JsonToken.AsArray();

            //             if JsonArray.Count() > 0 then begin
            //                 JsonArray.Get(JsonArray.Count() - 1, JsonToken);
            //                 JsonObject1 := JsonToken.AsObject();

            //                 if JsonObject1.Get('islastrow', JsonToken) then
            //                     IslastRow := JsonToken.AsValue().AsBoolean();
            //             end;
            //         end;

            //         if not IslastRow then
            //             exit;
            //         SalonSetUp.Get();
            //         JobQueEntry.Reset();
            //         JobQueEntry.SetRange("Object Type to Run", JobQueEntry."Object Type to Run"::Codeunit);
            //         JobQueEntry.SetRange("Object ID to Run", 50131);

            //         if JobQueEntry.FindFirst() then begin
            //             if JobQueEntry.Status <> JobQueEntry.Status::"On Hold" then begin
            //                 JobQueEntry.Validate(Status, JobQueEntry.Status::"On Hold");
            //                 JobQueEntry.Modify(true);
            //             end;
            //             // JobQueEntry.Validate(Status, JobQueEntry.Status::Ready);
            //             JobQueEntry.Validate("Earliest Start Date/Time", CurrentDateTime + (SalonSetUp."Minute for RUN Charge/Payment" * 60 * 1000));
            //             JobQueEntry.Description := 'abcdefghijkl';
            //             JobQueEntry."Recurring Job" := true;
            //             JobQueEntry.Validate(Status, JobQueEntry.Status::Ready);
            //             JobQueEntry.Modify(true);
            //             //CODEUNIT.Run(CODEUNIT::MyCodeunit);
            //         end;

            //     end;

            // }
            // //SRBC-481 End NT09042026

        }
    }
    trigger OnAfterGetRecord()
    var
        OutStr: OutStream;
        InStr: InStream;
    begin
        Rec.Ascending(false);
        Rec.CalcFields("Json Payload");
        Rec."Json Payload".CreateInStream(InStr, TextEncoding::UTF8);
        InStr.ReadText(JsonText);
    end;

    var
        JsonText: Text;

}