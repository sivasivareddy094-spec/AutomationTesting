codeunit 90003 "Recurring charges Tests"
{
    Subtype = Test;

    var
        Assert: Codeunit "Library Assert";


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





    [Test]
    procedure Test_UpdateRecurringCharge_Monthly()
    var
        RecurringCharge: Record "Recurring Charges";
        EpaymentManagement: Codeunit "Epayment Management";
        VariantValue: Variant;
        ChargeSystemId: Guid;
        StartDate: Date;
        ExpectedMonthDay: Integer;
    begin
        // ARRANGE
        StartDate := DMY2Date(15, 3, 2027);
        ExpectedMonthDay := 15;

        RecurringCharge.Init();

        RecurringCharge.Frequency :=
            RecurringCharge.Frequency::Monthly;

        RecurringCharge."Start Date" := StartDate;
        RecurringCharge."End Date" :=
            CalcDate('<1Y>', StartDate);

        RecurringCharge.Inactive := false;
        RecurringCharge.IsBC := true;

        RecurringCharge.Insert(false);

        ChargeSystemId := RecurringCharge.SystemId;

        VariantValue := RecurringCharge;

        // ACT
        EpaymentManagement.UpdateEpaymentAndRecurringCharge(
            VariantValue);

        // ASSERT 1: Verify record exists
        Assert.IsTrue(
            RecurringCharge.GetBySystemId(ChargeSystemId),
            'Recurring Charge record should exist.');

        // ASSERT 2: Verify Month Day
        Assert.AreEqual(
            ExpectedMonthDay,
            RecurringCharge."Month Day",
            'Month Day should be updated to 15.');

        // ASSERT 3: Verify Frequency
        Assert.AreEqual(
            RecurringCharge.Frequency::Monthly,
            RecurringCharge.Frequency,
            'Frequency should remain Monthly.');

        // ASSERT 4: Verify Start Date
        Assert.AreEqual(
            StartDate,
            RecurringCharge."Start Date",
            'Start Date should remain unchanged.');

    end;





    // [Test]
    // procedure Test_UpdateEpaymentSchedule_Quarterly()
    // var
    //     EPaymentSchedule: Record "E Payment Schedule";
    //     EpaymentManagement: Codeunit "Epayment Management";
    //     VariantValue: Variant;
    //     ScheduleSystemId: Guid;
    //     StartDate: Date;
    // begin
    //     // ARRANGE
    //     StartDate := DMY2Date(15, 3, 2027);

    //     EPaymentSchedule.Init();

    //     EPaymentSchedule.Frequency :=
    //         EPaymentSchedule.Frequency::Quarterly;

    //     EPaymentSchedule."Start Date" := StartDate;

    //     EPaymentSchedule."End Date" :=
    //         CalcDate('<1Y>', StartDate);

    //     EPaymentSchedule.Inactive := true;
    //     EPaymentSchedule.sr_IsBC := true;

    //     EPaymentSchedule.Insert(false);

    //     ScheduleSystemId := EPaymentSchedule.SystemId;

    //     VariantValue := EPaymentSchedule;

    //     // ACT
    //     EpaymentManagement.UpdateEpaymentAndRecurringCharge(
    //         VariantValue);

    //     // ASSERT 1: Verify record exists
    //     Assert.IsTrue(
    //         EPaymentSchedule.GetBySystemId(ScheduleSystemId),
    //         'E-Payment Schedule record should exist.');

    //     // ASSERT 2: Verify Month Day
    //     Assert.AreEqual(
    //         15,
    //         EPaymentSchedule."Month Day",
    //         'Quarterly schedule Month Day should be 15.');

    //     // ASSERT 3: Verify Month Name
    //     Assert.AreEqual(
    //         EPaymentSchedule."Month Name"::March,
    //         EPaymentSchedule."Month Name",
    //         'Quarterly schedule Month Name should be March.');

    //     // ASSERT 4: Verify Frequency
    //     Assert.AreEqual(
    //         EPaymentSchedule.Frequency::Quarterly,
    //         EPaymentSchedule.Frequency,
    //         'Frequency should remain Quarterly.');

    //     // ASSERT 5: Verify Start Date
    //     Assert.AreEqual(
    //         StartDate,
    //         EPaymentSchedule."Start Date",
    //         'Start Date should remain unchanged.');
    // end;


}