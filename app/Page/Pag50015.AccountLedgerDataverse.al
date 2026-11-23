/// <summary>
/// Page Account Ledger - Dataverse (ID 50015).
/// </summary>
page 50015 "Account Ledger - Dataverse"
{
    ApplicationArea = All;
    Caption = 'Account Ledger - Dataverse';
    PageType = List;
    SourceTable = "CDS sr_accountledger";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(sr_accountledgerId; Rec.sr_accountledgerId)
                {
                    ToolTip = 'Specifies the value of the Account Ledger field.';
                }
                field(sr_agreementid; Rec.sr_agreementid)
                {
                    ToolTip = 'Specifies the value of the Agreement field.';
                }
                field(sr_amount; Rec.sr_amount)
                {
                    ToolTip = 'Specifies the value of the Amount field.';
                }
                field(sr_amount_Base; Rec.sr_amount_Base)
                {
                    ToolTip = 'Specifies the value of the Amount (Base) field.';
                }
                field(sr_bccustomerledgerentryno; Rec.sr_bccustomerledgerentryno)
                {
                    ToolTip = 'Specifies the value of the BC Customer Ledger Entry No. field.';
                }
                field(sr_bccustomerno; Rec.sr_bccustomerno)
                {
                    ToolTip = 'Specifies the value of the BC Customer No. field.';
                }
                field(sr_chargepaymenttype; Rec.sr_chargepaymenttype)
                {
                    ToolTip = 'Specifies the value of the Charge/Payment Type field.';
                }
                field(sr_autochargepaymenttype; Rec.sr_autochargepaymenttype)
                {
                    ToolTip = 'Specifies the value of the sr_autochargepaymenttype field.';
                }
                field(sr_description; Rec.sr_description)
                {
                    ToolTip = 'Specifies the value of the Description field.';
                }
                field(sr_externaldocumentno; Rec.sr_externaldocumentno)
                {
                    ToolTip = 'Specifies the value of the External Document No field.';
                }
                field(sr_licenseeid; Rec.sr_licenseeid)
                {
                    ToolTip = 'Specifies the value of the Licensee field.';
                }
                field(sr_name; Rec.sr_name)
                {
                    ToolTip = 'Specifies the value of the Name field.';
                }
                field(sr_payerorlicenseename; Rec.sr_payerorlicenseename)
                {
                    ToolTip = 'Specifies the value of the Payer or Licensee Name who paid the amount field.';
                }
                field(sr_paymentstatus; Rec.sr_paymentstatus)
                {
                    ToolTip = 'Specifies the value of the Payment Status field.';
                }
                field(sr_postingdate; Rec.sr_postingdate)
                {
                    ToolTip = 'Specifies the value of the Posting Date field.';
                }
                field(sr_remainingamount; Rec.sr_remainingamount)
                {
                    ToolTip = 'Specifies the value of the Remaining Amount field.';
                }
                field(sr_remainingamount_Base; Rec.sr_remainingamount_Base)
                {
                    ToolTip = 'Specifies the value of the Remaining Amount (Base) field.';
                }
                field(sr_AmountPaid; Rec.sr_AmountPaid)
                {
                    ToolTip = 'Specifies the value of the Amount Paid field.';
                }
                field(sr_Balance; Rec.sr_Balance)
                {
                    ToolTip = 'Specifies the value of the sr_Balance field.';
                }
                field(sr_transactiontype; Rec.sr_transactiontype)
                {
                    ToolTip = 'Specifies the value of the Transaction Type field.';
                }
                field(sr_CheckNSF; Rec.sr_CheckNSF)
                {
                    ToolTip = 'Specifies the value of the sr_CheckNSF field.';
                }
                field(CreatedBy; Rec.CreatedBy)
                {
                    ToolTip = 'Specifies the value of the Created By field.';
                }
                field(CreatedOn; Rec.CreatedOn)
                {
                    ToolTip = 'Specifies the value of the Created On field.';
                }
                field(ModifiedBy; Rec.ModifiedBy)
                {
                    ToolTip = 'Specifies the value of the Modified By field.';
                }
                field(ModifiedOn; Rec.ModifiedOn)
                {
                    ToolTip = 'Specifies the value of the Modified On field.';
                }
                field(statecode; Rec.statecode)
                {
                    ToolTip = 'Specifies the value of the Status field.';
                }
                field(statuscode; Rec.statuscode)
                {
                    ToolTip = 'Specifies the value of the Status Reason field.';
                }
            }
        }
    }
    actions
    {
        area(Processing)
        {
            action(CreateInBusinessCentral)
            {
                ApplicationArea = all;
                Caption = 'Create In Business Central';
                Promoted = true;
                PromotedCategory = Process;
                ToolTip = 'Generate the table from the AL Proxy Table';
                trigger OnAction()
                var
                    CdsAaccountLedger: Record "CDS sr_accountledger";
                    CRMIntegrationManagement: Codeunit "CRM Integration Management";
                begin
                    CurrPage.SetSelectionFilter(CdsAaccountLedger);
                    CRMIntegrationManagement.CreateNewRecordsFromCRM(CdsAaccountLedger);
                end;
            }
        }
    }
    trigger OnInit()
    begin
        Codeunit.Run(Codeunit::"CRM Integration Management");
        //Commit(); //MSFT
    end;

    procedure SetCurrentlyCoupledCDSAccountLedger(CdsAaccountLedger: Record "CDS sr_accountledger")
    begin
        CurrentlyCoupledCDSPayment := CdsAaccountLedger;
    end;

    var
        CurrentlyCoupledCDSPayment: Record "CDS sr_accountledger";
}
