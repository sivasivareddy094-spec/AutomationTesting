//SRBC-473 - 30012026 - SY - Added field "Payment For" 
page 50031 "ACH Payments Dataverse"
{
    ApplicationArea = All;
    Caption = 'ACH Payments Dataverse';
    PageType = List;
    SourceTable = "CDS sr_achpayment";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(sr_achpaymentId; Rec.sr_achpaymentId)
                {
                    ToolTip = 'Specifies the value of the sr_achpaymentId field.';
                }
                field(sr_Agreement; Rec.sr_Agreement)
                {
                    ToolTip = 'Specifies the value of the sr_Agreement field.';
                }
                field(sr_BankAccount; Rec.sr_BankAccount)
                {
                    ToolTip = 'Specifies the value of the sr_BankAccount field.';
                }
                field(sr_Licensee; Rec.sr_Licensee)
                {
                    ToolTip = 'Specifies the value of the sr_Licensee field.';
                }
                field(sr_authorizedepaymentstartdate; Rec.sr_authorizedepaymentstartdate)
                {
                    ToolTip = 'Specifies the value of the sr_authorizedepaymentstartdate field.';
                }
                field(sr_AuthorizedEPaymentAmount; Rec.sr_AuthorizedEPaymentAmount)
                {
                    ToolTip = 'Specifies the value of the sr_AuthorizedEPaymentAmount field.';
                }
                field(sr_AuthorizedEPaymentFrequencyMain; Rec.sr_AuthorizedEPaymentFrequencyMain)
                {
                    ToolTip = 'Specifies the value of the sr_AuthorizedEPaymentFrequencyMain field.';
                }
                //SRBC-473 Start
                field("sr_PaymentFor"; Rec.sr_PaymentFor)
                {
                    ToolTip = 'Specifies the value of the Payment For field.', Comment = '%';
                }
                //SRBC-473 End
                field(statecode; Rec.statecode)
                {
                    ToolTip = 'Specifies the value of the statecode field.';
                }
                field(statuscode; Rec.statuscode)
                {
                    ToolTip = 'Specifies the value of the statuscode field.';
                }
                field(CreatedOn; Rec.CreatedOn)
                {
                    ToolTip = 'Specifies the value of the CreatedOn field.';
                }
                field(CreatedBy; Rec.CreatedBy)
                {
                    ToolTip = 'Specifies the value of the CreatedBy field.';
                }
                field(ModifiedBy; Rec.ModifiedBy)
                {
                    ToolTip = 'Specifies the value of the ModifiedBy field.';
                }
                field(ModifiedOn; Rec.ModifiedOn)
                {
                    ToolTip = 'Specifies the value of the ModifiedOn field.';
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
                    CDSACHPayments: Record "CDS sr_achpayment";
                    CRMIntegrationManagement: Codeunit "CRM Integration Management";
                begin
                    CurrPage.SetSelectionFilter(CDSACHPayments);
                    CRMIntegrationManagement.CreateNewRecordsFromCRM(CDSACHPayments);
                end;
            }
        }
    }
    var
        CurrentlyCoupledCDSACHPayment: Record "CDS sr_achpayment";

    trigger OnInit()
    begin
        Codeunit.Run(Codeunit::"CRM Integration Management");
    end;

    procedure SetCurrentlyCoupledCDSACHPayments(CDSACHPayments: Record "CDS sr_achpayment")
    begin
        CurrentlyCoupledCDSACHPayment := CDSACHPayments;
    end;
}
