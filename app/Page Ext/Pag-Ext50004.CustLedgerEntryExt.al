/// <summary>
/// PageExtension CustLedgerEntryExt (ID 50004) extends Record Customer Ledger Entries.
///SRBC-210 - Added New Field Sr_Description.
///         - Flow Sr_Description same as Standard Description field.
///SRBC-185 - 20241114 - One Time Payment Method Changes - Portal.
///         - Added a new field(50050; "Recipient Bank Account Portal"; Code[20])
///         - We need to flow this field with Cust. Bank acc code in case of creates from portal payments.  
///SRBC-217 - 27122024 - SY - Create different procedure for Epay reverse functionality for resolve error - related to modify multiple times CLE.
/// </summary>
//SRBC-290 - 20250319- NU - Real Time Data Sync For Ledger Transactions- API and Virtual Tables
//                        - Added fields IsBCGuid , "Opening Balance"
//SRBC-301 - 24042025 - SY - Did changes on action button - EpayReverse for reversal entry.
//SRBC-356 - AR - 29042025 - Created new Field ID 50030("Stripe Payment Method Type")
//SRBC-374 - 18062025 - AG - Created a action(Update Refund Check-Payment Status) to update Payment Status field of CLE 
//SRBC-384 - 19072025 - AM- Added a new field "Schedule Charges And Payment" to update it while posting journals from Edit delete trans queue table
//SRBC-394 - 18082025 - SY - Created action button "Delete Transactions" for delete transaction
//SRBC-394 - 27082025 - AM - Added condition on the action button "Delete Transactions" for delete transaction
//SRBC-439 - 15102025 - SY - Added fields - "Edit Delete Failed", "Edit Delete Failure Reason"
//SRBC-444 - 25092025 - PS - Added action - "Export to Excel"
//SRBC-486 - 23032026 - AM - Did changes in the Action "Update Refund Check-Payment Status" updated caption and filter there
//SRBC-352 - 29042026 - AM - Added field - frequency
//SRBC-549 - 30102026 - SY - Added filed Stripe Charge id
pageextension 50004 CustLedgerEntryExt extends "Customer Ledger Entries"
{
    layout
    {
        addbefore(Description)
        {
            field(Sr_Description; Rec.Sr_Description)
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Sr_Description field.';
            }
        }
        addafter(RecipientBankAccount)
        {
            field("Recipient Bank Account Portal"; Rec."Recipient Bank Account Portal")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Recipient Bank Account Portal field.';
            }
            field("Banking Account Info"; Rec."Banking Account Info")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Banking Account Info field.';
            }
            field("Account Name"; Rec."Account Name")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Account Name field.';
            }
            field("Charge/Payment Type"; rec."Charge/Payment Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Charge/Payment Type field.';
            }
            field("CRM Account Charge Type GUID"; Rec."CRM Account Charge Type GUID")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the CRM Account Charge Type GUID field.';
            }
            field("Security Deposit"; Rec."Security Deposit")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Security Deposit field.';
            }
            field("Amount Paid"; Rec."Amount Paid")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Amount Paid field.';
            }
            field("Amount Deposited"; Rec."Amount Deposited")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Amount Deposited field.';
            }
            field(License; rec.License)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the License field.';
            }
            field("AutoCharge ID"; Rec."AutoCharge ID")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the AutoCharge ID field.';
            }
            field("Agreement ID"; rec."Agreement ID")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Agreement ID field.';
            }
            field("Transaction Type"; rec."Transaction Type")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Transaction Type field.';
            }
            field("Payment Status"; rec."Payment Status")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Payment Status field.';
            }
            field("Charge Category"; Rec."Charge Category")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Charge Category field.';
            }
            field("Payer/Licensee Name"; rec."Payer/Licensee Name")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the Payer/Licensee Name field.';
            }
            field("CRM AccountLedger ID"; Rec."CRM AccountLedger ID")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the CRM AccountLedger ID field.';
            }
            field(IsBCGuid; Rec.IsBCGuid)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the IsBCGuid field.';
            }

            //SR..BKP -- 09/01/2024
            field("Returned Payment"; Rec."Returned Payment")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Returned Payment field.';
            }
            field("Epayment Schedule"; Rec."Epayment Schedule")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Epayment Schedule field.';
            }
            field("Stripe Invoice ID"; Rec."Stripe Invoice ID")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Stripe Invoice ID field.';
            }
            field("Stripe Inv Number"; Rec."Stripe Inv Number")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Stripe Inv Number field.';
            }
            //SRBC-217 Start
            field("Stripe Payment Status Date"; Rec."Stripe Payment Status Date")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Stripe Invoice Date field.', Comment = '%';
            }
            //SRBC-217 End
            field("Payment Intent ID"; Rec."Payment Intent ID")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Payment Intent ID field.';
            }
            field("Stripe Refund ID"; Rec."Stripe Refund ID")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Stripe Refund ID field.', Comment = '%';
            }
            field("Stripe Payment Req. Created"; Rec."Stripe Payment Req. Created")
            {
                ApplicationArea = All;
                Visible = false;
                ToolTip = 'Specifies the value of the Stripe Payment Req. Created field.';
            }
            field("Stripe Invoice Created"; Rec."Stripe Invoice Created")
            {
                ApplicationArea = All;
                Visible = false;
                ToolTip = 'Specifies the value of the Stripe Invoice Created field.';
            }
            field("Stripe Charge ID"; Rec."Stripe Charge ID")//SRBC-549
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Stripe Charge Id field.', Comment = '%';
            }
            field("Return Fee Calculation"; Rec."Return Fee Calculation")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Return Fee Calculation field.';
            }
            field("Check NSF"; Rec."Check NSF")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Check NSF field.';
            }
            field(sr_Deposited; Rec.sr_Deposited)
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the sr_Deposited field.';
            }
            field("Email Sent"; Rec."Email Sent")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Email Sent field.';
            }
            field("Opening Balance"; Rec."Opening Balance")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Opening Balance field.';
            }
            field("Modified By"; Rec."Modified By")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Modified By field.';
            }
            field("Modified On"; Rec."Modified On")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Modified On field.';
            }
            field("Sync Number"; Rec."Sync Number")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Sync field.';
            }
            //SRBC-356 Start
            field("Stripe Payment Method Type"; Rec."Stripe Payment Method Type")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Stripe Payment Method Type  field.', Comment = '%';
            }
            //SRBC-356 End
            //SRBC-384 Start
            field("Schedule Charges And Payment"; Rec."Schedule Charges And Payment")
            {
                ApplicationArea = All;
            }
            field("Queue Table Entry No."; Rec."Queue Table Entry No.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the value of the Queue Table Entry No. field.', Comment = '%';
            }
            //SRBC-384 End
            //SRBC-439 Start
            field(editDeleteFailed; Rec."Edit Delete Failed")
            {
                Caption = 'Edit Delete Failed';
                ApplicationArea = All;
            }
            field(editDeleteFailureReason; Rec."Edit Delete Failure Reason")
            {
                Caption = 'Edit Delete Failure Reason';
                ApplicationArea = All;
            }
            //SRBC-439 End 
            //SRBC-352 Start
            field(Frequency; Rec.Frequency)
            {
                Caption = 'Frequency';
                ApplicationArea = All;
            }
            //SRBC-352 End

        }
        addafter(Amount)
        {
            field(RunningBalance; Rec.RunningBalance)
            {
                ApplicationArea = all;
            }
            field(InvoiceBalance; Rec.InvoiceBalance)
            {
                ApplicationArea = all;
            }
        }
        modify(RunningBalanceLCY)
        {
            Visible = true;
        }
    }
    actions
    {
        addlast(Processing)
        {
            group(ActionGroupCustLedgerEntries)
            {
                Caption = 'Dataverse';
                Visible = CDSIntegrationEnabled;
                action(GotoPayments)
                {
                    ApplicationArea = All;
                    Caption = 'Customer Ledger Entries';
                    Image = CoupledOpportunitiesList;
                    ToolTip = 'Open the coupled Dataverse Customer Ledger Entries.';
                    trigger OnAction()
                    var
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                    begin
                        CRMIntegrationManagement.ShowCRMEntityFromRecordID(Rec.RecordId);
                    end;
                }
                action(SynchronizeNow)
                {
                    Caption = 'Synchronize';
                    ApplicationArea = All;
                    Visible = true;
                    Image = Refresh;
                    //Enabled = CDSIsCoupledToRecord;
                    Enabled = true;
                    ToolTip = 'Send or get updated data to or from Microsoft Dataverse.';
                    trigger OnAction()
                    var
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                    begin
                        CRMIntegrationManagement.UpdateOneNow(Rec.RecordId);
                    end;
                }
            }
            action(ShowLog)
            {
                Caption = 'Synchronization Log';
                ApplicationArea = All;
                Visible = true;
                Image = Log;
                ToolTip = 'View integration synchronization jobs for the Customer Ledger Entries table.';

                trigger OnAction()
                var
                    CRMIntegrationManagement: Codeunit "CRM Integration Management";
                begin
                    CRMIntegrationManagement.ShowLog(Rec.RecordId);
                end;

            }
            group(Coupling)
            {
                Caption = 'Coupling';
                Image = LinkAccount;
                ToolTip = 'Create, change, or delete a coupling between the Business Central record and a Microsoft Dataverse row.';
                action(ManageCoupling)
                {
                    Caption = 'Set Up Coupling';
                    ApplicationArea = All;
                    Visible = true;
                    Image = LinkAccount;
                    ToolTip = 'Create or modify the coupling to a Microsoft Dataverse Customer Ledger Entries.';

                    trigger OnAction()
                    var
                        CRMIntegrationManagement: Codeunit "CRM Integration Management";
                    begin
                        CRMIntegrationManagement.DefineCoupling(Rec.RecordId);
                    end;

                }
                action(DeleteCoupling)
                {
                    Caption = 'Delete Coupling';
                    ApplicationArea = All;
                    Visible = true;
                    Image = UnLinkAccount;
                    Enabled = CDSIsCoupledToRecord;
                    ToolTip = 'Delete the coupling to a Microsoft Dataverse Customer Ledger Entries.';

                    trigger OnAction()
                    var
                        CRMCouplingManagement: Codeunit "CRM Coupling Management";
                    begin
                        CRMCouplingManagement.RemoveCoupling(Rec.RecordId);
                    end;

                }
            }
            group(CheckNSFEpay)
            {
                // action(Debug)
                // {
                //     ApplicationArea = All;
                //     Promoted = true;
                //     PromotedCategory = Category4;
                //     PromotedIsBig = true;
                //     Image = Insert;
                //     trigger OnAction()
                //     begin
                //         if Rec."Stripe Payment Status" <> Rec."Stripe Payment Status"::dispute_lost then begin
                //             Rec."Stripe Payment Status" := Rec."Stripe Payment Status"::dispute_lost;
                //             Rec.Modify();
                //         end;
                //         if Rec."Stripe Payment Status" = Rec."Stripe Payment Status"::dispute_lost then begin
                //             Rec."Stripe Payment Status" := Rec."Stripe Payment Status"::" ";
                //             Rec.Modify();
                //         end;
                //     end;
                // }
                action(CheckNSF)
                {
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Image = Insert;

                    trigger OnAction()
                    var
                        InsertCheckNSF: Codeunit "Check NSF & Epay Reverse";
                        Lbl_1: Label 'Are you sure you want to proceed';
                    begin
                        if not Confirm(Lbl_1, true) then
                            exit;
                        InsertCheckNSF.AutoCreateReverseEntryInCLEByCheckNSF(Rec."Entry No.");
                    end;
                }
                // SR..BKP -- 06/05/2024
                action(EpayReverse)
                {
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Image = Insert;
                    trigger OnAction()
                    var
                        InsertCheckNSF: Codeunit "Check NSF & Epay Reverse";
                        CustomerLedgerEntry: Record "Cust. Ledger Entry";//SRBC-301
                    begin
                        //SRBC-217 Start 
                        InsertCheckNSF.AutoCreateReverseEntryInCLEByCheckNSG(Rec);
                        if CustomerLedgerEntry.Get(Rec."Entry No.") then begin//SRBC-301
                            if not CustomerLedgerEntry."Failed Stripe Invoice" then//SRBC-301
                                exit;//SRBC-301
                            InsertCheckNSF.ReverseCustomerLedEntryByEpayReverse(CustomerLedgerEntry);//SRBC-301
                            InsertCheckNSF.UpdateCustLedEntORCreateGenJnlLineByEapyReverse(CustomerLedgerEntry);//SRBC-301
                        end;//SRBC-301
                        //SRBC-217 End
                    end;
                }
                //SRBC-394 Start
                action("Delete Transactions")
                {
                    ApplicationArea = All;
                    Promoted = true;
                    PromotedCategory = Category4;
                    PromotedIsBig = true;
                    Image = Insert;
                    trigger OnAction()
                    var
                        InsertCheckNSF: Codeunit "Check NSF & Epay Reverse";
                        Lbl_1: Label 'Do you want to proceed with delete transaction?';
                        UnApplyDeleteTransactions: Codeunit "UnApply Entries";
                    begin
                        if not Confirm(Lbl_1, true) then
                            exit;
                        if not Rec.Reversed then begin
                            if Rec."Document Type" in [Rec."Document Type"::Payment, Rec."Document Type"::Refund] then
                                if (Rec."Charge/Payment Type" = 'E-PAYMENT') and (Rec."Payment Method Code" = 'E-PAYMENT') and (Rec."Payment Status" = Rec."Payment Status"::"Submission Pending") then
                                    UnApplyDeleteTransactions.DeleteTransactions(Rec)
                                else
                                    case Rec."Document Type" of
                                        Rec."Document Type"::Payment:
                                            if (Rec."Charge/Payment Type" = 'CHECK') and (Rec."Payment Method Code" = 'CHECK') and (Rec."Payment Status" = Rec."Payment Status"::Undeposited) then
                                                UnApplyDeleteTransactions.DeleteTransactions(Rec)
                                            else if GuiAllowed then
                                                Message('Deleting this transaction is not permitted due to its current Payment Status is %1.', Rec."Payment Status");

                                        Rec."Document Type"::Refund:
                                            if (Rec."Charge/Payment Type" = 'CHECK') and (Rec."Payment Method Code" = 'CHECK') and (Rec."Payment Status" = Rec."Payment Status"::"Pending Settlement") then
                                                UnApplyDeleteTransactions.DeleteTransactions(Rec)
                                            else if GuiAllowed then
                                                Message('Deleting this transaction is not permitted due to its current Payment Status is %1.', Rec."Payment Status");
                                    end
                            else if (Rec."Document Type" in [Rec."Document Type"::Invoice, Rec."Document Type"::"Credit Memo"]) then begin
                                UnApplyDeleteTransactions.DeleteTransactions(Rec)
                            end else if GuiAllowed then
                                    Message('Document type must be - Credit Memo, Invoice');
                        end;
                        //SRBC-394 - END
                    end;
                }
                //SRBC-394 End
            }
            //No need to move in QA
            action(RefundProcess)
            {
                ApplicationArea = All;

                trigger OnAction()
                var
                    API: Codeunit "TEST CU";
                    TempAppliedCustLedgerEntry: Record "Cust. Ledger Entry" temporary;
                    postunapply: Codeunit "CustEntry-Apply Posted Entries";
                    EntryNo: Integer;
                begin
                    EntryNo := API.FindLastAppliedEntry(Rec."Entry No.");
                    //postunapply.GetAppliedCustLedgerEntries(TempAppliedCustLedgerEntry, Rec."Entry No.");
                end;
            }
            action(DebugDelete)
            {
                Caption = 'Debug Delete';
                Image = Debug;
                ApplicationArea = All;
                ToolTip = 'To debug the API Process.';

                trigger OnAction()
                var
                    UnApplyEntries: Codeunit "UnApply Entries";
                    inputJSON: Text;
                begin
                    UnApplyEntries.UnApplyMultipleEntries();
                    // inputJSON := '{ "inputJson":"{\"accountType\": \"CUSTOMER\",\"accountNo\": \"C21690\",\"amount\": 12,\"postingDate\": \"2024-10-10\",\"description\": \"Refund for multiple\",\"balaccountType\": \"Bank Account\",\"balaccountNo\": \"DEPOSITORY\",\"chargePaymentType\": \"E-PAYMENT\",\"externalDocumentNo\": \"Multiple test\",\"license\":\"00000000-0000-0000-0000-000000000000\",\"bankingAccountInfo\":\"00000000-0000-0000-0000-000000000000\",\"refundEntries\": [{\"amount\":5,\"entryNo\":002095}]}" }';
                    // UnApplyEntries.InitiateUnApplyOperation(inputJSON);
                end;
            }
            //SRBC-374 - Start 
            action("Update Refund Check-Payment Status")
            {
                // Caption = 'Update Refund Check - Payment Status'; //SRBC-486
                Caption = 'Update Docusign Refund - Payment Status'; //SRBC-486
                Image = AdjustEntries;
                ToolTip = 'To update the Payment status';
                ApplicationArea = All;
                trigger OnAction()
                var
                    OptionTxt: Text;
                    ReturnValue_lInt: Integer;
                    UpdateCLE: Page "Update Cust Led Entry";
                begin
                    //SRBC-486 Start
                    OptionTxt := 'Pending Settlement, Settled';
                    // if (Rec."Document Type" = Rec."Document Type"::Refund) and (Rec."Payment Method Code" = 'CHECK') and (Rec."Charge/Payment Type" = 'CHECK') then begin //SRBC-486
                    if (Rec."Document Type" = Rec."Document Type"::Refund) and (Rec."Payment Method Code" = 'DOCUSIGN') and (Rec."Charge/Payment Type" = 'DOCUSIGN CREDIT/DEBIT') then begin //SRBC-486
                        // UpdateCLE.Editable(true);
                        // UpdateCLE.SetOnOpenFilter(Rec."Entry No.");
                        // UpdateCLE.Run();
                        ReturnValue_lInt := StrMenu(OptionTxt, 1, 'Update Docusign Refund - Payment Status');
                        if ReturnValue_lInt = 0 then
                            exit;
                        if ReturnValue_lInt = 1 then
                            Rec."Payment Status" := Rec."Payment Status"::"Pending Settlement"
                        else
                            if ReturnValue_lInt = 2 then
                                Rec."Payment Status" := Rec."Payment Status"::Settled;
                        Rec.Modify();
                    end else begin
                        Rec.TestField("Document Type", Rec."Document Type"::Refund);
                        Rec.TestField("Payment Method Code", 'DOCUSIGN');
                        Rec.TestField("Charge/Payment Type", 'DOCUSIGN CREDIT/DEBIT');
                    end;
                    //SRBC-486 End
                end;
            }
            //SRBC-374 - End
            //SRBC-444 - Start 
            action(ExportToExcel)
            {
                Caption = 'Export to Excel';
                Image = Excel;
                ApplicationArea = all;
                trigger OnAction()
                begin
                    ExportCLEToExcel_GRep.Run();
                end;
            }
            action(FillUnapplyRecords)
            {
                Caption = 'Export to Excel';
                Image = Excel;
                ApplicationArea = all;
                ToolTip = 'Unapply';
                trigger OnAction()
                begin
                    TESTCU.FillUnapplyEntriesinBuffer(Rec."Entry No.");
                end;
            }
            //SRBC-444 END
        }
    }
    trigger OnOpenPage()
    begin
        CDSIntegrationEnabled := CRMIntegrationManagement.IsCDSIntegrationEnabled();
    end;

    trigger OnAfterGetCurrRecord()
    begin
        if CDSIntegrationEnabled then
            CDSIsCoupledToRecord := CRMCouplingManagement.IsRecordCoupledToCRM(Rec.RecordId);
    end;

    var
        CRMIntegrationManagement: Codeunit "CRM Integration Management";
        CRMCouplingManagement: Codeunit "CRM Coupling Management";
        CDSIntegrationEnabled: Boolean;
        CDSIsCoupledToRecord: Boolean;
        ExportCLEToExcel_GRep: Report "Export CLE To Excel"; //BC26_PS_25092025
        TESTCU: Codeunit "TEST CU";
}
