//Create a custom demo Virtaul table for practice by AA- 15-07-2025

table 80202 "Test Agreement VR Table"
{
    DataClassification = ToBeClassified;
    Caption = 'Test Agreement VR Table';

    fields
    {
        field(1; "Entry No."; Integer) { }
        field(2; "Customer No."; Code[20]) { }
        field(3; "Plan Code"; Code[20]) { }
        field(4; "Start Date"; Date) { }
        field(5; "End Date"; Date) { }
        field(6; "Amount"; Decimal) { }
    }

    keys
    {
        key(PK; "Entry No.") { Clustered = true; }
    }
}