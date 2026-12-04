codeunit 90000 "Discount Calculation Tests"
{
    Subtype = Test;

    var
        Assert: Codeunit "Library Assert";

    [Test]
    procedure Test_UpdateRecurringCharge_WeeklySaturday()
    var
        RecurringCharge: Record "Recurring Charges";
        EpaymentManagement: Codeunit "Epayment Management";
        VariantValue: Variant;
        ChargeSystemId: Guid;
    begin
        // Arrange
        RecurringCharge.Init();
        RecurringCharge.Frequency :=
            RecurringCharge.Frequency::Weekly;
        RecurringCharge."Due Day" :=
            RecurringCharge."Due Day"::Saturday;
        RecurringCharge."Week Day" :=
            RecurringCharge."Week Day"::Monday;
        RecurringCharge."Start Date" := DMY2Date(10, 1, 2027);
        RecurringCharge."End Date" := CalcDate('<1Y>', Today);
        RecurringCharge.Inactive := false;
        RecurringCharge.IsBC := true;

        RecurringCharge.Insert(false);
        ChargeSystemId := RecurringCharge.SystemId;

        VariantValue := RecurringCharge;

        // Act
        EpaymentManagement.UpdateEpaymentAndRecurringCharge(
            VariantValue);

        // Assert
        RecurringCharge.GetBySystemId(ChargeSystemId);

        Assert.AreEqual(
            RecurringCharge."Week Day"::Saturday,
            RecurringCharge."Week Day",
            'Week Day should be updated to Saturday.');
    end;


    // [Test]
    // procedure Test_UpdateRecurringCharge_Monthly()
    // var
    //     RecurringCharge: Record "Recurring Charges";
    //     EpaymentManagement: Codeunit "Epayment Management";
    //     VariantValue: Variant;
    //     ChargeSystemId: Guid;
    // begin
    //     // Arrange
    //     RecurringCharge.Init();
    //     RecurringCharge.Frequency :=
    //         RecurringCharge.Frequency::Monthly;
    //     RecurringCharge."Start Date" := DMY2Date(15, 3, 2027);
    //     RecurringCharge."End Date" := CalcDate('<1Y>', Today);
    //     RecurringCharge.Inactive := false;
    //     RecurringCharge.IsBC := true;

    //     RecurringCharge.Insert(false);
    //     ChargeSystemId := RecurringCharge.SystemId;

    //     VariantValue := RecurringCharge;

    //     // Act
    //     EpaymentManagement.UpdateEpaymentAndRecurringCharge(
    //         VariantValue);

    //     // Assert
    //     RecurringCharge.GetBySystemId(ChargeSystemId);

    //     Assert.AreEqual(
    //         15,
    //         RecurringCharge."Month Day",
    //         'Month Day should be updated to 15.');
    // end;


    // [Test]
    // procedure Test_UpdateEpaymentSchedule_Quarterly()
    // var
    //     EPaymentSchedule: Record "E Payment Schedule";
    //     EpaymentManagement: Codeunit "Epayment Management";
    //     VariantValue: Variant;
    //     ScheduleSystemId: Guid;
    // begin
    //     // Arrange
    //     EPaymentSchedule.Init();
    //     EPaymentSchedule.Frequency :=
    //         EPaymentSchedule.Frequency::Quarterly;
    //     EPaymentSchedule."Start Date" := DMY2Date(15, 3, 2027);
    //     EPaymentSchedule."End Date" := CalcDate('<1Y>', Today);
    //     EPaymentSchedule.Inactive := true;
    //     EPaymentSchedule.sr_IsBC := true;

    //     EPaymentSchedule.Insert(false);
    //     ScheduleSystemId := EPaymentSchedule.SystemId;

    //     VariantValue := EPaymentSchedule;

    //     // Act
    //     EpaymentManagement.UpdateEpaymentAndRecurringCharge(
    //         VariantValue);

    //     // Assert
    //     EPaymentSchedule.GetBySystemId(ScheduleSystemId);

    //     Assert.AreEqual(
    //         15,
    //         EPaymentSchedule."Month Day",
    //         'Quarterly schedule Month Day should be 15.');

    //     Assert.AreEqual(
    //         EPaymentSchedule."Month Name"::March,
    //         EPaymentSchedule."Month Name",
    //         'Quarterly schedule Month Name should be March.');
    // end;

}