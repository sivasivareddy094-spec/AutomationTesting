//SRBC-298 - SY - 23042025 - Created table this table for API Request Log
//SRBC-412 - LB - 19082025 - Added fields - AccountNo, ConvenienceFee, PostingDate, Bal Account No., chargepaymenttype, License id, Banking Acc Info, CLE Entry No.
//SRBC-412 - NT - 19082025 - Added fields - Acc Ledger Id, Conv fee Acc Ledger Id, Procedure Name, Returnvalue Description, BalAccType
//SRBC-448 - NT&LB - 11072025 - Added a field Response Message to store API response.
//SRBC-412 - SY - 26052026 - Added field "Json Payload" for insert payload in this field as text
//SRBC-509 - AM - 12082026 - Changed the field lenght of error msg from 250 to 1024
table 50151 "API Log Details"
{
    DataClassification = ToBeClassified;
    Caption = 'API Log Details';
    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'Entry No.';
            Description = 'Primary Key,auto-incremented';
            AutoIncrement = true;
        }
        field(2; Time_stamp; DateTime)
        {
            DataClassification = ToBeClassified;
            Caption = 'Timestamp';
            Description = 'Date and time of log entry';
        }
        field(3; "Log Level"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'Log Level';
            OptionCaption = 'Info,Debug,Error,Warn';
            OptionMembers = Info,Debug,Error,Warn;
            Description = 'Values:Info,Debug,Error,Warn';
        }
        field(4; Environment; Code[20])
        {
            DataClassification = ToBeClassified;
            Caption = 'Environment';
            Description = 'E.g.,PROD,UAT,DEV';
        }
        field(5; "Service Name"; Code[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Service Name';
            Description = 'Which internal service made the call';
        }
        field(6; "API Endpoint"; Text[250])
        {
            DataClassification = ToBeClassified;
            Caption = 'API Endpoint';
            Description = 'API URI that was hit';
        }
        field(7; "HTTP Method"; Option)
        {
            DataClassification = ToBeClassified;
            Caption = 'HTTP Method';
            OptionCaption = 'GET,POST,PUT,DELETE';
            OptionMembers = GET,POST,PUT,DELETE;
            Description = 'Values:GET,POST,PUT,DELETE';
        }
        field(8; "Request ID"; Code[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Request ID';
            Description = 'Unique request ID';
        }
        field(9; "Correlation ID"; Code[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Correlation ID';
            Description = 'For distributed tracing';
        }
        field(10; "Request Payload"; Blob)
        {
            DataClassification = ToBeClassified;
            Caption = 'Request Payload';
            Description = 'Store as JSON string';
        }
        field(11; "Response Payload"; Blob)
        {
            DataClassification = ToBeClassified;
            Caption = 'Response Payload';
            Description = 'Store as JSON string';
        }
        field(12; "Response Status"; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'Response Status';
            Description = 'HTTP status code';
        }
        field(13; "Latency(ms)"; Integer)
        {
            DataClassification = ToBeClassified;
            Caption = 'Latency(ms)';
            Description = 'Request duration in milliseconds';
        }
        field(14; "Source IP"; Code[50])
        {
            DataClassification = ToBeClassified;
            Caption = 'Source IP';
            Description = 'Originating IP of the request';
        }
        field(15; "User Agent"; Text[100])
        {
            DataClassification = ToBeClassified;
            Caption = 'User Agent';
            Description = 'User agent string';
        }

        // field(16; "Error Message"; Text[250]) //SRBC-509
        field(16; "Error Message"; Text[2048]) //SRBC-509
        {
            DataClassification = ToBeClassified;
            Caption = 'Error Message';
            Description = 'Error info if applicable';
        }
        field(17; "Payment Type"; Enum PaymentType)
        {
            DataClassification = ToBeClassified;
            Caption = 'Payment Type';
            Description = 'For which functionality log created';
        }
        field(18; "Journal Template Name"; Code[10])
        {
            Caption = 'Journal Template Name';
        }
        field(19; "Journal Batch Name"; Code[10])
        {
            Caption = 'Journal Batch Name';
        }
        field(20; "Gen Jnl Line No."; Integer)
        {
            Caption = 'Line No.';
        }
        field(21; Amount; Decimal)
        {
            Caption = 'Amount';
        }
        //SRBC-412 START
        field(22; AccountNo; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(23; ConvenienceFee; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(24; PostingDate; Date)
        {
            DataClassification = ToBeClassified;
        }

        field(26; "Bal Account No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(27; chargepaymenttype; Text[1024])
        {
            DataClassification = ToBeClassified;
        }
        field(28; "License id"; Guid)
        {
            DataClassification = ToBeClassified;
        }
        field(29; "Banking Acc Info"; Guid)
        {
            DataClassification = ToBeClassified;
        }
        field(30; "Acc Ledger Id"; Guid)
        {
            DataClassification = ToBeClassified;
        }
        field(31; "Conv fee Acc Ledger Id"; Guid)
        {
            DataClassification = ToBeClassified;
        }
        field(32; "Procedure Name"; Text[1024])
        {
            DataClassification = ToBeClassified;
        }
        field(33; "Returnvalue Description"; Text[1024])
        {
            DataClassification = ToBeClassified;
        }
        field(34; "BalAccType"; Text[1024])
        {
            DataClassification = ToBeClassified;
        }
        field(35; "CLE Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
        }
        //SRBC-412 END
        //SRBC-448 START
        field(36; "Response Message"; Text[250])
        {
            DataClassification = ToBeClassified;
        }
        field(37; "Json Payload"; Blob) { DataClassification = ToBeClassified; Subtype = Memo; }//SRBC-412
        //SRBC-448 END
    }
    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }

    fieldgroups
    {
        // Add changes to field groups here
    }

    var
        myInt: Integer;

    trigger OnInsert()
    begin
    end;

    trigger OnModify()
    begin
    end;

    trigger OnDelete()
    begin
    end;

    trigger OnRename()
    begin
    end;
}