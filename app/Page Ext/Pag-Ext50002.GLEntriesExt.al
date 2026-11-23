//SRBC-210 - Added New Field Sr_Description.
//         - Flow Sr_Description same as Standard Description field.
//SRBC-216 - 20241126 - BC > Stripe payment settlements Flow Stripe Invoice Number & Transfer ID to G/L Entries in BC.
//                    - Added new fields "Stripe Invoice ID" , "Stripe Invoice Number" , "Payment Intent ID"
//SRBC-299 - 27022025 - SY - Added field Source Name for update Custoemr/Vendor Name & modify visible property for Source Type, Source No.
//         - 03032025 - SY - Added action button "Update Source Name" for update Old Entries.
//SRBC-343 - 04092025 - SY - Added field Created by on page.
//SRBC-368 - 03062025 - AG - Added an action (Update Customer Id_Name_Email) to update customer id ,customer name and customer email from contact based on License.
//SRBC-368- 03062025 -  AG - Added New field customer id ,customer name and customer email  for showing data 
//SRBC-549 - 30102026 - SY - Added filed Stripe Charge id
pageextension 50002 GLEntriesExt extends "General Ledger Entries"
{
    layout
    {
        //SRBC-299 - Start
        modify("Source Type")
        {
            Visible = true;
        }
        modify("Source No.")
        {
            Visible = true;
        }
        addafter("Source No.")
        {
            field("Source Name"; Rec."Source Name") { ApplicationArea = all; }
        }
        //SRBC-299 - End
        addbefore(Description)
        {
            field(Sr_Description; Rec.Sr_Description)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Sr_Description field.';
            }
        }
        addafter("External Document No.")
        {
            field("Charge/Payment Type"; Rec."Charge/Payment Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Charge/Payment Type field.';
            }
            field("Charge Category"; Rec."Charge Category")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Charge Category field.';
            }
        }
        addafter("Global Dimension 2 Code")
        {
            field(Comment; Rec.Comment)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Comment.';
            }
            //SRBC-216 Start
            field("Stripe Invoice ID"; Rec."Stripe Invoice ID")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Stripe Invoice ID field.', Comment = '%';
            }
            field("Stripe Invoice Number"; Rec."Stripe Invoice Number")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Stripe Invoice Number field.', Comment = '%';
            }
            field("Payment Intent ID"; Rec."Payment Intent ID")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Payment Intent ID field.', Comment = '%';
            }
            //SRBC-216 End
            field("Stripe Charge ID"; Rec."Stripe Charge ID")//SRBC-549
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Stripe Charge Id field.', Comment = '%';
            }
        }
        //SRBC-343 Start
        addafter("Entry No.")
        {
            field(SystemCreatedAt; Rec.SystemCreatedAt)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the SystemCreatedBy field.', Comment = '%';
            }
        }
        //SRBC-343 End
        //SRBC-368 Start
        addafter("External Document No.")
        {
            field("Customer ID"; Rec."Customer ID")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Customer ID field.', Comment = '%';
            }
            field("Customer Name"; Rec."Customer Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Customer Name field.', Comment = '%';
            }
            field("Customer Email"; Rec."Customer Email")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Customer Email field.', Comment = '%';
            }
        }
        //SRBC-368 end
    }
    //SRBC-299 Start
    actions
    {
        addafter("&Navigate")
        {
            action("Update Source Name")
            {
                ApplicationArea = all;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                PromotedOnly = true;
                trigger OnAction()
                var
                    TESTCU: Codeunit "TEST CU";
                begin
                    TESTCU.UpdateGLEntry();
                    if GuiAllowed then
                        Message('Changes done successfully');
                end;
            }
            //SRBC-368 Start
            // action("Update GL Entries")
            // {
            //     ApplicationArea = all;
            //     Promoted = true;
            //     PromotedCategory = Process;
            //     PromotedIsBig = true;
            //     PromotedOnly = true;
            //     trigger OnAction()
            //     var
            //         TestCu: Codeunit "TEST CU";
            //     begin
            //         TestCu.UpdateCustIDNameEmail();
            //     end;
            // }
            //SRBC-368 End
        }
    }
    //SRBC-299 End
}
