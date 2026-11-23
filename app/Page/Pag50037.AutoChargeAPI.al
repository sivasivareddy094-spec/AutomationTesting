page 50037 AutoChargeAPI
{
    APIGroup = 'automate';
    APIPublisher = 'SR';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'autoChargeAPI';
    DelayedInsert = true;
    EntityCaption = 'autochargelist API';
    EntitySetCaption = 'autochargelist API';
    EntityName = 'autochargelist';
    EntitySetName = 'autochargelists';
    PageType = API;
    SourceTable = "Recurring Charges";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(agreementID; Rec."Agreement ID")
                {
                    Caption = 'Agreement ID';
                }
                field(startDate; Rec."Start Date")
                {
                    Caption = 'Start Date';
                }
                field(endDate; Rec."End Date")
                {
                    Caption = 'End Date';
                }
            }
        }
    }
}
