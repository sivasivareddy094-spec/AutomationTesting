//SRBC-297 - Created field "Skip Error lines", if it will true then customer code will work  else not
pageextension 50016 GenJournalBatchExt extends "General Journal Batches"
{
    layout
    {
        addafter("Reason Code")
        {
            field(Epayment; Rec.Epayment)
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Specifies the value of the Epayment field.';
            }
            //SRBC-297 Start
            field("Skip Error lines"; Rec."Skip Error lines")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Specifies the value of the Skip Error lines.';
            }
            //SRBC-297 End
        }
    }

}

