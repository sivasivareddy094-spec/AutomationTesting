/// <summary>
/// PageExtension ContactCardExt (ID 50008) extends Record Contact Card.
/// </summary>
pageextension 50008 ContactCardExt extends "Contact Card"
{
    layout
    {
        addafter("Registration Number")
        {
            field("CRM Contact ID"; Rec."CRM Contact ID")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the CRM Contact ID field.';
            }
            field("Stripe Customer ID"; Rec."Stripe Customer ID")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Stripe Customer ID field.';
                Editable = false;
            }

        }
    }
    actions
    {
        addafter(Card)
        {
            action("Stripe E-Pay Account")
            {
                ApplicationArea = Basic, Suite;
                Caption = 'Stripe E-Pay Account';
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                Image = BankAccount;
                RunObject = Page "Customer Bank Account List";
                RunPageLink = "License ID" = field("CRM Contact ID");
                ToolTip = 'View or set up the customer''s bank accounts. You can set up any number of bank accounts for each customer.';
            }
            // action("Insert Bank Account")
            // {
            //     ApplicationArea = Basic, Suite;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     PromotedOnly = true;
            //     trigger OnAction()
            //     var
            //         CustoemrBankAccount: Record "Customer Bank Account";
            //     begin
            //         CustoemrBankAccount.Init();
            //         CustoemrBankAccount."Customer No." := 'C00900';
            //         CustoemrBankAccount.Code := 'HDFC';
            //         CustoemrBankAccount.Insert();
            //         CustoemrBankAccount."Bank Account No." := '000123456789';
            //         CustoemrBankAccount."Transit No." := '110000000';
            //         CustoemrBankAccount."License ID" := 'f089a5f3-88c6-ee11-9079-002248081665';
            //         CustoemrBankAccount.Modify(true);
            //     end;
            // }
        }
    }
}