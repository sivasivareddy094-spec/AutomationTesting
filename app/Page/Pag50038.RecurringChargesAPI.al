page 50038 RecurringChargesAPIList
{
    APIGroup = 'automate';
    APIPublisher = 'SR';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'autochargeAPI';
    DelayedInsert = true;
    EntityCaption = 'autocharge API';
    EntitySetCaption = 'autocharge API';
    EntityName = 'autochargeList';
    EntitySetName = 'autochargeLists';
    PageType = API;
    SourceTable = "Recurring Charges";
    ChangeTrackingAllowed = true;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(BCEntryNo; Rec."Entry No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'BCEntryNo';
                }
                field(StartDate; Rec."Start Date")
                {
                    ApplicationArea = all;
                    Editable = true;
                    Caption = 'StartDate';
                }
                field(EndDate; Rec."End Date")
                {
                    ApplicationArea = all;
                    Editable = true;
                    Caption = 'EndDate';
                }
                field(NextChargeDate; Rec."Next Charge Date")
                {
                    ApplicationArea = all;
                    Editable = true;
                    Caption = 'NextChargeDate';
                }
                field(LastChargeDate; Rec."Last Charged Date")
                {
                    ApplicationArea = all;
                    Editable = true;
                    Caption = 'LastChargeDate';
                }

            }
        }
    }
}
