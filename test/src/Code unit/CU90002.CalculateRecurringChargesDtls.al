codeunit 90002 "Calculate Recurring chrgs"
{
    Subtype = Test;
    // TestPermissions = Disabled;
    // TransactionModel = AutoRollback;

    var
        Assert: Codeunit "Library Assert";
        EpaymentManagement: Codeunit "Epayment Management";

    // Start --> UpdateEpaymentAndRecurringCharge
    // [Test]
    // procedure RC_TestFullWeekSaturday()
    // var
    //     EpaymentManagement: Codeunit "Epayment Management";
    //     BankAccountInfo: Record "Banking Account Info";
    //     RecurringCharges: Record "Recurring Charges";
    //     AgreementSchedule: Record "Agreement Schedule";
    //     ACHPaymentList: Record "ACH Payment List";
    //     EpaymentSchedule: Record "E Payment Schedule";
    //     BankInfoVariant: Variant;
    //     PaymentDate: Date;
    //     FeeDueDate: Date;
    //     ActualCount: Integer;
    // begin
    //     // ARRANGE

    //     PaymentDate := DMY2Date(10, 1, 2027);
    //     FeeDueDate := DMY2Date(9, 1, 2027);

    //     // STEP 1: Create setup before creating test data
    //     CheckSetup();

    //     // STEP 2: Create test data
    //     CreateTestData(
    //         BankAccountInfo,
    //         RecurringCharges,
    //         AgreementSchedule,
    //         ACHPaymentList,
    //         PaymentDate,
    //         FeeDueDate);

    //     // ASSERT 1: Verify Saturday
    //     Assert.AreEqual(
    //         7,
    //         Date2DWY(PaymentDate, 1),
    //         'Payment date should be Sunday.');

    //     // ASSERT 2: Verify Fee Due Date
    //     Assert.AreEqual(
    //         FeeDueDate,
    //         AgreementSchedule.sr_feeduedate,
    //         'Agreement fee due date is incorrect.');

    //     // ASSERT 3: Verify ACH Payment Start Date
    //     Assert.AreEqual(
    //         PaymentDate,
    //         DT2Date(ACHPaymentList.sr_authorizedepaymentstartdate),
    //         'ACH payment start date is incorrect.');

    //     // ACT
    //     BankInfoVariant := BankAccountInfo;

    //     EpaymentManagement.InsertEpaymentScheduleFromBankInfo(
    //         BankInfoVariant,
    //         RecurringCharges,
    //         AgreementSchedule,
    //         ACHPaymentList);

    //     // ASSERT 4: Verify E-Payment Schedule
    //     EpaymentSchedule.Reset();

    //     EpaymentSchedule.SetRange(
    //         "Agreement ID",
    //         ACHPaymentList."Agreement ID");

    //     EpaymentSchedule.SetRange(
    //         "ACH Payment ID",
    //         ACHPaymentList."ACH Payments ID");

    //     EpaymentSchedule.SetRange(
    //         "CRM Renewal",
    //         false);

    //     ActualCount := EpaymentSchedule.Count();

    //     Assert.IsTrue(
    //         ActualCount > 0,
    //         'E-Payment Schedule should be created.');

    //     // ASSERT 5: Verify record exists
    //     Assert.IsTrue(
    //         EpaymentSchedule.FindFirst(),
    //         'E-Payment Schedule record was not found.');

    // end;


    // [Test]
    // procedure Test_CalculateRecurringCharge_MidWeekMonday()
    // var
    //     EpaymentManagement: Codeunit "Epayment Management";
    //     BankAccountInfo: Record "Banking Account Info";
    //     RecurringCharges: Record "Recurring Charges";
    //     AgreementSchedule: Record "Agreement Schedule";
    //     ACHPaymentList: Record "ACH Payment List";
    //     EpaymentSchedule: Record "E Payment Schedule";
    //     BankInfoVariant: Variant;
    //     PaymentDate: Date;
    // begin
    //     // Arrange
    //     PaymentDate := DMY2Date(12, 1, 2026);

    //     CreateTestData(
    //         BankAccountInfo,
    //         RecurringCharges,
    //         AgreementSchedule,
    //         ACHPaymentList,
    //         PaymentDate,
    //         DMY2Date(10, 1, 2026));

    //     // Assert 1: Verify Monday
    //     Assert.AreEqual(
    //         1,
    //         Date2DWY(PaymentDate, 1),
    //         'Payment date must be Monday.');

    //     // Act
    //     BankInfoVariant := BankAccountInfo;

    //     EpaymentManagement.InsertEpaymentScheduleFromBankInfo(
    //         BankInfoVariant,
    //         RecurringCharges,
    //         AgreementSchedule,
    //         ACHPaymentList);

    //     // Assert 2: Verify schedule creation
    //     EpaymentSchedule.Reset();

    //     EpaymentSchedule.SetRange(
    //         "Agreement ID",
    //         ACHPaymentList."Agreement ID");

    //     EpaymentSchedule.SetRange(
    //         "ACH Payment ID",
    //         ACHPaymentList."ACH Payments ID");

    //     EpaymentSchedule.SetRange("CRM Renewal", false);

    //     Assert.IsTrue(
    //         EpaymentSchedule.Count() > 0,
    //         'Mid-week Monday E-payment schedule should be created.');

    //     // Assert 3: Verify record exists
    //     Assert.IsTrue(
    //         EpaymentSchedule.FindFirst(),
    //         'Mid-week E-payment schedule record was not found.');
    // end;


    // [Test]
    // procedure Test_CalculateRecurringCharge_AbatementFee()
    // var
    //     EpaymentManagement: Codeunit "Epayment Management";
    //     BankAccountInfo: Record "Banking Account Info";
    //     RecurringCharges: Record "Recurring Charges";
    //     AgreementSchedule: Record "Agreement Schedule";
    //     ACHPaymentList: Record "ACH Payment List";
    //     EpaymentSchedule: Record "E Payment Schedule";
    //     BankInfoVariant: Variant;
    //     PaymentDate: Date;
    // begin
    //     // ARRANGE
    //     PaymentDate := DMY2Date(10, 1, 2026);

    //     CreateTestData(
    //         BankAccountInfo,
    //         RecurringCharges,
    //         AgreementSchedule,
    //         ACHPaymentList,
    //         PaymentDate,
    //         DMY2Date(5, 1, 2026));

    //     // Configure Abatement Fee Scenario
    //     // Removed incorrect AgreementSchedule.Get().

    //     AgreementSchedule.new_abatementfee := 100;
    //     AgreementSchedule."Discount End Date" := DMY2Date(8, 1, 2026);
    //     AgreementSchedule."Current Agrement Start Date" := DMY2Date(10, 1, 2026);

    //     AgreementSchedule.Modify(true);

    //     // ASSERT 1: Verify Abatement Fee
    //     Assert.IsTrue(
    //         AgreementSchedule.new_abatementfee <> 0,
    //         'Abatement fee should not be zero.');

    //     // ASSERT 2: Verify Discount End Date
    //     Assert.AreEqual(
    //         DMY2Date(8, 1, 2026),
    //         AgreementSchedule."Discount End Date",
    //         'Discount End Date is incorrect.');

    //     // ASSERT 3: Verify Agreement Start Date
    //     Assert.AreEqual(
    //         DMY2Date(10, 1, 2026),
    //         AgreementSchedule."Current Agrement Start Date",
    //         'Agreement Start Date is incorrect.');

    //     // ACT
    //     BankInfoVariant := BankAccountInfo;

    //     EpaymentManagement.InsertEpaymentScheduleFromBankInfo(
    //         BankInfoVariant,
    //         RecurringCharges,
    //         AgreementSchedule,
    //         ACHPaymentList);

    //     // ASSERT 4: Verify E-Payment Schedule
    //     EpaymentSchedule.Reset();

    //     EpaymentSchedule.SetRange(
    //         "Agreement ID",
    //         ACHPaymentList."Agreement ID");

    //     EpaymentSchedule.SetRange(
    //         "ACH Payment ID",
    //         ACHPaymentList."ACH Payments ID");

    //     EpaymentSchedule.SetRange(
    //         "CRM Renewal",
    //         false);

    //     Assert.IsTrue(
    //         EpaymentSchedule.Count() > 0,
    //         'Abatement fee E-payment schedule should be created.');

    //     // ASSERT 5: Verify Schedule Record
    //     Assert.IsTrue(
    //         EpaymentSchedule.FindFirst(),
    //         'Abatement fee schedule record was not found.');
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
    //     OldEntryNo: Integer;
    // begin
    //     // ARRANGE

    //     // 1. Create setup BEFORE inserting test records
    //     CheckSetup1();

    //     // 2. Generate test GUIDs
    //     AgreementID := CreateGuid();
    //     LicenseID := CreateGuid();
    //     OldACHID := CreateGuid();
    //     NewACHID := CreateGuid();

    //     // 3. Create existing E-Payment Schedule
    //     EPaymentSchedule.Init();
    //     EPaymentSchedule."Agreement ID" := AgreementID;
    //     EPaymentSchedule."License ID" := LicenseID;
    //     EPaymentSchedule."Payment For" := 'Weekly';
    //     EPaymentSchedule."ACH Payment ID" := OldACHID;
    //     EPaymentSchedule."Start Date" := Today;
    //     EPaymentSchedule."End Date" := 0D;
    //     EPaymentSchedule.Inactive := false;
    //     EPaymentSchedule.Insert(false);

    //     OldEntryNo := EPaymentSchedule."Entry No.";

    //     // 4. Create new ACH Payment List
    //     ACHPaymentList.Init();
    //     ACHPaymentList."ACH Payments ID" := NewACHID;
    //     ACHPaymentList."Agreement ID" := AgreementID;
    //     ACHPaymentList."License ID" := LicenseID;
    //     ACHPaymentList."Payment For" := 'Weekly';
    //     ACHPaymentList."Current Agreement Start Date" := Today + 10;

    //     ExpectedEndDate :=
    //         ACHPaymentList."Current Agreement Start Date" - 2;

    //     // Insert(true) executes OnInsert and related subscribers
    //     ACHPaymentList.Insert(true);

    //     // ASSERT 1: Verify setup exists
    //     Assert.IsTrue(
    //         SalonSetupExists(),
    //         'Salon Republic Setup should exist.');

    //     // ASSERT 2: Verify existing schedule exists
    //     EPaymentSchedule.Reset();

    //     Assert.IsTrue(
    //         EPaymentSchedule.Get(OldEntryNo),
    //         'Existing E-Payment Schedule should exist.');

    //     // ASSERT 3: Verify schedule becomes inactive
    //     Assert.IsTrue(
    //         EPaymentSchedule.Inactive,
    //         'Existing E-Payment Schedule should become inactive.');

    //     // ASSERT 4: Verify End Date
    //     Assert.AreEqual(
    //         ExpectedEndDate,
    //         EPaymentSchedule."End Date",
    //         'End Date should be updated to the cutoff date.');

    //     // ASSERT 5: Verify old ACH Payment ID
    //     Assert.AreEqual(
    //         OldACHID,
    //         EPaymentSchedule."ACH Payment ID",
    //         'Existing schedule should retain its original ACH Payment ID.');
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
        CheckSetup();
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

    local procedure CheckSetup()
    var
        SalonRepublicSetup: Record "Salon Republic Setup";
    begin
        // Check whether setup already exists
        if not SalonRepublicSetup.Get() then begin

            // Initialize setup
            SalonRepublicSetup.Init();

            // Set mandatory Convenience Fee
            SalonRepublicSetup.Validate("Convenience Fee", 1.00);

            // Insert setup
            SalonRepublicSetup.Insert(true);

        end else begin

            // Ensure Convenience Fee is available
            if SalonRepublicSetup."Convenience Fee" = 0 then begin
                SalonRepublicSetup.Validate("Convenience Fee", 1.00);
                SalonRepublicSetup.Modify(true);
            end;

        end;

        SalonRepublicSetup.TestField("Convenience Fee");
    end;


    local procedure CheckSetup1()
    var
        SalonRepublicSetup: Record "Salon Republic Setup";
    begin
        // Check whether setup exists
        if not SalonRepublicSetup.Get() then begin
            SalonRepublicSetup.Init();

            // Initialize the singleton primary key
            SalonRepublicSetup."Primary Key" := '';

            // Set mandatory convenience fee
            SalonRepublicSetup.Validate("Convenience Fee", 1.00);

            // Insert without running additional triggers
            SalonRepublicSetup.Insert(false);
        end else begin
            // Ensure convenience fee is populated
            if SalonRepublicSetup."Convenience Fee" = 0 then begin
                SalonRepublicSetup.Validate("Convenience Fee", 1.00);
                SalonRepublicSetup.Modify(false);
            end;
        end;

        // Final validation
        SalonRepublicSetup.Get();
        SalonRepublicSetup.TestField("Convenience Fee");
    end;

    local procedure SalonSetupExists(): Boolean
    var
        SalonRepublicSetup: Record "Salon Republic Setup";
    begin
        exit(SalonRepublicSetup.Get());
    end;

}