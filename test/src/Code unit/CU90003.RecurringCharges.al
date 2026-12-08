codeunit 90003 "Recurring charges Tests"
{
    Subtype = Test;

    var
        Assert: Codeunit "Library Assert";

    // Start --> UpdateEpaymentAndRecurringCharge
    // [Test]
    // procedure Test_UpdateRecurringCharge_WeeklySaturday()
    // var
    //     RecurringCharge: Record "Recurring Charges";
    //     EpaymentManagement: Codeunit "Epayment Management";
    //     VariantValue: Variant;
    //     ChargeSystemId: Guid;
    // begin
    //     // ARRANGE
    //     RecurringCharge.Init();

    //     RecurringCharge.Frequency :=
    //         RecurringCharge.Frequency::Weekly;

    //     RecurringCharge."Due Day" :=
    //         RecurringCharge."Due Day"::Saturday;

    //     RecurringCharge."Week Day" :=
    //         RecurringCharge."Week Day"::Monday;

    //     RecurringCharge."Start Date" := Today;
    //     RecurringCharge."End Date" := CalcDate('<1Y>', Today);

    //     RecurringCharge.Inactive := false;
    //     RecurringCharge.IsBC := true;

    //     RecurringCharge.Insert(false);

    //     ChargeSystemId := RecurringCharge.SystemId;

    //     VariantValue := RecurringCharge;

    //     // ACT
    //     EpaymentManagement.UpdateEpaymentAndRecurringCharge(
    //         VariantValue);

    //     // ASSERT
    //     RecurringCharge.Reset();

    //     Assert.IsTrue(
    //         RecurringCharge.GetBySystemId(ChargeSystemId),
    //         'Recurring Charge record should exist.');

    //     Assert.AreEqual(
    //         RecurringCharge."Week Day"::Saturday,
    //         RecurringCharge."Week Day",
    //         'Week Day should be updated to Saturday.');

    //     Assert.AreEqual(
    //         RecurringCharge."Due Day"::Saturday,
    //         RecurringCharge."Due Day",
    //         'Due Day should remain Saturday.');
    // end;





    // [Test]
    // procedure Test_UpdateRecurringCharge_Monthly()
    // var
    //     RecurringCharge: Record "Recurring Charges";
    //     EpaymentManagement: Codeunit "Epayment Management";
    //     VariantValue: Variant;
    //     ChargeSystemId: Guid;
    //     StartDate: Date;
    //     ExpectedMonthDay: Integer;
    // begin
    //     // ARRANGE
    //     StartDate := DMY2Date(15, 3, 2027);
    //     ExpectedMonthDay := 15;

    //     RecurringCharge.Init();

    //     RecurringCharge.Frequency :=
    //         RecurringCharge.Frequency::Monthly;

    //     RecurringCharge."Start Date" := StartDate;
    //     RecurringCharge."End Date" :=
    //         CalcDate('<1Y>', StartDate);

    //     RecurringCharge.Inactive := false;
    //     RecurringCharge.IsBC := true;

    //     RecurringCharge.Insert(false);

    //     ChargeSystemId := RecurringCharge.SystemId;

    //     VariantValue := RecurringCharge;

    //     // ACT
    //     EpaymentManagement.UpdateEpaymentAndRecurringCharge(
    //         VariantValue);

    //     // ASSERT 1: Verify record exists
    //     Assert.IsTrue(
    //         RecurringCharge.GetBySystemId(ChargeSystemId),
    //         'Recurring Charge record should exist.');

    //     // ASSERT 2: Verify Month Day
    //     Assert.AreEqual(
    //         ExpectedMonthDay,
    //         RecurringCharge."Month Day",
    //         'Month Day should be updated to 15.');

    //     // ASSERT 3: Verify Frequency
    //     Assert.AreEqual(
    //         RecurringCharge.Frequency::Monthly,
    //         RecurringCharge.Frequency,
    //         'Frequency should remain Monthly.');

    //     // ASSERT 4: Verify Start Date
    //     Assert.AreEqual(
    //         StartDate,
    //         RecurringCharge."Start Date",
    //         'Start Date should remain unchanged.');

    // end;
    // <-- End UpdateEpaymentAndRecurringCharge

    // Start --> CalculateRecurringChargeFrequencyDate

    // [Test]
    // procedure Test_AdditionalSecurityDeposit_CustomerFound()
    // var
    //     EpaymentSchedule: Record "E Payment Schedule"
    //     EpaymentManagement: Codeunit "Epayment Management";
    //     ActualNextPaymentDate: Date;
    //     ExpectedNextPaymentDate: Date;
    //     StartDate: Date;
    // begin
    //     // ARRANGE
    //     StartDate := Today - 20;

    //     EpaymentSchedule.Init();
    //     EpaymentSchedule.Frequency :=
    //         EpaymentSchedule.Frequency::Weekly;

    //     EpaymentSchedule."Start Date" := StartDate;

    //     // ACT
    //     ActualNextPaymentDate :=
    //         EpaymentManagement.CalculateEpaymentScheduleNextPaymentDate(
    //             EpaymentSchedule);

    //     // ASSERT
    //     ExpectedNextPaymentDate := Today + 1;

    //     Assert.AreEqual(
    //         ExpectedNextPaymentDate,
    //         ActualNextPaymentDate,
    //         'Weekly frequency should return the next future payment date.');

    //     Assert.IsTrue(
    //         ActualNextPaymentDate > Today,
    //         'Next weekly payment date should be greater than Today.');
    // end;


    // [Test]
    // procedure Test_CreateRecurringChargesLASecurity_AgreementStatus()
    // var
    //     EpaymentSchedule: Record "E Payment Schedule";
    //     EpaymentManagement: Codeunit "Epayment Management";
    //     ActualNextPaymentDate: Date;
    //     ExpectedNextPaymentDate: Date;
    //     StartDate: Date;
    // begin
    //     // ARRANGE
    //     StartDate := Today - 5;

    //     EpaymentSchedule.Init();

    //     EpaymentSchedule.Frequency :=
    //         EpaymentSchedule.Frequency::Daily;

    //     EpaymentSchedule."Start Date" := StartDate;

    //     // ACT
    //     ActualNextPaymentDate :=
    //         EpaymentManagement.CalculateEpaymentScheduleNextPaymentDate(
    //             EpaymentSchedule);

    //     // ASSERT
    //     ExpectedNextPaymentDate := Today + 1;

    //     Assert.AreEqual(
    //         ExpectedNextPaymentDate,
    //         ActualNextPaymentDate,
    //         'Daily frequency should return the next future payment date.');

    //     Assert.IsTrue(
    //         ActualNextPaymentDate > Today,
    //         'Next daily payment date should be greater than Today.');
    // end;

    // <-- End CalculateRecurringChargeFrequencyDate

    // [Test]
    // procedure Test_AdditionalSecurityDeposit_CustomerFound()
    // var
    //     AgreementRec: Record Agreements;
    //     // Replace with the actual codeunit containing the procedure.
    //     EpaymentManagement: Codeunit "Epayment Management";
    // begin
    //     // ARRANGE
    //     // Ensure SRSETUP exists.
    //     // Ensure no customer exists with this Agreement ID.

    //     AgreementRec.Init();
    //     AgreementRec."Agreement ID" := CreateGuid();
    //     AgreementRec."Current Agreement Start Date" := DMY2Date(1, 12, 2026);
    //     AgreementRec."Current Agreement End Date" := DMY2Date(30, 11, 2027);
    //     AgreementRec.sr_AdditionalSecurityDepAmt := 500;

    //     // ACT
    //     EpaymentManagement.CreateAdditionalSecurityDepositLines(
    //         AgreementRec);

    //     // ASSERT
    //     // Verify that no recurring charge was created
    //     // for this Agreement ID.
    // end;


    // [Test]
    // procedure Test_CreateRecurringChargesLASecurity_AgreementStatus()
    // var
    //     AgreementRec: Record Agreements;
    //     RecurringCharges: Record "Recurring Charges";
    //     LASecurityManagement: Codeunit "YOUR CODEUNIT NAME";
    // begin
    //     // ARRANGE
    //     // Prepare a valid persisted Agreement,
    //     // Customer and Salon Republic Setup.

    //     CreateLASecurityTestData(AgreementRec, 2000);

    //     // ACT
    //     LASecurityManagement.CreateRecurringChargesLASecurity(
    //         AgreementRec);

    //     // ASSERT
    //     AgreementRec.Get(AgreementRec."Agreement ID");

    //     Assert.AreEqual(
    //         AgreementRec.sr_docusignintegrastatus_la::Completed,
    //         AgreementRec.sr_docusignintegrastatus_la,
    //         'Agreement DocuSign LA status should be Completed.');

    //     Assert.IsTrue(
    //         AgreementRec.LASecurity,
    //         'Agreement LASecurity field should be TRUE.');

    //     // Verify recurring charge creation also happened.
    //     RecurringCharges.Reset();
    //     RecurringCharges.SetRange(
    //         "Agreement ID",
    //         AgreementRec."Agreement ID");

    //     RecurringCharges.SetRange(
    //         "LA Security Deposit",
    //         true);

    //     Assert.IsTrue(
    //         RecurringCharges.FindFirst(),
    //         'LA Security recurring charge should exist.');
    // end;


}