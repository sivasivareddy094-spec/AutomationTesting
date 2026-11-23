//SRBC-352 - SY - 00062025 - Added field - "Late Fee"
//SRBC-543 - NU - 19102026 - Added field Agreement Status to update the satus from Agreement table
pageextension 50000 CustomerCardExt extends "Customer Card"
{
    layout
    {
        addafter("Balance Due (LCY)")
        {
            field("Current Rent Rate"; Rec."Current Rent Rate")
            {
                ApplicationArea = All;
            }
        }
        addafter("Disable Search by Name")
        {
            field("CRM Contact ID"; Rec."CRM Contact ID")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the CRM Contact ID field.';
            }
            field("CRM Agreement ID"; Rec."CRM Agreement ID")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the CRM Agreement ID field.';
            }
            field("Stripe Customer ID"; Rec."Stripe Customer ID")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Stripe Customer ID field.';
                Visible = false;
            }
        }
        //SRBC-352 Start
        addafter("CRM Agreement ID")
        {
            field("Late Fee"; Rec."Late Fee")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Late Fee field.', Comment = '%';
            }
            //SRBC-543
            field("Agreement Status"; Rec."Agreement Status")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Agreement Status field.', Comment = '%';
            }
            //SRBC-543

        }
        //SRBC-352 End
    }
    actions
    {
        addafter("Ledger E&ntries")
        {
            action("Recurring Charges")
            {
                ApplicationArea = All;
                Image = ListPage;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Executes the Recurring Charges action.';
                trigger OnAction()
                var //Local Page Variable Declaration
                    RecurringCharges_lRec_lRec: Record "Recurring Charges";
                    RecurringCharges_lPge: Page "Recurring Charges List";
                begin
                    RecurringCharges_lRec_lRec.Reset();
                    RecurringCharges_lRec_lRec.SetRange("Customer No.", Rec."No.");
                    RecurringCharges_lPge.SetTableView(RecurringCharges_lRec_lRec);
                    RecurringCharges_lPge.RunModal();
                end;
            }
        }
        addafter("&Customer")
        {
            action("View Studio List")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Category7;
                PromotedIsBig = true;
                Image = View;
                trigger OnAction()
                var
                    SalonCodeMgmt: Codeunit "Salon Code Management";
                begin
                    SalonCodeMgmt.CustmerWiseStudioListUpdate(Rec);
                end;
            }
            action("View Licensee List")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Category7;
                PromotedIsBig = true;
                Image = View;
                trigger OnAction()
                var
                    SalonCodeMgmt: Codeunit "Salon Code Management";
                begin
                    SalonCodeMgmt.CustmerWiseLicenseListUpdate(Rec);
                end;
            }
        }
    }

}
