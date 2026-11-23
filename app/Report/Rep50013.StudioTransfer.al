report 50013 "Create Reverse Entries"
{
    ApplicationArea = All;
    Caption = 'Create Reverse Entries';
    UsageCategory = ReportsAndAnalysis;
    ProcessingOnly = true;
    Permissions = tabledata "Gen. Journal Line" = RIMD;

    dataset
    {
        dataitem(Integer; Integer)
        {
            DataItemTableView = where(Number = const(1));

            trigger OnAfterGetRecord()

            var

            begin
                StudioTransferProcess();

            end;
        }
    }
    requestpage
    {
        layout
        {
            area(content)
            {
                field(FromCUstomer; FromCUstomer)
                {
                    ApplicationArea = all;
                    TableRelation = Customer;
                    Caption = 'From Customer';
                }
                field(ToCustomer; ToCustomer)
                {
                    ApplicationArea = all;
                    TableRelation = Customer;
                    Caption = 'To Customer';
                }
                field(Date; Date)
                {
                    ApplicationArea = all;

                }


            }
        }
        actions
        {
        }
    }



    var
        myInt: Integer;
        FromCUstomer: Code[50];
        ToCustomer: Code[50];
        Date: Date;


    local procedure StudioTransferProcess()
    var
        myInt: Integer;
        CustomerRec: Record Customer;
        CLERec: Record "Cust. Ledger Entry";
        GJLine: Record "Gen. Journal Line";
        Lineno: Integer;
        SalonRepubliSetup: Record "Salon Republic Setup";
        GJLineRec: Record "Gen. Journal Line";
    begin
        SalonRepubliSetup.Get();
        SalonRepubliSetup.TestField("Studio Transfer Template");
        SalonRepubliSetup.TestField("Studio Transfer Batch");
        CLERec.Reset();
        CLERec.SetRange("Customer No.", FromCUstomer);
        CLERec.SetRange(Open, true);
        if CLERec.FindFirst() then begin
            repeat
                CLERec.CalcFields("Remaining Amount");
                GJLineRec.RESET();
                GJLineRec.SETRANGE("Journal Template Name", SalonRepubliSetup."Studio Transfer Template");
                GJLineRec.SETRANGE("Journal Batch Name", SalonRepubliSetup."Studio Transfer Batch");
                IF GJLineRec.FINDLAST THEN
                    Lineno := GJLineRec."Line No." + 10000
                ELSE
                    Lineno := 10000;
                GJLine.INIT();
                GJLine.VALIDATE("Journal Template Name", SalonRepubliSetup."Studio Transfer Template");
                GJLine.VALIDATE("Journal Batch Name", SalonRepubliSetup."Studio Transfer Batch");
                GJLine.VALIDATE("Line No.", Lineno);
                GJLine.VALIDATE("Document No.", ('ST' + CLERec."Document No."));
                GJLine.VALIDATE("Account Type", GJLine."Account Type"::Customer);
                GJLine.Validate("Account No.", FromCUstomer);
                GJLine.Validate("Bal. Account Type", CLERec."Bal. Account Type");
                GJLine.Validate("Bal. Account No.", CLERec."Bal. Account No.");
                GJLine.Validate("Shortcut Dimension 1 Code", CLERec."Global Dimension 1 Code");
                GJLine.Validate("Shortcut Dimension 2 Code", CLERec."Global Dimension 2 Code");
                GJLine.Validate(Description, CLERec.Description);
                GJLine.Validate("External Document No.", CLERec."External Document No.");
                GJLine.Validate(Amount, (CLERec."Remaining Amount" * -1));
                GJLine.Validate("Posting Date", Today);
                GJLine.Validate("Applies-to Doc. Type", CLERec."Document Type");
                GJLine.Validate("Applies-to Doc. No.", CLERec."Document No.");
                GJLine.Validate("Charge Payment Type", CLERec."Charge/Payment Type");
                GJLine.Validate("Studio Transfer", true);
                GJLine.INSERT(true);
                // to 
                Lineno += 10000;
                GJLine.INIT();
                GJLine.VALIDATE("Journal Template Name", SalonRepubliSetup."Studio Transfer Template");
                GJLine.VALIDATE("Journal Batch Name", SalonRepubliSetup."Studio Transfer Batch");
                GJLine.VALIDATE("Line No.", Lineno);
                GJLine.VALIDATE("Document Type", CLERec."Document Type");
                GJLine.VALIDATE("Document No.", ('ST' + CLERec."Document No."));
                GJLine.VALIDATE("Account Type", GJLine."Account Type"::Customer);
                GJLine.Validate("Account No.", ToCustomer);
                GJLine.Validate("Bal. Account Type", CLERec."Bal. Account Type");
                GJLine.Validate("Bal. Account No.", CLERec."Bal. Account No.");
                GJLine.Validate("Shortcut Dimension 1 Code", CLERec."Global Dimension 1 Code");
                GJLine.Validate("Shortcut Dimension 2 Code", CLERec."Global Dimension 2 Code");
                GJLine.Validate(Description, CLERec.Description);
                GJLine.Validate("External Document No.", CLERec."External Document No.");
                GJLine.Validate(Amount, CLERec."Remaining Amount");
                GJLine.Validate("Posting Date", Today);
                GJLine.Validate("Charge Payment Type", CLERec."Charge/Payment Type");
                //GJLine.Validate("Applies-to Doc. No.", CLERec."Document No.");
                GJLine.Validate("Studio Transfer", true);
                GJLine.INSERT(true);
            until CLERec.Next() = 0;
            Message('Created');
        end;


    end;
}