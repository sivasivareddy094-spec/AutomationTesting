/// <summary>
///SRBC-262 - Created a new page to update GLE
/// Page Delete GLE (ID 50020).
/// </summary>
page 50132 "Update GLE"
{
    AdditionalSearchTerms = 'G/L Transactions, Accounting Entries, Financial Entries, Bookkeeping Records, Account Records, G/L Entries, Account Lines, GL Entries';
    ApplicationArea = Basic, Suite;
    Caption = 'Update GLE';
    DeleteAllowed = true;
    InsertAllowed = false;
    PageType = List;
    Permissions = TableData "G/L Entry" = rm;
    SourceTable = "G/L Entry";
    SourceTableView = sorting("G/L Account No.", "Posting Date")
                      order(descending);
    UsageCategory = History;

    layout
    {
        area(content)
        {
            repeater(Control1)
            {
                ShowCaption = false;
                field("Posting Date"; Rec."Posting Date")
                {
                    ApplicationArea = Basic, Suite;
                    Editable = false;
                    ToolTip = 'Specifies the entry''s posting date.';
                }
                field("Entry No."; Rec."Entry No.")
                {
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies the entry no.';
                }

                field(Description; Rec.Description)
                {
                    ApplicationArea = Basic, Suite;
                    Editable = true;
                    ToolTip = 'Specifies a description of the entry.';
                }
                field(Sr_Description; Rec.Sr_Description)
                {
                    Editable = true;
                    ApplicationArea = Basic, Suite;
                    ToolTip = 'Specifies a Sr_Description of the entry.';
                }

            }


        }
    }
}