//SRBC-448 - NT&LB - 11072025 - Added a field Response Message to store API response.
//SRBC-538 - NU - Added field Response status and Response Message
page 50151 "API Log Details"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "API Log Details";
    Caption = 'API Log Details';
    Editable = false;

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
                field(Time_stamp; Rec.Time_stamp)
                {
                    ToolTip = 'Specifies the value of the Time Stamp field.', Comment = '%';
                }
                field("User Agent"; Rec."User Agent")
                {
                    ToolTip = 'Specifies the value of the User Agent field.', Comment = '%';
                    Caption = 'User ID';
                }
                field("Error Message"; Rec."Error Message")
                {
                    ToolTip = 'Specifies the value of the Error Message field.', Comment = '%';
                }
                field("Journal Template Name"; Rec."Journal Template Name")
                {
                    ToolTip = 'Specifies the value of the Journal Template Name field.', Comment = '%';
                }
                field("Journal Batch Name"; Rec."Journal Batch Name")
                {
                    ToolTip = 'Specifies the value of the Journal Batch Name field.', Comment = '%';
                }
                field("Gen Jnl Line No."; Rec."Gen Jnl Line No.")
                {
                    ToolTip = 'Specifies the value of the Line No. field.', Comment = '%';
                }
                field("Procedure Name"; Rec."Procedure Name")
                {
                    ToolTip = 'Specifies the procedure or process name that generated this transaction.', Comment = '%';
                }
                field("Returnvalue Description"; Rec."Returnvalue Description")
                {
                    ToolTip = 'Specifies the description of the return value received from the payment process.', Comment = '%';
                }
                field("CLE Entry No."; Rec."CLE Entry No.")
                {
                    ToolTip = 'Specifies Cust. Ledger Entry No.', Comment = '%';
                }
                //SRBC - 412 END
                //SRBC-538 Start
                field("Response Status"; Rec."Response Status")
                {
                    ToolTip = 'Specifies the value of the Response Status field.', Comment = '%';
                }
                field("Response Message"; Rec."Response Message")
                {
                    ToolTip = 'Specifies the value of the Response Message field.', Comment = '%';
                }
                //SRBC-538 End
                //SRBC-448 START
                field("Json Payload"; JsonText)
                {
                    MultiLine = true;
                    ToolTip = 'Specifies the value of the Json Payload field.', Comment = '%';
                }
                //SRBC-448 END

            }
        }
    }
    trigger OnOpenPage()
    begin
        Rec.Ascending(false);
    end;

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