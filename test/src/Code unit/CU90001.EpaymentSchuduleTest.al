
codeunit 90001 "Epayment Schedule Tests"
{
    Subtype = Test;
    // TestPermissions = Disabled;
    // TransactionModel = AutoRollback;

    var
        Assert: Codeunit "Library Assert";

    // TEST CASE 1: Full Week - Saturday
    // This test case verifies that when the payment date falls on a Saturday, the ACH payment schedule is generated correctly.
    [Test]
    procedure TestFullWeekSaturday()
    var
        EpaymentCodeunit: Codeunit "Epayment Management";
        BankAccountInfo: Record "Banking Account Info";
        RecurringCharges: Record "Recurring Charges";
        AgreementSchedule: Record "Agreement Schedule";
        ACHPaymentList: Record "ACH Payment List";
        EpaymentSchedule: Record "E Payment Schedule";
        BankInfoVariant: Variant;
        PaymentDate: Date;
        FeeDueDate: Date;
        ActualCount: Integer;
    begin
        // ARRANGE

        PaymentDate := DMY2Date(10, 1, 2026);
        FeeDueDate := DMY2Date(5, 1, 2026);

        CheckSetup();

        CreateTestData(
            BankAccountInfo,
            RecurringCharges,
            AgreementSchedule,
            ACHPaymentList,
            PaymentDate,
            FeeDueDate);

        // ASSERT 1: Verify Saturday
        Assert.AreEqual(
            6,
            Date2DWY(PaymentDate, 1),
            'Payment date should be Saturday.');

        // ASSERT 2: Verify Agreement Schedule Fee Due Date
        Assert.AreEqual(
            FeeDueDate,
            AgreementSchedule.sr_feeduedate,
            'Agreement fee due date is incorrect.');

        // ASSERT 3: Verify ACH Payment Start Date
        Assert.AreEqual(
            PaymentDate,
            DT2Date(ACHPaymentList.sr_authorizedepaymentstartdate),
            'ACH payment start date is incorrect.');

        // ACT

        BankInfoVariant := BankAccountInfo;

        EpaymentCodeunit.InsertEpaymentScheduleFromBankInfo(
            BankInfoVariant,
            RecurringCharges,
            AgreementSchedule,
            ACHPaymentList);

        // ASSERT 4: Verify E-Payment Schedule creation

        EpaymentSchedule.Reset();

        EpaymentSchedule.SetRange(
            "Agreement ID",
            ACHPaymentList."Agreement ID");

        EpaymentSchedule.SetRange(
            "ACH Payment ID",
            ACHPaymentList."ACH Payments ID");

        EpaymentSchedule.SetRange(
            "CRM Renewal",
            false);

        ActualCount := EpaymentSchedule.Count();

        Assert.IsTrue(
            ActualCount > 0,
            'E-Payment Schedule should be created for Saturday payment.');

        // ASSERT 5: Verify that the created record exists

        Assert.IsTrue(
            EpaymentSchedule.FindFirst(),
            'E-Payment Schedule record was not found.');

    end;


    // // TEST CASE 2: Mid Week - Monday
    // // This test case verifies that when the payment date falls on a Monday, the ACH payment schedule is generated correctly.
    // [Test]
    // procedure TestMidWeekMonday()
    // var
    //     EpaymentCodeunit: Codeunit "Epayment Management";
    //     BankAccountInfo: Record "Banking Account Info";
    //     RecurringCharges: Record "Recurring Charges";
    //     AgreementSchedule: Record "Agreement Schedule";
    //     ACHPaymentList: Record "ACH Payment List";
    //     BankInfoVariant: Variant;
    //     PaymentDate: Date;
    //     FeeDueDate: Date;
    // begin
    //     // Arrange
    //     PaymentDate := DMY2Date(12, 1, 2026);
    //     FeeDueDate := DMY2Date(10, 1, 2026);

    //     CheckSetup();

    //     CreateTestData(
    //         BankAccountInfo,
    //         RecurringCharges,
    //         AgreementSchedule,
    //         ACHPaymentList,
    //         PaymentDate,
    //         FeeDueDate);

    //     // Assert - Input validation
    //     Assert.AreEqual(
    //         1,
    //         Date2DWY(PaymentDate, 1),
    //         'Payment date should be Monday.');

    //     Assert.AreEqual(
    //         FeeDueDate,
    //         AgreementSchedule.sr_feeduedate,
    //         'Agreement fee due date is incorrect.');

    //     Assert.IsTrue(
    //         AgreementSchedule.sr_IsLastRow,
    //         'Agreement should be marked as last row.');

    //     // Act
    //     BankInfoVariant := BankAccountInfo;

    //     EpaymentCodeunit.InsertEpaymentScheduleFromBankInfo(
    //         BankInfoVariant,
    //         RecurringCharges,
    //         AgreementSchedule,
    //         ACHPaymentList);
    // end;


    // // TEST CASE 3: Staggered End Date - Wednesday
    // // This test case verifies that when the payment date falls on a Wednesday, the ACH payment schedule is generated correctly.
    // [Test]
    // procedure TestStaggeredEndDateMidWeek()
    // var
    //     EpaymentCodeunit: Codeunit "Epayment Management";
    //     BankAccountInfo: Record "Banking Account Info";
    //     RecurringCharges: Record "Recurring Charges";
    //     AgreementSchedule: Record "Agreement Schedule";
    //     ACHPaymentList: Record "ACH Payment List";
    //     BankInfoVariant: Variant;
    //     PaymentDate: Date;
    //     FeeDueDate: Date;
    //     StaggeredEndDate: Date;
    // begin
    //     // Arrange
    //     PaymentDate := DMY2Date(10, 1, 2026);
    //     FeeDueDate := DMY2Date(5, 1, 2026);
    //     StaggeredEndDate := DMY2Date(14, 1, 2026);

    //     CheckSetup();

    //     CreateTestData(
    //         BankAccountInfo,
    //         RecurringCharges,
    //         AgreementSchedule,
    //         ACHPaymentList,
    //         PaymentDate,
    //         FeeDueDate);

    //     AgreementSchedule.sr_IsLastRow := false;
    //     AgreementSchedule."Staggered End Due Date" :=
    //         StaggeredEndDate;

    //     AgreementSchedule.Modify(false);

    //     // Assert - Input validation
    //     Assert.AreEqual(
    //         6,
    //         Date2DWY(PaymentDate, 1),
    //         'Payment date should be Saturday.');

    //     Assert.AreEqual(
    //         3,
    //         Date2DWY(StaggeredEndDate, 1),
    //         'Staggered end date should be Wednesday.');

    //     Assert.IsFalse(
    //         AgreementSchedule.sr_IsLastRow,
    //         'Agreement should not be the last row.');

    //     // Act
    //     BankInfoVariant := BankAccountInfo;

    //     EpaymentCodeunit.InsertEpaymentScheduleFromBankInfo(
    //         BankInfoVariant,
    //         RecurringCharges,
    //         AgreementSchedule,
    //         ACHPaymentList);
    // end;


    // VALIDATE SETUP
    // local procedure CheckSetup()
    // var
    //     SalonRepublicSetup: Record "Salon Republic Setup";
    // begin
    //     Assert.IsTrue(
    //         SalonRepublicSetup.Get(),
    //         'Salon Republic Setup record is missing.');

    //     Assert.IsTrue(
    //         SalonRepublicSetup."Convenience Fee" <> 0,
    //         'Convenience Fee must be configured.');
    // end;

    // Keep your existing CreateTestData() procedure here.
}
