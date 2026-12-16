
codeunit 90005 "New Payment Posting Tests"
{
    Subtype = Test;

    var
        Assert: Codeunit "Library Assert";
        CustomerLedgerEntry: Record "Cust. Ledger Entry";
        GenJournalLine: Record "Gen. Journal Line";

    // TC01: Convenience Fee = 0 and Payment posting succeeds
    [Test]
    procedure PaymentPostedWhenConvenienceFeeIsZero()
    var
        PaymentGUID: Guid;
        ConvFeeGUID: Guid;
        CustomerNo: Code[20];
    begin
        // Arrange
        CreateTestPaymentData(0, PaymentGUID, ConvFeeGUID, CustomerNo);
        Message(
    'Payment GUID: %1\Convenience Fee GUID: %2',
    PaymentGUID,
    ConvFeeGUID);

        // Act
        ExecutePaymentScenario();

        // Assert 1: Payment ledger must exist
        Assert.IsTrue(
            FindCustomerLedgerEntry(PaymentGUID),
            'Payment should be posted when Convenience Fee is zero.');

        // Assert 2: Conv Fee GUID must not be the same as Payment GUID
        if not IsEmptyGuid(ConvFeeGUID) then begin
            Assert.IsFalse(
                PaymentGUID = ConvFeeGUID,
                'Payment GUID and Convenience Fee GUID should be different.');

            // Assert 3: Convenience Fee ledger must not exist
            Assert.IsFalse(
                FindCustomerLedgerEntry(ConvFeeGUID),
                'Convenience Fee ledger should not exist when fee is zero.');
        end;
    end;

    // TC02: Convenience Fee = 0 and Payment posting fails
    // [Test]
    // procedure PaymentNotPostedWhenZeroFeePaymentFails()
    // var
    //     PaymentGUID: Guid;
    //     ConvFeeGUID: Guid;
    //     CustomerNo: Code[20];
    // begin
    //     // Arrange
    //     CreateFailingPaymentData(0, PaymentGUID, ConvFeeGUID, CustomerNo);

    //     // Act
    //     ExecutePaymentScenario();

    //     // Assert
    //     Assert.IsFalse(
    //         FindCustomerLedgerEntry(PaymentGUID),
    //         'Payment ledger must not exist when payment posting fails.');

    //     Assert.IsFalse(
    //         FindPaymentJournal(PaymentGUID),
    //         'Failed payment journal should be deleted.');
    // end;

    // // TC03: Both Convenience Fee and Payment posting succeed
    // [Test]
    // procedure BothConvenienceFeeAndPaymentPostedSuccessfully()
    // var
    //     PaymentGUID: Guid;
    //     ConvFeeGUID: Guid;
    //     CustomerNo: Code[20];
    // begin
    //     // Arrange
    //     CreateTestPaymentData(50, PaymentGUID, ConvFeeGUID, CustomerNo);

    //     // Act
    //     ExecutePaymentScenario();

    //     // Assert
    //     Assert.IsTrue(
    //         FindCustomerLedgerEntry(PaymentGUID),
    //         'Payment ledger entry should exist.');

    //     Assert.IsTrue(
    //         FindCustomerLedgerEntry(ConvFeeGUID),
    //         'Convenience Fee ledger entry should exist.');
    // end;

    // // TC04: Convenience Fee posting fails
    // [Test]
    // procedure BothJournalsDeletedWhenConvenienceFeePostingFails()
    // var
    //     PaymentGUID: Guid;
    //     ConvFeeGUID: Guid;
    //     CustomerNo: Code[20];
    // begin
    //     // Arrange
    //     CreateFailingConvenienceFeeData(50, PaymentGUID, ConvFeeGUID, CustomerNo);

    //     // Act
    //     ExecutePaymentScenario();

    //     // Assert: Both ledgers must be absent
    //     Assert.IsFalse(
    //         FindCustomerLedgerEntry(PaymentGUID),
    //         'Payment must not be posted when Convenience Fee posting fails.');

    //     Assert.IsFalse(
    //         FindCustomerLedgerEntry(ConvFeeGUID),
    //         'Convenience Fee ledger must not exist when posting fails.');

    //     // Assert: Both journals must be deleted
    //     Assert.IsFalse(
    //         FindPaymentJournal(PaymentGUID),
    //         'Payment journal should be deleted.');

    //     Assert.IsFalse(
    //         FindConvenienceFeeJournal(ConvFeeGUID),
    //         'Convenience Fee journal should be deleted.');
    // end;

    // // TC05: Convenience Fee posted but Payment posting fails
    // [Test]
    // procedure ReverseConvenienceFeeWhenPaymentPostingFails()
    // var
    //     PaymentGUID: Guid;
    //     ConvFeeGUID: Guid;
    //     CustomerNo: Code[20];
    // begin
    //     // Arrange
    //     CreateFailingPaymentAfterConvFeeData(
    //         50, PaymentGUID, ConvFeeGUID, CustomerNo);

    //     // Act
    //     ExecutePaymentScenario();

    //     // Assert: Payment must not exist
    //     Assert.IsFalse(
    //         FindCustomerLedgerEntry(PaymentGUID),
    //         'Payment should not be posted.');

    //     // Assert: Convenience Fee original ledger must be fully reversed
    //     Assert.IsTrue(
    //         FindCustomerLedgerEntry(ConvFeeGUID),
    //         'Original Convenience Fee ledger entry should be traceable.');

    //     Assert.IsTrue(
    //         IsConvenienceFeeReversed(ConvFeeGUID),
    //         'Convenience Fee must be reversed when payment posting fails.');
    // end;

    // // TC06: Payment must not post if Convenience Fee posting fails
    // [Test]
    // procedure PaymentShouldNotPostWhenConvenienceFeeFails()
    // var
    //     PaymentGUID: Guid;
    //     ConvFeeGUID: Guid;
    //     CustomerNo: Code[20];
    // begin
    //     // Arrange
    //     CreateFailingConvenienceFeeData(50, PaymentGUID, ConvFeeGUID, CustomerNo);

    //     // Act
    //     ExecutePaymentScenario();

    //     // Assert
    //     Assert.IsFalse(
    //         FindCustomerLedgerEntry(PaymentGUID),
    //         'Payment must not post if Convenience Fee posting fails.');

    //     Assert.IsFalse(
    //         FindCustomerLedgerEntry(ConvFeeGUID),
    //         'Convenience Fee must not be posted.');
    // end;

    // // TC07: Verify both posted ledger entries have correct GUIDs
    // [Test]
    // procedure VerifyBothLedgerEntriesHaveCorrectCRMGuids()
    // var
    //     PaymentGUID: Guid;
    //     ConvFeeGUID: Guid;
    //     CustomerNo: Code[20];
    // begin
    //     // Arrange
    //     CreateTestPaymentData(50, PaymentGUID, ConvFeeGUID, CustomerNo);

    //     // Act
    //     ExecutePaymentScenario();

    //     // Assert
    //     CustomerLedgerEntry.Reset();
    //     CustomerLedgerEntry.SetRange("CRM AccountLedger ID", PaymentGUID);

    //     Assert.IsTrue(
    //         CustomerLedgerEntry.FindFirst(),
    //         'Payment CRM GUID must be available in Customer Ledger Entry.');

    //     CustomerLedgerEntry.Reset();
    //     CustomerLedgerEntry.SetRange("CRM AccountLedger ID", ConvFeeGUID);

    //     Assert.IsTrue(
    //         CustomerLedgerEntry.FindFirst(),
    //         'Convenience Fee CRM GUID must be available in Customer Ledger Entry.');
    // end;

    // --------------------------------------------------
    // ASSERT HELPER FUNCTIONS
    // --------------------------------------------------

    local procedure FindCustomerLedgerEntry(LedgerGUID: Guid): Boolean
    var
        CustLedgerEntry: Record "Cust. Ledger Entry";
    begin
        CustLedgerEntry.Reset();
        CustLedgerEntry.SetRange("CRM AccountLedger ID", LedgerGUID);

        exit(CustLedgerEntry.FindFirst());
    end;

    local procedure FindPaymentJournal(LedgerGUID: Guid): Boolean
    begin
        GenJournalLine.Reset();
        GenJournalLine.SetRange("Account Ledger GUID CRM", LedgerGUID);
        exit(GenJournalLine.FindFirst());
    end;

    local procedure FindConvenienceFeeJournal(LedgerGUID: Guid): Boolean
    begin
        GenJournalLine.Reset();
        GenJournalLine.SetRange("Account Ledger GUID CRM", LedgerGUID);
        exit(GenJournalLine.FindFirst());
    end;

    local procedure IsConvenienceFeeReversed(LedgerGUID: Guid): Boolean
    begin
        CustomerLedgerEntry.Reset();
        CustomerLedgerEntry.SetRange("CRM AccountLedger ID", LedgerGUID);

        if not CustomerLedgerEntry.FindFirst() then
            exit(false);

        CustomerLedgerEntry.CalcFields("Remaining Amount");

        exit(
            (CustomerLedgerEntry."Remaining Amount" = 0) and
            (not CustomerLedgerEntry.Open));
    end;

    // --------------------------------------------------
    // PROJECT-SPECIFIC FIXTURE METHODS
    // Implement these using your existing BC test setup.
    // --------------------------------------------------

    local procedure CreateTestPaymentData(
        ConvenienceFee: Decimal;
        var PaymentGUID: Guid;
        var ConvFeeGUID: Guid;
        var CustomerNo: Code[20])
    begin
        // Create customer, setup, batches and valid posting data.
        // Generate unique GUIDs.
        // Configure a successful payment and Conv Fee posting.
    end;

    local procedure CreateFailingPaymentData(
        ConvenienceFee: Decimal;
        var PaymentGUID: Guid;
        var ConvFeeGUID: Guid;
        var CustomerNo: Code[20])
    begin
        // Configure payment posting to fail.
    end;

    local procedure CreateFailingConvenienceFeeData(
        ConvenienceFee: Decimal;
        var PaymentGUID: Guid;
        var ConvFeeGUID: Guid;
        var CustomerNo: Code[20])
    begin
        // Configure Conv Fee posting to fail.
    end;

    local procedure CreateFailingPaymentAfterConvFeeData(
        ConvenienceFee: Decimal;
        var PaymentGUID: Guid;
        var ConvFeeGUID: Guid;
        var CustomerNo: Code[20])
    begin
        // Configure Conv Fee posting to succeed.
        // Configure Payment posting to fail.
    end;

    local procedure ExecutePaymentScenario()
    begin
        // Call your actual ApplyEntryForNewPayment API procedure.
        // Pass the prepared JSON payload.
    end;

    local procedure IsEmptyGuid(InputGUID: Guid): Boolean
    begin
        exit(
            Format(InputGUID) =
            '00000000-0000-0000-0000-000000000000');
    end;
}
