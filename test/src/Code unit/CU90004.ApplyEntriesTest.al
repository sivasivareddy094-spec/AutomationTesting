
codeunit 90004 "Apply Payment Entry Tests"
{
    Subtype = Test;
    TestPermissions = Disabled;

    var
        Assert: Codeunit "Library Assert";
        PaymentManagement: Codeunit "Auto Apply Entries";
        CapturedAppliedAmount: Decimal;
        CapturedPmtDiscAmount: Decimal;
        CapturedDifferentCurrencies: Boolean;


    // Start --> No open Customer Ledger Entry exists: the procedure should clear the journal line's Applies-to ID.
    // [Test]
    // procedure TC01_NoOpenCustomerLedgerEntry_ClearsAppliesToID()
    // var
    //     GenJnlLine: Record "Gen. Journal Line";
    //     Customer: Record Customer;
    //     AppliesToID: Code[50];
    // begin
    //     // Arrange
    //     CreateTestCustomer(Customer);

    //     AppliesToID := 'TEST-APPLY-001';

    //     CreateTestJournalLine(
    //         GenJnlLine,
    //         Customer."No.",
    //         AppliesToID,
    //         0);

    //     // Act
    //     PaymentManagement.ApplyEntryForNewPaymentTEST(GenJnlLine);

    //     // Assert
    //     GenJnlLine.Get(
    //         GenJnlLine."Journal Template Name",
    //         GenJnlLine."Journal Batch Name",
    //         GenJnlLine."Line No.");

    //     Assert.AreEqual(
    //         '',
    //         GenJnlLine."Applies-to ID",
    //         'Applies-to ID should be cleared when no open customer ledger entry exists.');
    // end;
    // <-- End


    //Start --> An open Customer Ledger Entry exists: the procedure should process the application and clear the Applies-to Doc. Type and Applies-to Doc. No. fields.
    // [Test]
    // procedure TC02_OpenCustomerLedgerEntry_ClearsAppliesToDocumentFields()
    // var
    //     GenJnlLine: Record "Gen. Journal Line";
    //     Customer: Record Customer;
    //     CustLedgEntry: Record "Cust. Ledger Entry";
    //     AppliesToID: Code[50];
    // begin
    //     // Arrange
    //     CreateSalonRepublicSetup();
    //     CreateTestCustomer(Customer);

    //     AppliesToID := 'TEST-APPLY-002';

    //     CreateTestJournalLine(
    //         GenJnlLine,
    //         Customer."No.",
    //         AppliesToID,
    //         100);

    //     CreateTestCustomerLedgerEntry(
    //         CustLedgEntry,
    //         Customer."No.",
    //         AppliesToID);

    //     // Act
    //     PaymentManagement.ApplyEntryForNewPaymentTEST(GenJnlLine);

    //     // Assert
    //     GenJnlLine.Get(
    //         GenJnlLine."Journal Template Name",
    //         GenJnlLine."Journal Batch Name",
    //         GenJnlLine."Line No.");

    //     Assert.AreEqual(
    //         '',
    //         GenJnlLine."Applies-to Doc. No.",
    //         'Applies-to Document No. should be cleared after processing the application.');

    //     Assert.AreEqual(
    //         GenJnlLine."Applies-to Doc. Type"::" ",
    //         GenJnlLine."Applies-to Doc. Type",
    //         'Applies-to Document Type should be blank after processing the application.');
    // end;
    // <-- End.

    // TC01: Same currency should return TRUE.
    // [Test]
    // procedure TC01_SameCurrency_ReturnsTrue()
    // var
    //     Result: Boolean;
    //     ApplnCurrencyCode: Code[10];
    //     CompareCurrencyCode: Code[10];
    // begin
    //     // Arrange
    //     ApplnCurrencyCode := 'USD';
    //     CompareCurrencyCode := 'USD';

    //     // Act
    //     Result := PaymentManagement.CheckAgainstApplnCurrency(
    //         ApplnCurrencyCode,
    //         CompareCurrencyCode,
    //         Enum::"Gen. Journal Account Type"::Customer,
    //         false);

    //     // Assert
    //     Assert.IsTrue(
    //         Result,
    //         'Same currency codes should return TRUE.');
    // end;

    // TC02: Different currencies with application setting No should return FALSE.
    // [Test]
    // procedure TC02_DifferentCurrency_ApplicationNotAllowed_ReturnsFalse()
    // var
    //     Result: Boolean;
    //     SalesSetup: Record "Sales & Receivables Setup";
    //     ApplnCurrencyCode: Code[10];
    //     CompareCurrencyCode: Code[10];
    // begin
    //     // Arrange
    //     CreateSalonRepublicSetup();

    //     SalesSetup.Get();
    //     SalesSetup.Validate(
    //         "Appln. between Currencies",
    //         SalesSetup."Appln. between Currencies"::No);
    //     SalesSetup.Modify(true);

    //     ApplnCurrencyCode := 'USD';
    //     CompareCurrencyCode := 'INR';

    //     // Act
    //     Result := PaymentManagement.CheckAgainstApplnCurrency(
    //         ApplnCurrencyCode,
    //         CompareCurrencyCode,
    //         Enum::"Gen. Journal Account Type"::Customer,
    //         false);

    //     // Assert
    //     Assert.IsFalse(
    //         Result,
    //         'Different currencies should return FALSE when application between currencies is set to No.');
    // end;


    // [Test]
    // procedure TC01_CalcApplnAmount_WithMatchingAppliesToID1()
    // var
    //     ApplyCustomerEntries: Page "Apply Customer Entries";
    //     GenJnlLine: Record "Gen. Journal Line";
    //     Customer: Record Customer;
    //     AppliesToID: Code[50];
    // begin
    //     BindSubscription(TestSubscriber);
    //     // Arrange
    //     CreateTestCustomer(Customer);
    //     AppliesToID := 'TEST-APPLY-001';

    //     // Create a posted invoice using your standard
    //     // sales posting test helper.
    //     CreatePostedCustomerInvoice(Customer."No.", 100);

    //     // Create the journal line using your test helper.
    //     CreateTestJournalLine(
    //         GenJnlLine,
    //         Customer."No.",
    //         AppliesToID,
    //         100);

    //     // Act
    //     ApplyCustomerEntries.SetGenJnlLine(
    //         GenJnlLine,
    //         GenJnlLine.FieldNo("Applies-to ID"));

    //     ApplyCustomerEntries.CalcApplnAmount();

    //     // Assert
    //     // Capture AppliedAmount through the page's
    //     // OnAfterCalcApplnAmount event subscriber.
    //     Assert.AreEqual(
    //         100,
    //         CapturedAppliedAmount,
    //         'Applied amount should be 100 when a matching entry exists.');
    //     UnbindSubscription(TestSubscriber);
    // end;


    // [Test]
    // procedure TC02_CalcApplnAmount_NoMatchingAppliesToID()
    // var
    //     ApplyCustomerEntries: Page "Apply Customer Entries";
    //     GenJnlLine: Record "Gen. Journal Line";
    //     Customer: Record Customer;
    // begin
    //     // Arrange
    //     CreateTestCustomer(Customer);

    //     CreateTestJournalLine(
    //         GenJnlLine,
    //         Customer."No.",
    //         'NO-MATCH-001',
    //         100);

    //     // Act
    //     ApplyCustomerEntries.SetGenJnlLine(
    //         GenJnlLine,
    //         GenJnlLine.FieldNo("Applies-to ID"));

    //     ApplyCustomerEntries.CalcApplnAmount();

    //     // Assert
    //     Assert.AreEqual(
    //         0,
    //         CapturedAppliedAmount,
    //         'Applied amount should remain zero when no matching entries exist.');
    // end;


    // [Test]
    // procedure Test_ExchangeLedgerEntryAmounts_SameCurrencyy()
    // var
    //     CalcCustLedgEntry: Record "Cust. Ledger Entry";
    //     CurrencyCode: Code[10];
    //     PostingDate: Date;
    //     ExpectedRemainingAmount: Decimal;
    //     ExpectedAmountToApply: Decimal;
    //     ExpectedPmtDiscPossible: Decimal;
    // begin
    //     // Arrange
    //     // Use a valid, persisted Customer Ledger Entry from your test fixture.
    //     CreateTestCustomerLedgerEntry(CalcCustLedgEntry);

    //     CalcCustLedgEntry.CalcFields("Remaining Amount");

    //     CurrencyCode := CalcCustLedgEntry."Currency Code";
    //     PostingDate := Today;

    //     ExpectedRemainingAmount := CalcCustLedgEntry."Remaining Amount";
    //     ExpectedAmountToApply := CalcCustLedgEntry."Amount to Apply";
    //     ExpectedPmtDiscPossible := CalcCustLedgEntry."Remaining Pmt. Disc. Possible";

    //     // Act
    //     ExchangeLedgerEntryAmounts(
    //         "Customer Apply Calculation Type"::Direct,
    //         CurrencyCode,
    //         CalcCustLedgEntry,
    //         PostingDate);

    //     // Assert
    //     CalcCustLedgEntry.CalcFields("Remaining Amount");

    //     Assert.AreEqual(
    //         ExpectedRemainingAmount,
    //         CalcCustLedgEntry."Remaining Amount",
    //         'Remaining Amount should not change when currencies are the same.');

    //     Assert.AreEqual(
    //         ExpectedAmountToApply,
    //         CalcCustLedgEntry."Amount to Apply",
    //         'Amount to Apply should not change when currencies are the same.');

    //     Assert.AreEqual(
    //         ExpectedPmtDiscPossible,
    //         CalcCustLedgEntry."Remaining Pmt. Disc. Possible",
    //         'Remaining Payment Discount Possible should not change.');
    // end;



    // [EventSubscriber(
    //     ObjectType::Page,
    //     Page::"Apply Customer Entries",
    //     'OnAfterCalcApplnAmount',
    //     '',
    //     false,
    //     false)]
    // local procedure CaptureAppliedAmount(
    //     CustLedgerEntry: Record "Cust. Ledger Entry";
    //     var AppliedAmount: Decimal;
    //     var ApplyingAmount: Decimal;
    //     var CalcType: Enum "Customer Apply Calculation Type";
    //     var AppliedCustLedgEntry: Record "Cust. Ledger Entry";
    //     var GenJournalLine: Record "Gen. Journal Line")
    // begin
    //     CapturedAppliedAmount := AppliedAmount;
    // end;


    // local procedure CreateTestCustomer(var Customer: Record Customer)
    // begin
    //     Customer.Init();
    //     Customer."No." := 'TEST-CUST-001';
    //     Customer.Name := 'Test Customer';
    //     Customer.Insert(true);
    // end;

    // local procedure CreateTestJournalLine(
    //     var GenJnlLine: Record "Gen. Journal Line";
    //     CustomerNo: Code[20];
    //     AppliesToID: Code[50];
    //     Amount: Decimal)
    // var
    //     GenJnlTemplate: Record "Gen. Journal Template";
    //     GenJnlBatch: Record "Gen. Journal Batch";
    // begin
    //     // Use an existing journal template and batch in your test environment,
    //     // or create them with your standard test-library helpers.

    //     GenJnlTemplate.Get('GENERAL');
    //     GenJnlBatch.Get('GENERAL', 'DEFAULT');

    //     GenJnlLine.Init();
    //     GenJnlLine."Journal Template Name" := GenJnlTemplate.Name;
    //     GenJnlLine."Journal Batch Name" := GenJnlBatch.Name;
    //     GenJnlLine."Line No." := 10000;

    //     GenJnlLine.Validate("Posting Date", WorkDate());
    //     GenJnlLine.Validate("Document No.", 'TEST-PAYMENT-001');
    //     GenJnlLine.Validate("Account Type", GenJnlLine."Account Type"::Customer);
    //     GenJnlLine.Validate("Account No.", CustomerNo);
    //     GenJnlLine.Validate(Amount, Amount);

    //     GenJnlLine."Applies-to ID" := AppliesToID;

    //     GenJnlLine.Insert(true);
    // end;

    // local procedure CreateTestCustomerLedgerEntry(
    //     var CustLedgEntry: Record "Cust. Ledger Entry";
    //     CustomerNo: Code[20];
    //     AppliesToID: Code[50])
    // begin
    //     // Illustrative test fixture: normally create a posted invoice
    //     // using the standard Sales test library instead of inserting
    //     // a Customer Ledger Entry directly.

    //     CustLedgEntry.Init();
    //     CustLedgEntry."Entry No." := 999999;
    //     CustLedgEntry."Customer No." := CustomerNo;
    //     CustLedgEntry."Posting Date" := WorkDate();
    //     CustLedgEntry."Document Type" := CustLedgEntry."Document Type"::Invoice;
    //     CustLedgEntry."Document No." := 'TEST-INV-001';
    //     CustLedgEntry.Open := true;
    //     CustLedgEntry."Remaining Amount" := 100;
    //     CustLedgEntry."Amount to Apply" := 100;
    //     CustLedgEntry."Applies-to ID" := AppliesToID;

    //     CustLedgEntry.Insert(true);
    // end;

    // local procedure CreateSalonRepublicSetup()
    // var
    //     SalonRepublicSetup: Record "Salon Republic Setup";
    // begin
    //     if not SalonRepublicSetup.Get() then begin
    //         SalonRepublicSetup.Init();

    //         // Set the primary key and any mandatory fields
    //         // required by your Salon Republic Setup table.

    //         SalonRepublicSetup.Insert(true);
    //     end;
    // end;


}

