page 50133 BankingAccInfoAPI
{
    APIGroup = 'automate';
    APIPublisher = 'GtrTek';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'bankingAccInfoAPI';
    DelayedInsert = true;
    EntityCaption = 'Banking Account Info';
    EntitySetCaption = 'Banking Account Infos';
    EntityName = 'bankingAccountInfo';
    EntitySetName = 'bankingAccountInfos';
    PageType = API;
    Editable = false;
    SourceTable = "Banking Account Info";
    ChangeTrackingAllowed = true;
    ODataKeyFields = SystemId;
    //InsertAllowed = false;
    //DeleteAllowed = false;
    //ModifyAllowed = false;
    //DataAccessIntent = ReadOnly;
    //Extensible = false;
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(sr_bankingaccountinfoId; Rec.sr_bankingaccountinfoId)
                {
                    ApplicationArea = all;
                    Editable = false;
                    Caption = 'BankaccountGUID', Locked = true;
                }
                field(bcCustBankAccount; Rec."BC Cust. Bank Account")
                {
                    Caption = 'BC Cust. Bank Account';
                }
                field(bcCustomerCode; Rec."BC Customer Code")
                {
                    Caption = 'BC Customer Codes';
                }
                field(duplicate; Rec.Duplicate)
                {
                    ApplicationArea = all;
                    Caption = 'Duplicate';
                }

                field(systemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }

            }
        }
    }
}
