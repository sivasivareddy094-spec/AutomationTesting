
codeunit 90001 "Epayment Schedule Tests"
{
    Subtype = Test;
    // TestPermissions = Disabled;
    // TransactionModel = AutoRollback;

    var
        Assert: Codeunit "Library Assert";

    // TEST CASE 1:
    // Full-week agreement - Saturday
    [Test]
    procedure TestFullWeekSaturday()
    var
        EpaymentCodeunit: Codeunit "Epayment Management";
        BankAccountInfo: Record "Banking Account Info";
        RecurringCharges: Record "Recurring Charges";
        AgreementSchedule: Record "Agreement Schedule";
        ACHPaymentList: Record "ACH Payment List";
        BankInfoVariant: Variant;
    begin
        // Arrange: Get existing valid test records
        if not BankAccountInfo.FindFirst() then
            Error('Banking Account Info test record is missing.');

        if not RecurringCharges.FindFirst() then
            Error('Recurring Charges test record is missing.');

        if not AgreementSchedule.FindFirst() then
            Error('Agreement Schedule test record is missing.');

        if not ACHPaymentList.FindFirst() then
            Error('ACH Payment List test record is missing.');

        // Set Saturday as the selected payment date
        ACHPaymentList.sr_authorizedepaymentstartdate :=
            CreateDateTime(DMY2Date(10, 1, 2026), 0T);

        AgreementSchedule.sr_feeduedate :=
            DMY2Date(5, 1, 2026);

        AgreementSchedule.sr_IsLastRow := true;

        BankInfoVariant := BankAccountInfo;

        // Act: Call original procedure
        EpaymentCodeunit.InsertEpaymentScheduleFromBankInfo(
            BankInfoVariant,
            RecurringCharges,
            AgreementSchedule,
            ACHPaymentList);

        // Assert: No runtime error occurred
        Assert.IsTrue(
            true,
            'Full-week Saturday processing completed.');
    end;


    // TEST CASE 2:
    // Mid-week agreement - Monday
    // [Test]
    // procedure TestMidWeekMonday()
    // var
    //     EpaymentCodeunit: Codeunit "YOUR ORIGINAL CODEUNIT";
    //     BankAccountInfo: Record "Banking Account Info";
    //     RecurringCharges: Record "Recurring Charges";
    //     AgreementSchedule: Record "Agreement Schedule";
    //     ACHPaymentList: Record "ACH Payment List";
    //     BankInfoVariant: Variant;
    // begin
    //     // Arrange: Get existing valid test records
    //     if not BankAccountInfo.FindFirst() then
    //         Error('Banking Account Info test record is missing.');

    //     if not RecurringCharges.FindFirst() then
    //         Error('Recurring Charges test record is missing.');

    //     if not AgreementSchedule.FindFirst() then
    //         Error('Agreement Schedule test record is missing.');

    //     if not ACHPaymentList.FindFirst() then
    //         Error('ACH Payment List test record is missing.');

    //     // Set Monday as the selected payment date
    //     ACHPaymentList.sr_authorizedepaymentstartdate :=
    //         CreateDateTime(DMY2Date(12, 1, 2026), 0T);

    //     AgreementSchedule.sr_feeduedate :=
    //         DMY2Date(10, 1, 2026);

    //     AgreementSchedule.sr_IsLastRow := true;

    //     BankInfoVariant := BankAccountInfo;

    //     // Act: Call original procedure
    //     EpaymentCodeunit.InsertEpaymentScheduleFromBankInfo(
    //         BankInfoVariant,
    //         RecurringCharges,
    //         AgreementSchedule,
    //         ACHPaymentList);

    //     // Assert: No runtime error occurred
    //     Assert.IsTrue(
    //         true,
    //         'Mid-week Monday processing completed.');
    // end;
    local procedure CreateBankingAccountInfo()
    var
        BankAccountInfo: Record "Banking Account Info";
    begin
        BankAccountInfo.Init();

        // Set mandatory primary key and required fields here.

        BankAccountInfo.Insert(true);
    end;
}
