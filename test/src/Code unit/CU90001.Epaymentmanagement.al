
codeunit 90001 "Epayment Schedule Tests"
{
    Subtype = Test;
    TestPermissions = Disabled;
    TransactionModel = AutoRollback;

    // TEST CASE 1: Full Week - Saturday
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
        // Arrange
        CreateTestData(
            BankAccountInfo,
            RecurringCharges,
            AgreementSchedule,
            ACHPaymentList,
            DMY2Date(10, 1, 2026),
            DMY2Date(5, 1, 2026));

        BankInfoVariant := BankAccountInfo;

        // Act
        EpaymentCodeunit.InsertEpaymentScheduleFromBankInfo(
            BankInfoVariant,
            RecurringCharges,
            AgreementSchedule,
            ACHPaymentList);
    end;


    // TEST CASE 2: Mid Week - Monday
    // [Test]
    // procedure TestMidWeekMonday()
    // var
    //     EpaymentCodeunit: Codeunit "Epayment Management";
    //     BankAccountInfo: Record "Banking Account Info";
    //     RecurringCharges: Record "Recurring Charges";
    //     AgreementSchedule: Record "Agreement Schedule";
    //     ACHPaymentList: Record "ACH Payment List";
    //     BankInfoVariant: Variant;
    // begin
    //     // Arrange
    //     CreateTestData(
    //         BankAccountInfo,
    //         RecurringCharges,
    //         AgreementSchedule,
    //         ACHPaymentList,
    //         DMY2Date(12, 1, 2026),
    //         DMY2Date(10, 1, 2026));

    //     BankInfoVariant := BankAccountInfo;

    //     // Act
    //     EpaymentCodeunit.InsertEpaymentScheduleFromBankInfo(
    //         BankInfoVariant,
    //         RecurringCharges,
    //         AgreementSchedule,
    //         ACHPaymentList);
    // end;


    // COMMON TEST DATA CREATION
    local procedure CreateTestData(
        var BankAccountInfo: Record "Banking Account Info";
        var RecurringCharges: Record "Recurring Charges";
        var AgreementSchedule: Record "Agreement Schedule";
        var ACHPaymentList: Record "ACH Payment List";
        PaymentDate: Date;
        FeeDueDate: Date)
    var
        AgreementId: Guid;
    begin
        AgreementId := CreateGuid();

        // 1. Create Banking Account Info
        BankAccountInfo.Init();
        BankAccountInfo.sr_bankingaccountinfoId := CreateGuid();
        BankAccountInfo.sr_accountname := 'TEST BANK ACCOUNT';
        BankAccountInfo.sr_bankname := 'TEST BANK';
        BankAccountInfo.sr_accounttype :=
            BankAccountInfo.sr_accounttype::Checking;
        BankAccountInfo.sr_authorizedepaymentamount := 100;
        BankAccountInfo.sr_authorizedepaymentfrequency :=
            BankAccountInfo.sr_authorizedepaymentfrequency::Weekly;
        BankAccountInfo.sr_authorizedepaymentstartdate :=
            CreateDateTime(PaymentDate, 0T);
        BankAccountInfo.sr_agreement := AgreementId;

        BankAccountInfo.Insert(false);


        // 2. Create Agreement Schedule
        AgreementSchedule.Init();
        AgreementSchedule.sr_agreementscheduleId := CreateGuid();
        AgreementSchedule.sr_agreementid := AgreementId;
        AgreementSchedule.sr_name := 'TEST AGREEMENT SCHEDULE';
        AgreementSchedule.sr_feeduedate := FeeDueDate;
        AgreementSchedule.sr_weeklylicensefee := 100;
        AgreementSchedule.sr_IsLastRow := true;
        AgreementSchedule."No. of Weeks" := 4;

        AgreementSchedule.Insert(false);


        // 3. Create Recurring Charges
        RecurringCharges.Init();
        RecurringCharges.Frequency :=
            "Recurring Charge Frequency"::Weekly;
        RecurringCharges.Amount := 100;
        RecurringCharges."Start Date" := FeeDueDate;
        RecurringCharges."End Date" := CalcDate('<1M>', FeeDueDate);
        RecurringCharges."Agreement Start Date" := FeeDueDate;
        RecurringCharges."Agreement ID" := AgreementId;
        RecurringCharges."Agreement Schedule ID" :=
            AgreementSchedule.sr_agreementscheduleId;

        RecurringCharges.Insert(false);


        // 4. Create ACH Payment List
        ACHPaymentList.Init();
        ACHPaymentList."ACH Payments ID" := CreateGuid();
        ACHPaymentList."Bank Account Info ID" :=
            BankAccountInfo.sr_bankingaccountinfoId;
        ACHPaymentList."Agreement ID" := AgreementId;
        ACHPaymentList."Authorized E-Payment Amount" := 100;
        ACHPaymentList.sr_authorizedepaymentstartdate :=
            CreateDateTime(PaymentDate, 0T);
        ACHPaymentList."Customer Name" := 'TEST CUSTOMER';
        ACHPaymentList.sr_accountname := 'TEST BANK ACCOUNT';

        ACHPaymentList.Insert(false);
    end;
}
