page 50020 CustomerAPI
{
    APIGroup = 'automate';
    APIPublisher = 'GtrTek';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'customerAPI';
    DelayedInsert = true;
    EntityCaption = 'Customer API';
    EntitySetCaption = 'Customer API';
    EntityName = 'CustomerList';
    EntitySetName = 'CustomerLists';
    PageType = API;
    Editable = false;
    SourceTable = Customer;
    ChangeTrackingAllowed = true;


    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(No; Rec."No.")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'CustNo';
                }
                field(crmAgreementID; Rec."CRM Agreement ID")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'crmAgreementID';
                }
                field(salonBalance; Rec."Salon Balance")
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'salonBalance';
                }
                field(sr_securitydepositamount; Rec.sr_securitydepositamount)
                {
                    ApplicationArea = all;
                }
                field(sr_petdepositamount; Rec.sr_petdepositamount)
                {
                    ApplicationArea = all;
                }
                field(sr_constrmoddepositamount; Rec.sr_constrmoddepositamount)
                {
                    ApplicationArea = all;
                }
                field(sr_paintwallpaperdepositamount; Rec.sr_paintwallpaperdepositamount)
                {
                    ApplicationArea = all;
                }
                field(sr_stylingchairdepositamount; Rec.sr_stylingchairdepositamount)
                {
                    ApplicationArea = all;
                }
            }
        }
    }
}
