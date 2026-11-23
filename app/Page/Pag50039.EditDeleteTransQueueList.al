//SRBC-378 - 30062025 - SY - Created Page Edit Delete Transaction Queue List
//         - 07082025 - SY - Added field "Running Balance Calculation"
//SRBC-384 - 15072025 - AM - added new fields "Account Type", "Account No." ,"Document Type",Sr_Description,"From Power Flow","Bal. Account No.",Bal_Account_Type
//                           License,"Charge Payment Type","Payment Method Code","Banking Account Info",Epayment_Schedule and changed the name of field amount to edited amount
//SRBC-384 - 28072025 - AM - Created new action "Create Journal" to create journal.
//SRBC-439 - 15102025 - SY - Added field - "Edit Delete Failed"
//SRBC-439 - 12012026 - AM - Added field - Refund Transactions
//SRBC-455 - 27012026 - AM - Added field - Re-Apply CLE and Refund Transactions
//SRBC-479 - 13022026 - SY - Added field - "Conv. Fee Gnl. Creation" & "Conv. Fee Gnl. Posted" in this page
//SRBC-352 - 29042026 - AM - Added field - frequency
//SRBC-538 - NU - 01102026 - Created Action - "Notify CRM After Bulk Posting" notifying CRM After Bulk posting
page 50039 "Edit Delete Trans Queue List"
{
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Edit Delete Transactions Queue";
    layout
    {
        area(Content)
        {
            repeater(GroupName)
            {
                field("Entry No."; Rec."Entry No.")
                {
                    ToolTip = 'Specifies the value of the Entry No. field.', Comment = '%';
                }
                field("CLE Entry No."; Rec."CLE Entry No.")
                {
                    ToolTip = 'Specifies the value of the CLE Entry No. field.', Comment = '%';
                }
                field("Edit Transaction"; Rec."Edit Transaction")
                {
                    ToolTip = 'Specifies the value of the Edit field.', Comment = '%';
                }
                field("Delete Transaction"; Rec."Delete Transaction")
                {
                    ToolTip = 'Specifies the value of the Delete field.', Comment = '%';
                }
                // field("Amount"; Rec."Edited Amount")  //SRBC-384
                //SRBC-455 Start
                field("Refund Transactions"; Rec."Refund Transactions")
                {
                    ToolTip = 'Specifies the value of the Delete field.', Comment = '%';
                }
                field("Re-Apply CLE"; Rec."Re-Apply CLE")
                {
                    ToolTip = 'Specifies the value of the Re-Apply CLE field.', Comment = '%';
                }
                //SRBC-455 End
                field("Edited Amount"; Rec."Edited Amount")  //SRBC-384
                {
                    ToolTip = 'Specifies the value of the Amount field.', Comment = '%';
                }
                field(Unapplied; Rec.Unapplied)
                {
                    ToolTip = 'Specifies the value of the Unapplied field.', Comment = '%';
                }
                field(Reverse; Rec.Reverse)
                {
                    ToolTip = 'Specifies the value of the Reverse field.', Comment = '%';
                }
                //AM - 25062025 added the fields
                field("No. of attempts"; Rec."No. of attempts")
                {
                    ToolTip = 'Specifies the value of the No. of attempts field.', Comment = '%';
                }
                field("Gnl. Creation"; Rec."Gnl. Creation")
                {
                    ToolTip = 'Specifies the value of the Gnl. Creation field.', Comment = '%';
                }
                field("Gnl. Posted"; Rec."Gnl. Posted")
                {
                    ToolTip = 'Specifies the value of the Gnl. Posted field.', Comment = '%';
                }
                field("Posting Date"; Rec."Posting Date")
                {
                    ToolTip = 'Specifies the value of the Posting Date field.', Comment = '%';
                }
                field("Document No."; Rec."Document No.")
                {
                    ToolTip = 'Specifies the value of the Document No. field.', Comment = '%';
                }
                field("Template Name"; Rec."Template Name")
                {
                    ToolTip = 'Specifies the value of the Template Name field.', Comment = '%';
                }
                field("Batch Name"; Rec."Batch Name")
                {
                    ToolTip = 'Specifies the value of the Batch Name field.', Comment = '%';
                }
                field("Reference No."; Rec.Reference)
                {
                    ToolTip = 'Specifies the value of the Reference No. field.', Comment = '%';
                }
                field(Notes; Rec.Notes)
                {
                    ToolTip = 'Specifies the value of the Notes field.', Comment = '%';
                }
                field(Exclude; Rec.Exclude)
                {
                    ToolTip = 'Specifies the value of the Exclude field.', Comment = '%';
                }
                //SRBC-378 Start
                // field("Running Balance Calculation"; Rec."Running Balance Calculation")
                // {
                //     ToolTip = 'Specifies the value of the Running Balance Calculation field.', Comment = '%';
                // }
                //SRBC-378 End
                field("Error Message"; Rec."Error Message") //AM
                {
                    ToolTip = 'Specifies the value of the Error Message field.', Comment = '%';
                }
                //SRBC-384 - Start 
                field("Account Type"; Rec."Account Type")
                {
                    ToolTip = 'Specifies the value of the Account Type field.', Comment = '%';
                }
                field("Account No."; Rec."Account No.")
                {
                    ToolTip = 'Specifies the value of the Account No. field.', Comment = '%';
                }
                field("Document Type"; Rec."Document Type")
                {
                    ToolTip = 'Specifies the value of the Document Type field.', Comment = '%';
                }
                field(Sr_Description; Rec.Sr_Description)
                {
                    ToolTip = 'Specifies the value of the Sr_Description field.', Comment = '%';
                }
                field("From Power Flow"; Rec."From Power Flow")
                {
                    ToolTip = 'Specifies the value of the From Power Flow field.', Comment = '%';
                }
                field("Bal. Account No."; Rec."Bal. Account No.")
                {
                    ToolTip = 'Specifies the value of the Bal. Account No. field.', Comment = '%';
                }
                field(Bal_Account_Type; Rec.Bal_Account_Type)
                {
                    ToolTip = 'Specifies the value of the Bal_Account_Type field.', Comment = '%';
                }
                field(License; Rec.License)
                {
                    ToolTip = 'Specifies the value of the License field.', Comment = '%';
                }
                field("Charge Payment Type"; Rec."Charge Payment Type")
                {
                    ToolTip = 'Specifies the value of the Charge Payment Type field.', Comment = '%';
                }
                field("Payment Method Code"; Rec."Payment Method Code")
                {
                    ToolTip = 'Specifies the value of the Payment Method Code field.', Comment = '%';
                }
                field("Banking Account Info"; Rec."Banking Account Info")
                {
                    ToolTip = 'Specifies the value of the Banking Account Info field.', Comment = '%';
                }
                field(Epayment_Schedule; Rec.Epayment_Schedule)
                {
                    ToolTip = 'Specifies the value of the Epayment_Schedule field.', Comment = '%';
                }
                field(Amount; Rec.Amount)
                {
                    ToolTip = 'Specifies the value of the Amount field.', Comment = '%';
                }
                field("External Document No."; Rec."External Document No.")
                {
                    ToolTip = 'Specifies the value of the External Document No. field.', Comment = '%';
                }
                field("Type"; Rec."Entry Type")
                {
                    ToolTip = 'Specifies the value of the Type field.', Comment = '%';
                }
                field("Schedule Charges And Payment"; Rec."Schedule Charges And Payment")
                {
                    ToolTip = 'Specifies the value of the Schedule Charges And Payment field.', Comment = '%';
                    // Editable = false;
                }
                field("Conv. Fee"; Rec."Conv. Fee")
                {
                    ToolTip = 'Specifies the value of the Conv. Fee field.', Comment = '%';
                }
                //SRBC-479 Start
                field("Conv. Fee Gnl. Creation"; Rec."Conv. Fee Gnl. Creation")
                {
                    ToolTip = 'Specifies the value of the Conv. Fee Gnl. Creation field.', Comment = '%';
                }
                field("Conv. Fee Gnl. Posted"; Rec."Conv. Fee Gnl. Posted")
                {
                    ToolTip = 'Specifies the value of the Conv. Fee Gnl. Posted field.', Comment = '%';
                }
                //SRBC-479 End
                //SRBC-384 - End 
                //SRBC-439 - Start
                field("Edit Delete Failed"; Rec."Edit Delete Failed")
                {
                    ToolTip = 'Specifies the value of the Conv. Fee field.', Comment = '%';
                }
                //SRBC-439 - End
                field(Frequency; Rec.Frequency) //SRBC-352 28042026
                {
                    ToolTip = 'Specifies the value of the Conv. Fee field.', Comment = '%';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            //SRBC-384 - Start 
            action("Create Journal")
            {
                ApplicationArea = All;
                Image = Create;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    editDeleteCU: Codeunit EditDeleteTransaction;
                begin
                    Message(editDeleteCU.CreateChargeAndPaymentJournals());
                end;
            }
            //SRBC-384 - End
            //SRBC-538 Start
            action("Notify CRM After Bulk Posting")
            {
                ApplicationArea = All;
                // Image = ;
                Promoted = true;
                PromotedCategory = Process;
                trigger OnAction()
                var
                    PowerAutomateFlow: Codeunit "Power Automate Flow";
                    SalonSetup: Record "Salon Republic Setup";
                begin
                    if not SalonSetup.Get() then
                        exit;
                    if SalonSetup."Notify CRM After Bulk Posting" then
                        PowerAutomateFlow.CallPowerAutomateProcessAPI(true, CurrentDateTime);
                end;
            }
            //SRBC-538 End
        }
    }
}