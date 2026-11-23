table 50110 "Temp Table"
{
    DataClassification = ToBeClassified;
    //TableType = Temporary;
    fields
    {
        field(1; "Document No."; Code[20]) { DataClassification = ToBeClassified; }
        field(2; "Line No."; Integer) { DataClassification = ToBeClassified; }
        field(3; "Account Name"; Text[100]) { DataClassification = ToBeClassified; }
        field(5; "Location Code"; Code[50]) { DataClassification = ToBeClassified; }
        field(6; Amount; Decimal) { DataClassification = ToBeClassified; }
        field(7; "Posting Date"; Date) { DataClassification = ToBeClassified; }
        field(8; "Entry No."; Integer)
        {
            //AutoIncrement = true;
            DataClassification = ToBeClassified;
        }
        field(10; Name; Text[50]) { DataClassification = ToBeClassified; }
        field(11; "Income/Balance"; Option)
        {
            Caption = 'Income/Balance';
            OptionCaption = 'Income Statement,Balance Sheet';
            OptionMembers = "Income Statement","Balance Sheet";
        }
        field(12; "Remaining Amount"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(13; "Deduction Security Deposit Amt"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(14; "Valid/Invalid"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
        field(15; "Security Deposit Held"; Decimal)
        {
            DataClassification = ToBeClassified;
        }
        field(16; "Security Deposit Refund"; Decimal) { DataClassification = ToBeClassified; }
        field(17; "Show/Hide"; Boolean) { DataClassification = ToBeClassified; }
        field(18; "Security Deposit Description"; Text[100]) { DataClassification = ToBeClassified; }
        field(19; "Get CRM Request"; Text[2048]) { DataClassification = ToBeClassified; }//07052025
    }
    keys
    {
        key(Key1; "Document No.", "Line No.") { Clustered = true; }
        key(key2; Name) { }
    }
    fieldgroups { }
}