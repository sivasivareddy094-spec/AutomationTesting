//SRBC-465 JSG 21012026
codeunit 50125 "Update Current Rent Rate"
{
    trigger OnRun()
    begin
        InsertTmpCustRentRateDtls();
        UpdateCustomerRent();
    end;

    local procedure InsertTmpCustRentRateDtls()
    begin
        TmpCustomer.Reset();
        TmpCustomer.DeleteAll();
        SalonRepublicSetup.Get();
        RecurringCharges.Reset();
        RecurringCharges.SetRange(IsBC, true);
        RecurringCharges.SetRange("Last Charged Date", Today);
        RecurringCharges.SetRange(Frequency, RecurringCharges.Frequency::Weekly);
        RecurringCharges.SetRange("Auto Charge Type", SalonRepublicSetup."LICENSE FEE");
        if RecurringCharges.FindSet() then
            repeat
                if not IsNullGuid(RecurringCharges."Agreement Schedule ID") then begin
                    AgreementScheduleRec.Get(RecurringCharges."Agreement Schedule ID");
                    if TmpCustomer.Get(RecurringCharges."Customer No.") then begin
                        TmpCustomer."Current Rent Rate" := AgreementScheduleRec.sr_weeklylicensefee;
                        TmpCustomer.Modify();
                    end else begin
                        TmpCustomer.Init();
                        TmpCustomer."No." := RecurringCharges."Customer No.";
                        TmpCustomer."Current Rent Rate" := AgreementScheduleRec.sr_weeklylicensefee;
                        TmpCustomer.Insert();
                    end;
                end;
            until RecurringCharges.Next() = 0;
    end;

    local procedure UpdateCustomerRent()

    begin
        //Updating Rent on Customer
        TmpCustomer.Reset();
        IF TmpCustomer.FindSet() then
            repeat
                CustomerRec.get(TmpCustomer."No.");
                if CustomerRec."Current Rent Rate" <> TmpCustomer."Current Rent Rate" then begin
                    CustomerRec."Current Rent Rate" := TmpCustomer."Current Rent Rate";
                    CustomerRec.Modify(true);
                end;
                AgreementRec.Get(CustomerRec."CRM Agreement ID");
                if AgreementRec."Current Rent Rate" <> TmpCustomer."Current Rent Rate" then begin
                    AgreementRec."Current Rent Rate" := TmpCustomer."Current Rent Rate";
                    AgreementRec.Modify();
                end;
            until TmpCustomer.Next() = 0;
    end;

    var
        TmpCustomer: Record "customer" temporary;
        RecurringCharges: Record "Recurring Charges";
        SalonRepublicSetup: Record "Salon Republic Setup";
        AgreementScheduleRec: Record "Agreement Schedule";
        CustomerRec: Record Customer;
        AgreementRec: Record Agreements;
}