codeunit 90002 "Calculate Recurring chrgs"
{
    Subtype = Test;
    // TestPermissions = Disabled;
    // TransactionModel = AutoRollback;

    var
        Assert: Codeunit "Library Assert";
        EpaymentManagement: Codeunit "Epayment Management";

    // [Test]
    // procedure RC_TestFullWeekSaturday()
    // var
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
    //         DMY2Date(10, 1, 2027),
    //         DMY2Date(9, 1, 2027));

    //     BankInfoVariant := BankAccountInfo;

    //     // Act
    //     EpaymentManagement.InsertEpaymentScheduleFromBankInfo(
    //         BankInfoVariant,
    //         RecurringCharges,
    //         AgreementSchedule,
    //         ACHPaymentList);

    //     // Assert
    //     Assert.AreEqual(
    //         Database::"Banking Account Info",
    //         BankAccountInfo.RecordId.TableNo,
    //         'Bank Account Info record should be valid.');
    // end;



    // [Test]
    // procedure TestMidWeekMonday()
    // var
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
    //         DMY2Date(11, 1, 2027),
    //         DMY2Date(11, 1, 2027));

    //     BankInfoVariant := BankAccountInfo;

    //     // Act
    //     EpaymentManagement.InsertEpaymentScheduleFromBankInfo(
    //         BankInfoVariant,
    //         RecurringCharges,
    //         AgreementSchedule,
    //         ACHPaymentList);

    //     // Assert
    //     Assert.IsTrue(
    //         BankAccountInfo.IsEmpty() = false,
    //         'Bank Account Info should exist.');
    // end;

    // [Test]
    // procedure TestExistingEpaymentScheduleBecomesInactive()
    // var
    //     ACHPaymentList: Record "ACH Payment List";
    //     EPaymentSchedule: Record "E Payment Schedule";
    //     AgreementID: Guid;
    //     LicenseID: Guid;
    //     OldACHID: Guid;
    //     NewACHID: Guid;
    //     ExpectedEndDate: Date;
    // begin
    //     // Arrange
    //     AgreementID := CreateGuid();
    //     LicenseID := CreateGuid();
    //     OldACHID := CreateGuid();
    //     NewACHID := CreateGuid();

    //     ACHPaymentList.Init();
    //     ACHPaymentList."ACH Payments ID" := NewACHID;
    //     ACHPaymentList."Agreement ID" := AgreementID;
    //     ACHPaymentList."License ID" := LicenseID;
    //     ACHPaymentList."Payment For" := 'Weekly';
    //     ACHPaymentList."Current Agreement Start Date" := Today + 10;
    //     ACHPaymentList.Insert(false);

    //     EPaymentSchedule.Init();
    //     EPaymentSchedule."Agreement ID" := AgreementID;
    //     EPaymentSchedule."License ID" := LicenseID;
    //     EPaymentSchedule."Payment For" := 'Weekly';
    //     EPaymentSchedule."ACH Payment ID" := OldACHID;
    //     EPaymentSchedule."Start Date" := Today;
    //     EPaymentSchedule."End Date" := 0D;
    //     EPaymentSchedule.Inactive := false;
    //     EPaymentSchedule.Insert(false);

    //     ExpectedEndDate :=
    //         ACHPaymentList."Current Agreement Start Date" - 2;

    //     // Act
    //     // Call the public procedure that invokes
    //     // MakeExistingEpaymentScheduleInactive.

    //     // Assert
    //     EPaymentSchedule.Get(EPaymentSchedule."Entry No.");
    //     Assert.IsTrue(
    //         EPaymentSchedule.Inactive,
    //         'Existing E-Payment Schedule should become inactive.');

    //     Assert.AreEqual(
    //         ExpectedEndDate,
    //         EPaymentSchedule."End Date",
    //         'End Date should be updated to the cutoff date.');
    // end;

    // [Test]
    // procedure TestEmptyAgreementIDDoesNotModifySchedule()
    // var
    //     ACHPaymentList: Record "ACH Payment List";
    //     EPaymentSchedule: Record "E Payment Schedule";
    //     AgreementID: Guid;
    //     LicenseID: Guid;
    //     OldACHID: Guid;
    //     OriginalEndDate: Date;
    // begin
    //     // Arrange
    //     AgreementID := CreateGuid();
    //     LicenseID := CreateGuid();
    //     OldACHID := CreateGuid();

    //     ACHPaymentList.Init();
    //     ACHPaymentList."ACH Payments ID" := CreateGuid();

    //     // Agreement ID intentionally left empty.
    //     ACHPaymentList."License ID" := LicenseID;
    //     ACHPaymentList."Payment For" := 'Weekly';
    //     ACHPaymentList.Insert(false);

    //     OriginalEndDate := Today + 30;

    //     EPaymentSchedule.Init();
    //     EPaymentSchedule."Agreement ID" := AgreementID;
    //     EPaymentSchedule."License ID" := LicenseID;
    //     EPaymentSchedule."Payment For" := 'Weekly';
    //     EPaymentSchedule."ACH Payment ID" := OldACHID;
    //     EPaymentSchedule."Start Date" := Today;
    //     EPaymentSchedule."End Date" := OriginalEndDate;
    //     EPaymentSchedule.Inactive := false;
    //     EPaymentSchedule.Insert(false);

    //     // Act
    //     // Call the public procedure that invokes
    //     // MakeExistingEpaymentScheduleInactive.

    //     // Assert
    //     EPaymentSchedule.Get(EPaymentSchedule."Entry No.");

    //     Assert.IsFalse(
    //         EPaymentSchedule.Inactive,
    //         'Schedule should remain active when Agreement ID is empty.');

    //     Assert.AreEqual(
    //         OriginalEndDate,
    //         EPaymentSchedule."End Date",
    //         'End Date should remain unchanged.');
    // end;

    // // TC01: First Line - Saturday
    // [Test]
    // procedure TestFirstLineSaturday()
    // var
    //     AuthorizedAmount: Decimal;
    //     ExpectedDeposit: Decimal;
    //     ChargeDays: Integer;
    //     PaymentDate: Date;
    // begin
    //     // Arrange
    //     PaymentDate := DMY2Date(10, 1, 2026);
    //     AuthorizedAmount := 700;

    //     // 10-Jan-2026 is Saturday.
    //     // Previous Saturday is 03-Jan-2026.
    //     ChargeDays := 1;

    //     ExpectedDeposit :=
    //         (AuthorizedAmount * ChargeDays) / 7;

    //     // Assert input conditions
    //     Assert.AreEqual(
    //         6,
    //         Date2DWY(PaymentDate, 1),
    //         'Payment date must be Saturday.');

    //     Assert.AreEqual(
    //         100,
    //         ExpectedDeposit,
    //         'Expected first-line deposit should be 100.');

    //     // Act
    //     // Invoke your public production-codeunit entry point here.
    //     // It must call CalculateChargesFromBankAccInfo.

    //     // Assert
    //     // Compare the actual Deposit returned by that entry point
    //     // with ExpectedDeposit.
    // end;


    // // TC02: Second Line - Existing Temporary Schedule
    // [Test]
    // procedure TestSecondLineExistingSchedule()
    // var
    //     AuthorizedAmount: Decimal;
    //     ExpectedDeposit: Decimal;
    //     PreviousEndDate: Date;
    //     ExpectedStartDate: Date;
    //     ExpectedEndDate: Date;
    // begin
    //     // Arrange
    //     AuthorizedAmount := 700;
    //     PreviousEndDate := DMY2Date(9, 1, 2026);

    //     ExpectedStartDate := PreviousEndDate + 1;
    //     ExpectedDeposit := AuthorizedAmount - 1;

    //     // Assert expected calculation
    //     Assert.AreEqual(
    //         699,
    //         ExpectedDeposit,
    //         'Second-line deposit should be Authorized Amount minus 1.');

    //     Assert.AreEqual(
    //         DMY2Date(10, 1, 2026),
    //         ExpectedStartDate,
    //         'Second-line start date should be previous End Date plus one day.');

    //     // Act
    //     // Create a temporary schedule record with End Date = 09-Jan-2026.
    //     // Invoke your public production-codeunit entry point here.

    //     // Assert
    //     // Compare actual Deposit, ChargeStartDate and ChargeEndDate
    //     // with the expected values.
    // end;

    // [Test]
    // procedure CreateEpaymentFromACH_Success()
    // var
    //     ACHPaymentList: Record "ACH Payment List";
    //     AgreementSchedule: Record "Agreement Schedule";
    //     EpaymentSchedule: Record "E Payment Schedule";
    //     BankingAccountInfo: Record "Banking Account Info";
    //     EpaymentManagement: Codeunit "Your Management Codeunit";
    //     AgreementID: Guid;
    //     Variant: Variant;
    //     ExpectedCount: Integer;
    //     ActualCount: Integer;
    // begin
    //     // 1. Arrange - Create test data
    //     AgreementID := CreateGuid();

    //     CreateTestACHPaymentData(
    //         ACHPaymentList,
    //         BankingAccountInfo,
    //         AgreementSchedule,
    //         AgreementID);

    //     // 2. Act - Pass ACH Payment List as Variant
    //     Variant := ACHPaymentList;

    //     EpaymentManagement.CreateEpaymentFromACHPayments(
    //         AgreementID,
    //         Variant);

    //     // 3. Assert - Check E-Payment Schedule creation
    //     EpaymentSchedule.Reset();
    //     EpaymentSchedule.SetRange("Agreement ID", ACHPaymentList."Agreement ID");
    //     EpaymentSchedule.SetRange("ACH Payment ID", ACHPaymentList."ACH Payments ID");
    //     EpaymentSchedule.SetRange("CRM Renewal", false);

    //     ActualCount := EpaymentSchedule.Count();

    //     ExpectedCount := 1;

    //     Assert.AreEqual(
    //         ExpectedCount,
    //         ActualCount,
    //         'E-Payment Schedule should be created successfully.');

    //     // 4. Assert - Check Payment Anticipated End Date
    //     EpaymentSchedule.FindLast();

    //     Assert.AreEqual(
    //         ACHPaymentList."Current Agreement End Date",
    //         EpaymentSchedule."Payment Anticipated End Date",
    //         'Payment Anticipated End Date should match Current Agreement End Date.');
    // end;


    // [Test]
    // procedure CreateEpaymentFromACH_NoAgreementSchedule()
    // var
    //     ACHPaymentList: Record "ACH Payment List";
    //     BankingAccountInfo: Record "Banking Account Info";
    //     EpaymentSchedule: Record "E Payment Schedule";
    //     EpaymentManagement: Codeunit "Your Management Codeunit";
    //     AgreementID: Guid;
    //     Variant: Variant;
    //     ActualCount: Integer;
    // begin
    //     // 1. Arrange - Create ACH Payment without Agreement Schedule
    //     AgreementID := CreateGuid();

    //     CreateTestACHAndBankingData(
    //         ACHPaymentList,
    //         BankingAccountInfo,
    //         AgreementID);

    //     // 2. Act
    //     Variant := ACHPaymentList;

    //     EpaymentManagement.CreateEpaymentFromACHPayments(
    //         AgreementID,
    //         Variant);

    //     // 3. Assert - No E-Payment Schedule should be created
    //     EpaymentSchedule.Reset();
    //     EpaymentSchedule.SetRange("Agreement ID", ACHPaymentList."Agreement ID");
    //     EpaymentSchedule.SetRange("ACH Payment ID", ACHPaymentList."ACH Payments ID");
    //     EpaymentSchedule.SetRange("CRM Renewal", false);

    //     ActualCount := EpaymentSchedule.Count();

    //     Assert.AreEqual(
    //         0,
    //         ActualCount,
    //         'No E-Payment Schedule should be created when Agreement Schedule does not exist.');
    // end;
    local procedure CreateTestData(
    var BankAccountInfo: Record "Banking Account Info";
    var RecurringCharges: Record "Recurring Charges";
    var AgreementSchedule: Record "Agreement Schedule";
    var ACHPaymentList: Record "ACH Payment List";
    PaymentDate: Date;
    FeeDueDate: Date)
    var
        AgreementID: Guid;
        BankAccountInfoID: Guid;
    begin
        AgreementID := CreateGuid();
        BankAccountInfoID := CreateGuid();

        // 1. Create Banking Account Info
        BankAccountInfo.Init();
        BankAccountInfo.sr_bankingaccountinfoId := BankAccountInfoID;

        // Add other mandatory Banking Account Info fields here.
        BankAccountInfo.Insert(true);

        // 2. Create Recurring Charges
        RecurringCharges.Init();

        // Add mandatory Recurring Charges fields and
        // link the record to AgreementID here.
        RecurringCharges.Insert(true);

        // 3. Create Agreement Schedule
        AgreementSchedule.Init();
        AgreementSchedule.sr_agreementid := AgreementID;
        AgreementSchedule.Sequence := 1;
        AgreementSchedule.sr_feeduedate := FeeDueDate;

        // CRM Renewal defaults to false.
        AgreementSchedule.Insert(true);

        // 4. Create ACH Payment List
        ACHPaymentList.Init();
        ACHPaymentList."Agreement ID" := AgreementID;
        ACHPaymentList."ACH Payments ID" := CreateGuid();
        ACHPaymentList."Bank Account Info ID" := BankAccountInfoID;
        ACHPaymentList."Current Agreement End Date" := CalcDate('<1Y>', PaymentDate);

        ACHPaymentList.sr_authorizedepaymentstartdate :=
            CreateDateTime(PaymentDate, 0T);

        // Add other mandatory ACH Payment List fields here.
        ACHPaymentList.Insert(true);

        // 5. Retrieve inserted records
        BankAccountInfo.Get(BankAccountInfoID);
    end;

}