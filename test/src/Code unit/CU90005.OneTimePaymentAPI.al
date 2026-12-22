
codeunit 90005 "New Payment Posting Tests"
{
    Subtype = Test;

    var
        Assert: Codeunit "Library Assert";
        CustomerLedgerEntry: Record "Cust. Ledger Entry";
        GenJournalLine: Record "Gen. Journal Line";

        PaymentPayload: Text;
        PaymentResponse: Text;

        // Replace with your actual production codeunit name.
        PaymentPosting: Codeunit "API Management";

    // TC01: Convenience Fee = 0 and Payment posting succeeds
    [Test]
    procedure TC01_ZeroFee_PaymentPosted()
    var
        PaymentGUID: Guid;
        ConvFeeGUID: Guid;
        BankingAccountInfoGUID: Guid;
        LicenseGUID: Guid;
    begin
        // Arrange
        BankingAccountInfoGUID := CreateBankingAccountInfo();

        // Empty License GUID is allowed by the production code.
        Clear(LicenseGUID);

        PaymentPayload :=
            BuildPaymentPayload(
                'C25570',
                BankingAccountInfoGUID,
                LicenseGUID,
                0,
                PaymentGUID,
                ConvFeeGUID);

        // Act
        ExecutePaymentScenario();
        // Diagnostic: identify whether payment was created or posted
        if not FindCustomerLedgerEntry(PaymentGUID) then begin
            if FindPaymentJournal(PaymentGUID) then
                Error(
                    'Payment journal was created but not posted. Payment GUID: %1. API Response: %2',
                    PaymentGUID,
                    PaymentResponse)
            else
                Error(
                    'Payment ledger entry and payment journal were not found. Payment GUID: %1. API Response: %2',
                    PaymentGUID,
                    PaymentResponse);
        end;

        // Assert
        // Assert.IsTrue(
        //     FindCustomerLedgerEntry(PaymentGUID),
        //     'Payment ledger entry should exist.');

        Assert.IsFalse(
            FindCustomerLedgerEntry(ConvFeeGUID),
            'No convenience fee ledger entry should exist.');

        Assert.IsFalse(
            FindPaymentJournal(PaymentGUID),
            'Successfully posted payment journal should no longer exist.');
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
    var
        JournalLine: Record "Gen. Journal Line";
    begin
        JournalLine.Reset();
        JournalLine.SetRange("Account Ledger GUID CRM", LedgerGUID);

        exit(JournalLine.FindFirst());
    end;

    local procedure AssertPaymentJournalDeleted(PaymentGUID: Guid)
    begin
        Assert.IsFalse(
            FindPaymentJournal(PaymentGUID),
            'Payment journal should have been deleted.');
    end;

    local procedure AssertConvenienceFeeJournalDeleted(ConvFeeGUID: Guid)
    begin
        Assert.IsFalse(
            FindPaymentJournal(ConvFeeGUID),
            'Convenience Fee journal should have been deleted.');
    end;

    local procedure AssertConvenienceFeeLedgerDeleted(ConvFeeGUID: Guid)
    begin
        Assert.IsFalse(
            FindCustomerLedgerEntry(ConvFeeGUID),
            'Convenience Fee ledger entry should have been deleted.');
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

    // local procedure CreateTestPaymentData(
    // ConvenienceFee: Decimal;
    // var PaymentGUID: Guid;
    // var ConvFeeGUID: Guid;
    // var CustomerNo: Code[20])
    // var
    //     CustomerRec: Record Customer;
    //     SalonSetup: Record "Salon Republic Setup";
    //     SourceCodeSetup: Record "Source Code Setup";
    //     GenJournalBatch: Record "Gen. Journal Batch";
    //     BankAccountInfo: Record "Banking Account Info";
    //     PaymentJson: JsonObject;
    //     AppliesEntries: JsonArray;
    //     EmptyGUID: Guid;
    // begin
    //     // 1. Generate unique GUIDs
    //     PaymentGUID := CreateGuid();
    //     ConvFeeGUID := CreateGuid();

    //     // 2. Validate GUIDs
    //     Assert.IsFalse(
    //         IsEmptyGuid(PaymentGUID),
    //         'Payment GUID was not generated.');

    //     Assert.IsFalse(
    //         IsEmptyGuid(ConvFeeGUID),
    //         'Convenience Fee GUID was not generated.');

    //     Assert.IsFalse(
    //         PaymentGUID = ConvFeeGUID,
    //         'Payment GUID and Convenience Fee GUID must be different.');

    //     // 3. Get an existing customer
    //     CustomerRec.Reset();

    //     if not CustomerRec.FindFirst() then
    //         Error('No Customer exists. Create a test Customer first.');

    //     CustomerNo := CustomerRec."No.";

    //     // 4. Validate Salon Republic Setup
    //     if not SalonSetup.Get() then
    //         Error('Salon Republic Setup does not exist.');

    //     SalonSetup.TestField("New Payment Template");
    //     SalonSetup.TestField("New Payment Batch");
    //     SalonSetup.TestField("Epay Conv. Fee Template");
    //     SalonSetup.TestField("Epay Conv. Fee Batch");

    //     if not SalonSetup."Auto Post New Payment" then
    //         Error('Enable Auto Post New Payment before running this test.');

    //     // 5. Validate Source Code Setup
    //     if not SourceCodeSetup.Get() then
    //         Error('Source Code Setup does not exist.');

    //     SourceCodeSetup.TestField("Cash Receipt Journal");

    //     // 6. Validate New Payment Journal Batch
    //     if not GenJournalBatch.Get(
    //         SalonSetup."New Payment Template",
    //         SalonSetup."New Payment Batch")
    //     then
    //         Error('New Payment Journal Batch does not exist.');

    //     GenJournalBatch.TestField("Bal. Account Type");
    //     GenJournalBatch.TestField("Bal. Account No.");

    //     // 7. Get an existing Banking Account Info record
    //     if not BankAccountInfo.FindFirst() then
    //         Error('Banking Account Info record does not exist.');

    //     // 8. Construct payment JSON
    //     PaymentJson.Add('accountType', 'Customer');
    //     PaymentJson.Add('accountNo', CustomerNo);

    //     PaymentJson.Add('amount', 100);
    //     PaymentJson.Add('postingDate', Format(Today, 0, 9));

    //     PaymentJson.Add(
    //         'Sr_Description',
    //         'TEST PAYMENT - ZERO CONVENIENCE FEE');

    //     PaymentJson.Add(
    //         'balaccountType',
    //         Format(GenJournalBatch."Bal. Account Type"));

    //     PaymentJson.Add(
    //         'balaccountNo',
    //         GenJournalBatch."Bal. Account No.");

    //     PaymentJson.Add('chargePaymentType', 'E-PAYMENT');
    //     PaymentJson.Add('externalDocumentNo', 'TEST-PAYMENT-001');

    //     // No License is required for this test
    //     PaymentJson.Add('license', Format(EmptyGUID));

    //     // Banking Account Info GUID
    //     PaymentJson.Add(
    //         'bankingAccountInfo',
    //         Format(BankAccountInfo.SystemId));

    //     // 9. Convenience Fee = zero
    //     PaymentJson.Add('convenienceFee', ConvenienceFee);

    //     // 10. Payment and Convenience Fee GUIDs
    //     PaymentJson.Add(
    //         'accountledgerID',
    //         Format(PaymentGUID));

    //     PaymentJson.Add(
    //         'convFeeLedgerId',
    //         Format(ConvFeeGUID));

    //     // 11. No applied entries for this test
    //     PaymentJson.Add('appliesEntries', AppliesEntries);

    //     // 12. Convert JSON object into Text
    //     PaymentJson.WriteTo(PaymentPayload);

    //     Assert.IsTrue(
    //         PaymentPayload <> '',
    //         'Payment JSON payload was not generated.');
    // end;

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
        Clear(PaymentResponse);

        if PaymentPayload = '' then
            Error('Payment payload is empty.');

        PaymentResponse :=
            PaymentPosting.ApplyEntryForNewPayment(PaymentPayload);

        if PaymentResponse = '' then
            Error('Payment API returned an empty response.');
    end;

    local procedure IsEmptyGuid(InputGUID: Guid): Boolean
    begin
        exit(
            Format(InputGUID) =
            '00000000-0000-0000-0000-000000000000');
    end;

    local procedure BuildPaymentPayload(
    CustomerNo: Code[20];
    BankingAccountInfoGUID: Guid;
    LicenseGUID: Guid;
    ConvenienceFee: Decimal;
    var PaymentGUID: Guid;
    var ConvFeeGUID: Guid): Text
    var
        PaymentJson: JsonObject;
        AppliesEntries: JsonArray;
        Payload: Text;
    begin
        PaymentGUID := CreateGuid();
        ConvFeeGUID := CreateGuid();

        PaymentJson.Add('accountType', 'CUSTOMER');
        PaymentJson.Add('accountNo', CustomerNo);
        PaymentJson.Add('amount', -10);
        PaymentJson.Add('postingDate', Format(Today, 0, 9));
        PaymentJson.Add('Sr_Description', 'AUTOMATION TEST PAYMENT');

        PaymentJson.Add('balaccountType', 'Bank Account');
        PaymentJson.Add('balaccountNo', 'DEPOSITORY');

        PaymentJson.Add('chargePaymentType', 'E-PAYMENT');
        PaymentJson.Add('externalDocumentNo', 'TEST-ONE-TIME-PAYMENT');

        PaymentJson.Add('license', Format(LicenseGUID));
        PaymentJson.Add(
            'bankingAccountInfo',
            Format(BankingAccountInfoGUID));

        PaymentJson.Add('convenienceFee', ConvenienceFee);

        PaymentJson.Add('accountledgerID', Format(PaymentGUID));
        PaymentJson.Add('convFeeLedgerId', Format(ConvFeeGUID));

        PaymentJson.Add('appliesEntries', AppliesEntries);

        PaymentJson.WriteTo(Payload);

        exit(Payload);
    end;

    local procedure CreateBankingAccountInfo(): Guid
    var
        BankingAccountInfo: Record "Banking Account Info";
        BankingAccountInfoGUID: Guid;
    begin
        BankingAccountInfo.Init();

        BankingAccountInfoGUID := CreateGuid();

        // Set the custom primary key
        BankingAccountInfo.sr_bankingaccountinfoId := BankingAccountInfoGUID;

        BankingAccountInfo.sr_accountname := 'AUTOMATION TEST ACCOUNT';
        BankingAccountInfo.sr_accountnickname := 'TEST ACCOUNT';
        BankingAccountInfo.sr_bankname := 'TEST BANK';
        BankingAccountInfo.sr_OneTimePayment := true;

        BankingAccountInfo.Insert(true);

        exit(BankingAccountInfoGUID);
    end;
}
