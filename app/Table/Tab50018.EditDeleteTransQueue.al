//SRBC-378 Created table "Edit Delete Transactions Queue"
//         - 07082025 - SY - Created field "Running Balance Calculation"
//SRBC-384 - 15072025 - AM - added new fields "Account Type", "Account No." ,"Document Type",Sr_Description,"From Power Flow","Bal. Account No.",Bal_Account_Type
//                           License,"Charge Payment Type","Payment Method Code","Banking Account Info",Epayment_Schedule
//SRBC-439 - 15102025 - SY - Added field - "Edit Delete Failed"
//SRBC-439 - 12012026 - AM - Added field - field(38; "Refund Transactions"; Boolean)
//SRBC-455 - 27012026 - AM - Added field - Re-Apply CLE.
//SRBC-479 - 13022026 - SY - Created field - "Conv. Fee Gnl. Creation" & "Conv. Fee Gnl. Posted"
//SRBC-488 - 13042026 - SY - Increased length of field-Sr_Description from 100 to 2048
//SRBC-352 - 29042026 - AM - Added field - frequency
table 50018 "Edit Delete Transactions Queue"
{
    DataClassification = ToBeClassified;
    fields
    {
        field(1; "Entry No."; Integer)
        {
            DataClassification = ToBeClassified;
            AutoIncrement = true;
        }
        field(2; "CLE Entry No."; Integer) { DataClassification = ToBeClassified; }
        field(3; "Edit Transaction"; Boolean) { DataClassification = ToBeClassified; }
        field(4; "Delete Transaction"; Boolean) { DataClassification = ToBeClassified; }
        field(5; "Edited Amount"; Decimal) { DataClassification = ToBeClassified; }
        field(6; Unapplied; Boolean) { DataClassification = ToBeClassified; }
        field(7; Reverse; Boolean) { DataClassification = ToBeClassified; }
        field(8; "No. of attempts"; Integer)
        {
            Caption = 'No. of Retry Attempts';
            DataClassification = ToBeClassified;
        }
        field(9; "Gnl. Creation"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(10; "Gnl. Posted"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(11; "Document No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(12; "Template Name"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Batch Name"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(14; Exclude; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Posting Date"; Date)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Error Message"; Text[2000])
        {
            DataClassification = ToBeClassified;
        }
        field(17; Reference; Code[35])
        {
            DataClassification = ToBeClassified;
        }
        field(18; Notes; Text[2048])
        {
            DataClassification = ToBeClassified;
        }
        //SRBC-384 - Start 
        field(19; "Account Type"; Enum "Gen. Journal Account Type")
        {
            DataClassification = ToBeClassified;
        }
        field(20; "Account No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(21; "Document Type"; Enum "Gen. Journal Document Type")
        {
            DataClassification = ToBeClassified;
        }
        // field(22; Sr_Description; Text[100])//SRBC-488 
        field(22; Sr_Description; Text[2048])//SRBC-488 
        {
            DataClassification = ToBeClassified;
        }
        field(23; "From Power Flow"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(24; "Bal. Account No."; Code[20])
        {
            DataClassification = ToBeClassified;
        }
        field(25; Bal_Account_Type; Enum "Gen. Journal Account Type")
        {
            DataClassification = ToBeClassified;
        }
        field(26; License; Guid)
        {
            DataClassification = ToBeClassified;
        }
        field(27; "Charge Payment Type"; Code[50])
        {
            DataClassification = ToBeClassified;
        }
        field(28; "Payment Method Code"; Code[10])
        {
            DataClassification = ToBeClassified;
        }
        field(29; "Banking Account Info"; Guid)
        {
            DataClassification = ToBeClassified;
        }
        field(30; Epayment_Schedule; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(31; Amount; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(32; "External Document No."; Code[35])
        {
            DataClassification = ToBeClassified;
        }
        field(33; "Entry Type"; Option)
        {
            OptionMembers = " ",Payment,Charge;
        }
        field(34; "Schedule Charges And Payment"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(35; "Conv. Fee"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        //SRBC-384 - End
        //SRBC-378 Start 
        field(36; "Running Balance Calculation"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        //SRBC-378 End
        //SRBC-439 Start
        field(37; "Edit Delete Failed"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        //SRBC-439 End
        //SRBC-455 Start
        field(38; "Refund Transactions"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(39; "Re-Apply CLE"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        //SRBC-455 End
        //SRBC-479 Start
        field(40; "Conv. Fee Gnl. Creation"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(41; "Conv. Fee Gnl. Posted"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        //SRBC-479 End
        field(42; Frequency; Enum Frequency) //SRBC-352 28042026
        {
            DataClassification = ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Entry No.")
        {
            Clustered = true;
        }
    }
}