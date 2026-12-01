
codeunit 90001 "Epayment Schedule Tests"
{
    Subtype = Test;
    // TestPermissions = Disabled;
    // TransactionModel = AutoRollback;

    var
        Assert: Codeunit "Library Assert";

    // TEST CASE 1: Full Week - Saturday
    // This test case verifies that when the payment date falls on a Saturday, the ACH payment schedule is generated correctly.
    // [Test]
    // procedure TestFullWeekSaturday()
    // var
    //     EpaymentCodeunit: Codeunit "Epayment Management";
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
    //     PaymentDate := DMY2Date(10, 1, 2026);
    //     FeeDueDate := DMY2Date(5, 1, 2026);

    //     // Step 1: Create Salon Republic Setup
    //     CheckSetup();

    //     // Step 2: Create test records
    //     CreateTestData(
    //         BankAccountInfo,
    //         RecurringCharges,
    //         AgreementSchedule,
    //         ACHPaymentList,
    //         PaymentDate,
    //         FeeDueDate);

    //     // ASSERT 1: Verify Saturday
    //     Assert.AreEqual(
    //         6,
    //         Date2DWY(PaymentDate, 1),
    //         'Payment date should be Saturday.');

    //     // ASSERT 2: Verify Fee Due Date
    //     Assert.AreEqual(
    //         FeeDueDate,
    //         AgreementSchedule.sr_feeduedate,
    //         'Agreement fee due date is incorrect.');

    //     // ASSERT 3: Verify ACH Start Date
    //     Assert.AreEqual(
    //         PaymentDate,
    //         DT2Date(ACHPaymentList.sr_authorizedepaymentstartdate),
    //         'ACH payment start date is incorrect.');

    //     // ACT
    //     BankInfoVariant := BankAccountInfo;

    //     EpaymentCodeunit.InsertEpaymentScheduleFromBankInfo(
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
    //         'E-Payment Schedule should be created for Saturday payment.');

    //     // ASSERT 5: Verify record exists
    //     Assert.IsTrue(
    //         EpaymentSchedule.FindFirst(),
    //         'E-Payment Schedule record was not found.');
    // end;

    // [Test]
    // procedure TestFullWeekMonday()
    // var
    //     EpaymentCodeunit: Codeunit "Epayment Management";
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
    //     PaymentDate := DMY2Date(11, 1, 2027);
    //     FeeDueDate := DMY2Date(9, 1, 2027);

    //     CheckSetup();

    //     CreateTestData(
    //         BankAccountInfo,
    //         RecurringCharges,
    //         AgreementSchedule,
    //         ACHPaymentList,
    //         PaymentDate,
    //         FeeDueDate);

    //     // ASSERT 1: Verify Monday
    //     Assert.AreEqual(
    //         1,
    //         Date2DWY(PaymentDate, 1),
    //         'Payment date should be Monday.');

    //     // ASSERT 2: Verify Fee Due Date
    //     Assert.AreEqual(
    //         FeeDueDate,
    //         AgreementSchedule.sr_feeduedate,
    //         'Agreement fee due date is incorrect.');

    //     // ASSERT 3: Verify ACH Start Date
    //     Assert.AreEqual(
    //         PaymentDate,
    //         DT2Date(ACHPaymentList.sr_authorizedepaymentstartdate),
    //         'ACH payment start date is incorrect.');

    //     // ACT
    //     BankInfoVariant := BankAccountInfo;

    //     EpaymentCodeunit.InsertEpaymentScheduleFromBankInfo(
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

    //     EpaymentSchedule.SetRange("CRM Renewal", false);

    //     ActualCount := EpaymentSchedule.Count();

    //     Assert.IsTrue(
    //         ActualCount > 0,
    //         'E-Payment Schedule should be created for Monday payment.');

    //     Assert.IsTrue(
    //         EpaymentSchedule.FindFirst(),
    //         'E-Payment Schedule record was not found.');
    // end;


    // TEST CASE 3: Staggered End Date - Wednesday
    // This test case verifies that when the payment date falls on a Wednesday, the ACH payment schedule is generated correctly.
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


    // // VALIDATE SETUP
    // // local procedure CheckSetup()
    // // var
    // //     SalonRepublicSetup: Record "Salon Republic Setup";
    // // begin
    // //     Assert.IsTrue(
    // //         SalonRepublicSetup.Get(),
    // //         'Salon Republic Setup record is missing.');

    // //     Assert.IsTrue(
    // //         SalonRepublicSetup."Convenience Fee" <> 0,
    // //         'Convenience Fee must be configured.');
    // // end;

    // local procedure CreateTestData(
    // var BankAccountInfo: Record "Banking Account Info";
    // var RecurringCharges: Record "Recurring Charges";
    // var AgreementSchedule: Record "Agreement Schedule";
    // var ACHPaymentList: Record "ACH Payment List";
    // PaymentDate: Date;
    // FeeDueDate: Date)
    // var
    //     AgreementID: Guid;
    //     BankAccountInfoID: Guid;
    //     ACHPaymentID: Guid;
    // begin
    //     // Generate unique IDs
    //     AgreementID := CreateGuid();
    //     BankAccountInfoID := CreateGuid();
    //     ACHPaymentID := CreateGuid();

    //     // --------------------------------
    //     // 1. Create Banking Account Info
    //     // --------------------------------

    //     BankAccountInfo.Init();

    //     BankAccountInfo.sr_bankingaccountinfoId := BankAccountInfoID;

    //     // Add other mandatory fields from Banking Account Info table.

    //     BankAccountInfo.Insert(true);

    //     // --------------------------------
    //     // 2. Create Recurring Charges
    //     // --------------------------------

    //     RecurringCharges.Init();

    //     // Set mandatory Recurring Charges fields here.
    //     // Set its Agreement ID / relationship as required
    //     // by your actual table definition.

    //     RecurringCharges.Insert(true);

    //     // --------------------------------
    //     // 3. Create Agreement Schedule
    //     // --------------------------------

    //     AgreementSchedule.Init();

    //     AgreementSchedule.sr_agreementid := AgreementID;
    //     AgreementSchedule.Sequence := 1;
    //     AgreementSchedule.sr_feeduedate := FeeDueDate;

    //     AgreementSchedule."CRM Renewal" := false;
    //     AgreementSchedule.sr_renewalLADocuSign := false;

    //     // Add other mandatory Agreement Schedule fields.

    //     AgreementSchedule.Insert(true);

    //     // --------------------------------
    //     // 4. Create ACH Payment List
    //     // --------------------------------

    //     ACHPaymentList.Init();

    //     ACHPaymentList."ACH Payments ID" := ACHPaymentID;
    //     ACHPaymentList."Agreement ID" := AgreementID;
    //     ACHPaymentList."Bank Account Info ID" := BankAccountInfoID;

    //     ACHPaymentList.sr_authorizedepaymentstartdate :=
    //         CreateDateTime(PaymentDate, 0T);

    //     ACHPaymentList."Current Agreement End Date" :=
    //         CalcDate('<1Y>', PaymentDate);

    //     // Add other mandatory ACH Payment List fields.

    //     ACHPaymentList.Insert(true);

    //     // --------------------------------
    //     // 5. Retrieve inserted records
    //     // --------------------------------

    //     BankAccountInfo.Get(BankAccountInfoID);

    // end;

    // local procedure CheckSetup()
    // var
    //     SalonRepublicSetup: Record "Salon Republic Setup";
    // begin
    //     // Check whether setup exists
    //     if not SalonRepublicSetup.Get() then begin

    //         // Create setup record
    //         SalonRepublicSetup.Init();

    //         // Set mandatory Convenience Fee
    //         SalonRepublicSetup.Validate("Convenience Fee", 1.00);

    //         // Insert setup record
    //         SalonRepublicSetup.Insert(true);

    //     end else begin

    //         // Update Convenience Fee if it is empty
    //         if SalonRepublicSetup."Convenience Fee" = 0 then begin
    //             SalonRepublicSetup.Validate("Convenience Fee", 1.00);
    //             SalonRepublicSetup.Modify(true);
    //         end;

    //     end;

    //     // Final validation
    //     SalonRepublicSetup.TestField("Convenience Fee");
    // end;
}
