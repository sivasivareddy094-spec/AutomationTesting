page 80182 "Customer details API"
{
    APIGroup = 'Automate';
    APIPublisher = 'likhitha';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'customerDetailsAPI';
    DelayedInsert = true;
    EntityName = 'customerdatalist';
    EntitySetName = 'customerdatalist';
    EntityCaption = 'customerdata';
    EntitySetCaption = 'customerdata';
    PageType = API;
    SourceTable = customerdetails;
    ODataKeyFields = SystemId;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(id; Rec.id)
                {
                    Caption = 'id';
                }
                field(customer_name; Rec.customer_name)
                {
                    ApplicationArea = all;
                }
                field(customer_Amount; Rec.customer_Amount)
                {
                    ApplicationArea = all;
                }
                field(customer_age; Rec.customer_age)
                {
                    ApplicationArea = all;
                }
                field(systemCreatedAt; Rec.SystemCreatedAt)
                {
                    Caption = 'SystemCreatedAt';
                }
                field(systemCreatedBy; Rec.SystemCreatedBy)
                {
                    Caption = 'SystemCreatedBy';
                }
                field(systemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(systemModifiedAt; Rec.SystemModifiedAt)
                {
                    Caption = 'SystemModifiedAt';
                }
                field(systemModifiedBy; Rec.SystemModifiedBy)
                {
                    Caption = 'SystemModifiedBy';
                }
            }
        }
    }
    actions
    {
        area(processing)
        {

        }
    }
}
