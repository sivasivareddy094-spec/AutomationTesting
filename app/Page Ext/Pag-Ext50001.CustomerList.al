//SRBC-223 - 20241205 - NU - Ledger Balance not updating
//                         - Added Field 50005 "Salon Balance"

//SRBC-543 - NU - 19102026  - Added field Agreement Status to update the satus from Agreement table
pageextension 50001 CustomerListExt extends "Customer List"
{
    layout
    {
        addafter("Coupled to Dataverse")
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
            field("Salon Balance"; Rec."Salon Balance") //SRBC-223
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Salon Balance field.';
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
            //SRBC-543
            field("Agreement Status"; Rec."Agreement Status")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Agreement Status field.', Comment = '%';
            }
            //SRBC-543
        }
    }
    actions
    {
        addafter("Co&mments")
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
            action("Epayment Schedules")
            {
                ApplicationArea = All;
                Image = ListPage;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                ToolTip = 'Executes the Epayment Schedules action.';
                trigger OnAction()
                var //Local Page Variable Declaration
                    EpaymentSchedule_lRec: Record "E Payment Schedule";
                    EpaymentSchedule_lPge: Page "EPayment Schedules";
                begin
                    if rec."CRM Agreement ID" <> '' then begin
                        EpaymentSchedule_lRec.Reset();
                        EpaymentSchedule_lRec.SetRange("Agreement ID", Rec."CRM Agreement ID");
                        EpaymentSchedule_lPge.SetTableView(EpaymentSchedule_lRec);
                        EpaymentSchedule_lPge.RunModal();
                    end;
                end;
            }
            // action("Open Onedrive Link")
            // {
            //     ApplicationArea = All;
            //     Image = Cloud;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     trigger OnAction()
            //     var
            //         TestCdu: Codeunit "Auto Reverse Transaction";
            //     begin
            //         TestCdu.OpenOnedriveLink();
            //     end;
            // }
        }
    }
}
