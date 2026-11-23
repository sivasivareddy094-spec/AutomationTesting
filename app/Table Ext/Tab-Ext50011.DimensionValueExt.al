//SRBC-352 - AG - 23042025 - Created table extension
tableextension 50011 "Dimension Value Ext" extends "Dimension Value"
{
    fields
    {
        field(50101; "Late Fee"; Boolean)
        {
            DataClassification = ToBeClassified;
        }
    }
}