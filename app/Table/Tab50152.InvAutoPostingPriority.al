//SRBC-384 - 22072025 - AR - Created table  "Journal Auto Posting Priority List" to set the priority of entries type while posting edit delete trans queue entries
table 50152 "Journal Auto Posting Priority"
{
    DataClassification = ToBeClassified;

    fields
    {
        field(1; "Journal Template Name"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Template";
        }
        field(2; "Journal Batch Name"; Code[10])
        {
            DataClassification = ToBeClassified;
            TableRelation = "Gen. Journal Batch".Name WHERE("Journal Template Name" = FIELD("Journal Template Name"));
        }
        field(3; "Entry Type"; Enum "Item Ledger Entry Type")
        {
            DataClassification = ToBeClassified;
        }
        field(4; "Date Post On priority"; Integer)
        {
            DataClassification = ToBeClassified;
        }
        field(5; "Is Active"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }

    keys
    {
        key(Key1; "Journal Template Name", "Journal Batch Name")
        {
            Clustered = true;
        }
    }
}