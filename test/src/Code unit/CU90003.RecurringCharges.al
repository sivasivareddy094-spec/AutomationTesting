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


    [Test]
    procedure Test_CalculateRecurringChargeFrequencyDate_Weekly()
    var
        RecurringCharge: Record "Recurring Charges";
        EpaymentManagement: Codeunit "Epayment Management";
        ActualNextPaymentDate: Date;
        ExpectedNextPaymentDate: Date;
        StartDate: Date;
    begin
        // ARRANGE
        StartDate := Today - 20;

        RecurringCharge.Init();

        RecurringCharge.Frequency :=
            RecurringCharge.Frequency::Weekly;

        RecurringCharge."Start Date" := StartDate;

        // ACT
        ActualNextPaymentDate :=
            EpaymentManagement.CalculateRecurringChargeFrequencyDate(
                RecurringCharge);

        // Expected date:
        // StartDate + 7 days = Today - 13
        // Next date = Today - 6
        // Next date = Today + 1

        ExpectedNextPaymentDate := Today + 1;

        // ASSERT 1: Verify next payment date
        Assert.AreEqual(
            ExpectedNextPaymentDate,
            ActualNextPaymentDate,
            'Weekly frequency should return the next future payment date.');

        // ASSERT 2: Verify returned date is greater than Today
        Assert.IsTrue(
            ActualNextPaymentDate > Today,
            'Next weekly payment date should be greater than Today.');

    end;



}