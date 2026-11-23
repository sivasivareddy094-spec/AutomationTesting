//SRBC-413 - SY - 10092025 - Did changes for Jira-413
//SRBC-471 - SY - 21012026 - Did changes OnRun trigger for insert Epayment Schedule
codeunit 50113 "Create Charges Job"
{
    trigger OnRun()
    var
        myInt: Integer;
        PaymentSR: Record "Payments SR BC";
        AgreementSchedule: Record "Agreement Schedule";
        ReccChargeMgmt: Codeunit "Recurring Charges Mgt.";
        RecurringCharges: Record "Recurring Charges";
        Variant: Variant;
        Variant2: Variant;
        AgreementSchedule1: Record "Agreement Schedule"; //SRBC-413 JSG 10092025
        AgreementSchedule2: Record "Agreement Schedule"; //SRBC-413 JSG 10092025
        Agreement_lRec: Record Agreements; //SRBC-413 JSG 10092025
        CalcCurrAgreementStartDate: date;//SRBC-413 JSG 10092025
        MODRecurringCharges: Record "Recurring Charges";//SRBC-471 JSG 12012026
        EpaymentScheduleMgnt: Codeunit "Epayment Management";//SRBC-471 JSG 12012026
        EPaymentSchedules: Record "E Payment Schedule";//SRBC-471 JSG 12012026
    begin
        //Create Charges from Payments SR.
        PaymentSR.Reset();
        PaymentSR.SetRange("Recurring Entry No.", 0);
        if PaymentSR.FindSet() then begin
            repeat
                Variant := PaymentSR;
                ReccChargeMgmt.InsertRecurringLicenseFeeCharges(Variant);
                ReccChargeMgmt.UpdateBCLocationSalonCode(PaymentSR);
            until PaymentSR.Next() = 0;
        end;

        //SRBC-413 Start JSG 10092025
        //Update Current Agreement Start Date and End Date in Agreement Schedule
        AgreementSchedule1.Reset();
        AgreementSchedule1.SetCurrentKey(SystemCreatedAt);
        AgreementSchedule1.SetRange("Recurring Entry No.", 0);
        AgreementSchedule1.SetRange("Recurring Charge Created Date", 0D);
        if AgreementSchedule1.FindSet() then begin
            repeat
                if (AgreementSchedule1."Current Agrement Start Date" = 0D) or (AgreementSchedule1."Current Agrement End Date" = 0D) then begin
                    Agreement_lRec.Reset();
                    if Agreement_lRec.Get(AgreementSchedule1.sr_agreementid) then begin
                        AgreementSchedule2.Reset();
                        AgreementSchedule2.SetCurrentKey(sr_feeduedate);
                        AgreementSchedule2.SetRange(sr_agreementid, AgreementSchedule1.sr_agreementid);
                        AgreementSchedule2.SetRange(Sequence, AgreementSchedule1.Sequence);
                        if AgreementSchedule2.FindFirst() then begin
                            if (AgreementSchedule1."Current Agrement Start Date" = 0D) or (AgreementSchedule1."Current Agrement End Date" = 0D) then begin
                                if (Agreement_lRec."Current Agreement Start Date" >= AgreementSchedule1.sr_feeduedate) and (Agreement_lRec."Current Agreement End Date" >= AgreementSchedule1.sr_feeduedate) then begin
                                    if Agreement_lRec."Current Agreement End Date" > Agreement_lRec."Current Agreement Start Date" then begin
                                        AgreementSchedule1.Validate("Current Agrement Start Date", Agreement_lRec."Current Agreement Start Date");
                                        AgreementSchedule1.Validate("Current Agrement End Date", Agreement_lRec."Current Agreement End Date");
                                    end;
                                end else begin
                                    if (AgreementSchedule1."No. of Days for Disc" <> 0) and (AgreementSchedule1.new_abatementfee <> 0) then begin
                                        Clear(CalcCurrAgreementStartDate);
                                        CalcCurrAgreementStartDate := (AgreementSchedule1.sr_feeduedate - AgreementSchedule1."No. of Days for Disc") + 1;
                                        if (CalcCurrAgreementStartDate = Agreement_lRec."Current Agreement Start Date") and
                                         (Agreement_lRec."Current Agreement End Date" > Agreement_lRec."Current Agreement Start Date") then begin
                                            AgreementSchedule1.Validate("Current Agrement Start Date", Agreement_lRec."Current Agreement Start Date");
                                            AgreementSchedule1.Validate("Current Agrement End Date", Agreement_lRec."Current Agreement End Date");
                                        end;
                                    end else begin
                                        if (AgreementSchedule1."No. of Days for Disc" = 0) and (AgreementSchedule1.new_abatementfee = 0) then begin
                                            Clear(CalcCurrAgreementStartDate);
                                            CalcCurrAgreementStartDate := (AgreementSchedule1.sr_feeduedate - ((AgreementSchedule1.sr_from - 1) * 7)) + 1;
                                            if (Agreement_lRec."Current Agreement Start Date" = CalcCurrAgreementStartDate) and (Agreement_lRec."Current Agreement End Date" >= AgreementSchedule1.sr_feeduedate) then
                                                if Agreement_lRec."Current Agreement End Date" > Agreement_lRec."Current Agreement Start Date" then begin
                                                    AgreementSchedule1.Validate("Current Agrement Start Date", Agreement_lRec."Current Agreement Start Date");
                                                    AgreementSchedule1.Validate("Current Agrement End Date", Agreement_lRec."Current Agreement End Date");
                                                end;
                                        end;
                                    end;
                                end;
                                if (AgreementSchedule1.new_abatementfee <> 0) AND (AgreementSchedule1.sr_weeklylicensefee <> 0) then begin
                                    if AgreementSchedule1."Current Agrement Start Date" <> 0D then begin
                                        AgreementSchedule1."Discount Start Date" := AgreementSchedule1."Current Agrement Start Date" - 1;
                                        AgreementSchedule1."Discount End Date" := AgreementSchedule1."Discount Start Date" + AgreementSchedule1."No. of Days for Disc" - 1;
                                    end;
                                end;
                            end;
                        end;
                    end;
                    AgreementSchedule1."No. of Weeks" := (AgreementSchedule1.sr_to - AgreementSchedule1.sr_from) + 1;
                    If not AgreementSchedule1.sr_IsLastRow then begin
                        if (AgreementSchedule1.new_abatementfee <> 0) AND (AgreementSchedule1.sr_weeklylicensefee <> 0) then begin
                            if AgreementSchedule1."Current Agrement Start Date" <> 0D then
                                AgreementSchedule1."Staggered End Due Date" := CalcDate(Format(AgreementSchedule1."No. of Weeks") + 'W', AgreementSchedule1."Current Agrement Start Date" - 1)
                        end else
                            AgreementSchedule1."Staggered End Due Date" := CalcDate(Format(AgreementSchedule1."No. of Weeks") + 'W', AgreementSchedule1.sr_feeduedate);
                    end else begin
                        if AgreementSchedule1."Current Agrement End Date" <> 0D then
                            AgreementSchedule1."Staggered End Due Date" := AgreementSchedule1."Current Agrement End Date";
                    end;
                    AgreementSchedule1.Modify();
                end;
            until AgreementSchedule1.Next() = 0;
        end;
        //SRBC-413 End JSG 10092025

        //Create Charges from Agg Schedule.
        AgreementSchedule.Reset();
        AgreementSchedule.SetRange("Recurring Entry No.", 0);
        AgreementSchedule.SetFilter(Sequence, '<>%1', 0); //SRBC-413 JSG 10092025
        AgreementSchedule.SetFilter("Staggered End Due Date", '<>%1', 0D);
        if AgreementSchedule.FindSet() then begin
            repeat
                RecurringCharges.Reset();
                RecurringCharges.SetRange("Agreement Schedule ID", AgreementSchedule.sr_agreementscheduleId);
                if not RecurringCharges.FindFirst() then begin
                    Variant := AgreementSchedule;
                    ReccChargeMgmt.InsertRecurringLicenseFeeCharges(Variant);
                end;
            until AgreementSchedule.Next() = 0;
        end;
        //SRBC-471 Start JSG 12012026
        AgreementSchedule.Reset();
        AgreementSchedule.SetRange("Epayment Schedule Created", false);
        AgreementSchedule.SetFilter("Highest Amount", '<>%1', 0);
        AgreementSchedule.SetFilter(Sequence, '<>%1', 0);
        AgreementSchedule.SetFilter("Staggered End Due Date", '<>%1', 0D);
        if AgreementSchedule.FindSet() then begin
            repeat
                if (AgreementSchedule."CRM Renewal") or (AgreementSchedule.sr_renewalLADocuSign) then
                    if (AgreementSchedule."Current Agrement Start Date" <> 0D) and (AgreementSchedule."Current Agrement End Date" <> 0D) then
                        if not AgreementSchedule."Epayment Schedule Created" and (AgreementSchedule."Epayment Schedule Created Date" = 0D) and (AgreementSchedule."Epayment Schedule Created Time" = 0T) then begin
                            EPaymentSchedules.Reset();
                            EPaymentSchedules.SetRange("Agreement Schedule ID", AgreementSchedule.sr_agreementscheduleId);
                            if not EPaymentSchedules.FindFirst() then
                                EpaymentScheduleMgnt.InsertEpaymentScheduleFromCRMRenewal(AgreementSchedule, MODRecurringCharges);
                        end;
            until AgreementSchedule.Next() = 0;
        end;
        //SRBC-471 End JSG 12012026
    end;
}