table 50111 "Temp Buffer"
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
        field(8; "Entry No."; Integer) { DataClassification = ToBeClassified; }
        field(10; Name; Text[50]) { DataClassification = ToBeClassified; }
        field(11; "Income/Balance"; Option)
        {
            Caption = 'Income/Balance';
            OptionCaption = 'Income Statement,Balance Sheet';
            OptionMembers = "Income Statement","Balance Sheet";
        }
        field(12;"Start Date";Date)
        {
            DataClassification= ToBeClassified;
        }
        field(13;"End Date";Date)
        {
            DataClassification= ToBeClassified;
        }
    }
    keys
    {
        key(Key1; "Document No.", "Line No.") { Clustered = true; }
        key(key2; Name) { }
    }
    fieldgroups { }
}