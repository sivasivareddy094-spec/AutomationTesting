//SRBC-406 - SY - 07082025 - Added field sr_paidontext 
page 50008 "Show CDS Payments"
{
    ApplicationArea = All;
    Caption = 'Show CDS Payments';
    PageType = List;
    SourceTable = "CDS sr_payment";
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(General)
            {
                field(sr_payment_id; Rec.sr_payment_id)
                {
                    ToolTip = 'Specifies the value of the Payment ID field.';
                }
                //SRBC-406 Start
                field(sr_paidontext; Rec.sr_paidontext)
                {
                    ToolTip = 'Specifies the value of the Paid On field.', Comment = '%';
                }
                //SRBC-406 End
                field(sr_name; Rec.sr_name)
                {
                    ToolTip = 'Specifies the value of the name field.';
                }
                field(sr_studio; Rec.sr_studio)
                {
                    ToolTip = 'Specifies the value of the Studio # field.';
                }

                field(sr_amount_Base; Rec.sr_amount_Base)
                {
                    ToolTip = 'Specifies the value of the Amount (Base) field.';
                }
                field(sr_amount; Rec.sr_amount)
                {
                    ToolTip = 'Specifies the value of the Amount field.';
                }
                field(sr_licenseeid; Rec.sr_licenseeid)
                {
                    ToolTip = 'Specifies the value of the Licensee field.';
                }
                field(sr_paymentId; Rec.sr_paymentId)
                {
                    ToolTip = 'Specifies the value of the Payment field.';
                }
                field(sr_agreementid; Rec.sr_agreementid)
                {
                    ToolTip = 'Specifies the value of the AgreementID field.';
                }
                field(sr_prospectid; Rec.sr_prospectid)
                {
                    ToolTip = 'Specifies the value of the prospectID field.';
                }
                field(sr_AmountShare; Rec.sr_AmountShare)
                {
                    ToolTip = 'Specifies the value of the AmountShare field.';
                }
                field(sr_DocusignPaymentType; Rec.sr_DocusignPaymentType)
                {
                    ToolTip = 'Specifies the value of the Docusign Payment Type field.';
                }
                field(sr_IsLastRow; Rec.sr_IsLastRow)
                {
                    ToolTip = 'Specifies the value of the sr_IsLastRow field.';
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
                    CDSPayments: Record "CDS sr_payment";
                    CRMIntegrationManagement: Codeunit "CRM Integration Management";
                begin
                    CurrPage.SetSelectionFilter(CDSPayments);
                    CRMIntegrationManagement.CreateNewRecordsFromCRM(CDSPayments);
                end;
            }
        }
    }
    var
        CurrentlyCoupledCDSPayment: Record "CDS sr_payment";

    trigger OnInit()
    begin
        Codeunit.Run(Codeunit::"CRM Integration Management");
    end;

    procedure SetCurrentlyCoupledCDSPayments(CDSPayment: Record "CDS sr_payment")
    begin
        CurrentlyCoupledCDSPayment := CDSPayment;
    end;
}
