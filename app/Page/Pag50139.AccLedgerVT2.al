page 50138 AccLedgerVT
{
    APIGroup = 'VirtualTable';
    APIPublisher = 'Dataverse';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'accLedgerVT2';
    DelayedInsert = true;
    EntityName = 'virtualledgerable2';
    EntitySetName = 'virtualledgertables2';
    PageType = API;
    SourceTable = "Cust. Ledger Entry";
    ODataKeyFields = SystemId;
    Permissions = tabledata "Cust. Ledger Entry" = rim;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(systemid; Rec.SystemId)
                {
                    Caption = 'SystemID';
                }
                field(BCEntryNo; Rec."Entry No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'BCEntryNo';
                }
                field(AgreementID; format(Rec."Agreement ID"))
                {
                    Caption = 'AgreementID';
                }
                field(CustomerNo; Rec."Customer No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'CustomerNo';
                }
                field(CustomerName; Rec."Customer Name")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'CustomerName';
                }
                field(License; Format(Rec.License))
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'License';
                }
                field(PostingDate; Rec."Posting Date")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'PostingDate';
                }
                field(Amount; Rec.Amount)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'Amount';
                }

                field(RemainingAmount; Rec."Remaining Amount")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'RemainingAmount';
                }
                field(AmountPaid; Rec."Amount Paid")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'AmountPaid';
                }
                field(Runningbalance; Rec.RunningBalance)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'Runningbalance';
                }
            }
        }

    }

}
