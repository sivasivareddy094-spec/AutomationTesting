
// codeunit 90005 "New Payment Posting Tests"
// {
//     Subtype = Test;

//     var
//         Assert: Codeunit "Library Assert";
//         CustomerLedgerEntry: Record "Cust. Ledger Entry";
//         GenJournalLine: Record "Gen. Journal Line";
//         PaymentPayload: Text;
//         PaymentResponse: Text;
//         PaymentPosting: Codeunit "API Management";
//         BankAccountRec: Record "Bank Account";

//     // TC01: Convenience Fee = 0 and Payment posting succeeds
//     [Test]
//     procedure TC01_ZeroFee_PaymentPosted1()
//     var
//         PaymentGUID: Guid;
//         ConvFeeGUID: Guid;
//         BankingAccountInfoGUID: Guid;
//         LicenseGUID: Guid;
//         CustomerRec: Record Customer;
//     begin
//         // Arrange
//         CreateSalonRepublicSetup();
//         CreatePaymentMethod

//         CustomerRec.Reset();

//         if not CustomerRec.FindFirst() then
//             Error('No Customer record exists in the current company.');

//         BankingAccountInfoGUID := CreateBankingAccountInfo();

//         Clear(LicenseGUID);
//         if not BankAccountRec.FindFirst() then
//             Error('No Bank Account exists in the current company.');

//         PaymentPayload :=
//     BuildPaymentPayload(
//         CustomerRec."No.",
//         BankAccountRec."No.",
//         BankingAccountInfoGUID,
//         LicenseGUID,
//         0,
//         PaymentGUID,
//         ConvFeeGUID);

//         // Act
//         ExecutePaymentScenario();

//         // Assert
//         Assert.IsTrue(
//             FindCustomerLedgerEntry(PaymentGUID),
//             'Payment ledger entry should exist.');

//         Assert.IsFalse(
//             FindCustomerLedgerEntry(ConvFeeGUID),
//             'No convenience fee ledger entry should exist.');

//         Assert.IsFalse(
//             FindPaymentJournal(PaymentGUID),
//             'Successfully posted payment journal should no longer exist.');
//     end;
//     // TC02: Convenience Fee = 0 and Payment posting fails
//     // [Test]
//     // procedure PaymentNotPostedWhenZeroFeePaymentFails()
//     // var
//     //     PaymentGUID: Guid;
//     //     ConvFeeGUID: Guid;
//     //     CustomerNo: Code[20];
//     // begin
//     //     // Arrange
//     //     CreateFailingPaymentData(0, PaymentGUID, ConvFeeGUID, CustomerNo);

//     //     // Act
//     //     ExecutePaymentScenario();

//     //     // Assert
//     //     Assert.IsFalse(
//     //         FindCustomerLedgerEntry(PaymentGUID),
//     //         'Payment ledger must not exist when payment posting fails.');

//     //     Assert.IsFalse(
//     //         FindPaymentJournal(PaymentGUID),
//     //         'Failed payment journal should be deleted.');
//     // end;

//     // // TC03: Both Convenience Fee and Payment posting succeed
//     // [Test]
//     // procedure BothConvenienceFeeAndPaymentPostedSuccessfully()
//     // var
//     //     PaymentGUID: Guid;
//     //     ConvFeeGUID: Guid;
//     //     CustomerNo: Code[20];
//     // begin
//     //     // Arrange
//     //     CreateTestPaymentData(50, PaymentGUID, ConvFeeGUID, CustomerNo);

//     //     // Act
//     //     ExecutePaymentScenario();

//     //     // Assert
//     //     Assert.IsTrue(
//     //         FindCustomerLedgerEntry(PaymentGUID),
//     //         'Payment ledger entry should exist.');

//     //     Assert.IsTrue(
//     //         FindCustomerLedgerEntry(ConvFeeGUID),
//     //         'Convenience Fee ledger entry should exist.');
//     // end;

//     // // TC04: Convenience Fee posting fails
//     // [Test]
//     // procedure BothJournalsDeletedWhenConvenienceFeePostingFails()
//     // var
//     //     PaymentGUID: Guid;
//     //     ConvFeeGUID: Guid;
//     //     CustomerNo: Code[20];
//     // begin
//     //     // Arrange
//     //     CreateFailingConvenienceFeeData(50, PaymentGUID, ConvFeeGUID, CustomerNo);

//     //     // Act
//     //     ExecutePaymentScenario();

//     //     // Assert: Both ledgers must be absent
//     //     Assert.IsFalse(
//     //         FindCustomerLedgerEntry(PaymentGUID),
//     //         'Payment must not be posted when Convenience Fee posting fails.');

//     //     Assert.IsFalse(
//     //         FindCustomerLedgerEntry(ConvFeeGUID),
//     //         'Convenience Fee ledger must not exist when posting fails.');

//     //     // Assert: Both journals must be deleted
//     //     Assert.IsFalse(
//     //         FindPaymentJournal(PaymentGUID),
//     //         'Payment journal should be deleted.');

//     //     Assert.IsFalse(
//     //         FindConvenienceFeeJournal(ConvFeeGUID),
//     //         'Convenience Fee journal should be deleted.');
//     // end;

//     // // TC05: Convenience Fee posted but Payment posting fails
//     // [Test]
//     // procedure ReverseConvenienceFeeWhenPaymentPostingFails()
//     // var
//     //     PaymentGUID: Guid;
//     //     ConvFeeGUID: Guid;
//     //     CustomerNo: Code[20];
//     // begin
//     //     // Arrange
//     //     CreateFailingPaymentAfterConvFeeData(
//     //         50, PaymentGUID, ConvFeeGUID, CustomerNo);

//     //     // Act
//     //     ExecutePaymentScenario();

//     //     // Assert: Payment must not exist
//     //     Assert.IsFalse(
//     //         FindCustomerLedgerEntry(PaymentGUID),
//     //         'Payment should not be posted.');

//     //     // Assert: Convenience Fee original ledger must be fully reversed
//     //     Assert.IsTrue(
//     //         FindCustomerLedgerEntry(ConvFeeGUID),
//     //         'Original Convenience Fee ledger entry should be traceable.');

//     //     Assert.IsTrue(
//     //         IsConvenienceFeeReversed(ConvFeeGUID),
//     //         'Convenience Fee must be reversed when payment posting fails.');
//     // end;

//     // // TC06: Payment must not post if Convenience Fee posting fails
//     // [Test]
//     // procedure PaymentShouldNotPostWhenConvenienceFeeFails()
//     // var
//     //     PaymentGUID: Guid;
//     //     ConvFeeGUID: Guid;
//     //     CustomerNo: Code[20];
//     // begin
//     //     // Arrange
//     //     CreateFailingConvenienceFeeData(50, PaymentGUID, ConvFeeGUID, CustomerNo);

//     //     // Act
//     //     ExecutePaymentScenario();

//     //     // Assert
//     //     Assert.IsFalse(
//     //         FindCustomerLedgerEntry(PaymentGUID),
//     //         'Payment must not post if Convenience Fee posting fails.');

//     //     Assert.IsFalse(
//     //         FindCustomerLedgerEntry(ConvFeeGUID),
//     //         'Convenience Fee must not be posted.');
//     // end;

//     // // TC07: Verify both posted ledger entries have correct GUIDs
//     // [Test]
//     // procedure VerifyBothLedgerEntriesHaveCorrectCRMGuids()
//     // var
//     //     PaymentGUID: Guid;
//     //     ConvFeeGUID: Guid;
//     //     CustomerNo: Code[20];
//     // begin
//     //     // Arrange
//     //     CreateTestPaymentData(50, PaymentGUID, ConvFeeGUID, CustomerNo);

//     //     // Act
//     //     ExecutePaymentScenario();

//     //     // Assert
//     //     CustomerLedgerEntry.Reset();
//     //     CustomerLedgerEntry.SetRange("CRM AccountLedger ID", PaymentGUID);

//     //     Assert.IsTrue(
//     //         CustomerLedgerEntry.FindFirst(),
//     //         'Payment CRM GUID must be available in Customer Ledger Entry.');

//     //     CustomerLedgerEntry.Reset();
//     //     CustomerLedgerEntry.SetRange("CRM AccountLedger ID", ConvFeeGUID);

//     //     Assert.IsTrue(
//     //         CustomerLedgerEntry.FindFirst(),
//     //         'Convenience Fee CRM GUID must be available in Customer Ledger Entry.');
//     // end;

//     // --------------------------------------------------
//     // ASSERT HELPER FUNCTIONS
//     // --------------------------------------------------

//     local procedure FindCustomerLedgerEntry(LedgerGUID: Guid): Boolean
//     var
//         CustLedgerEntry: Record "Cust. Ledger Entry";
//     begin
//         CustLedgerEntry.Reset();
//         CustLedgerEntry.SetRange("CRM AccountLedger ID", LedgerGUID);

//         exit(CustLedgerEntry.FindFirst());
//     end;

//     local procedure FindPaymentJournal(LedgerGUID: Guid): Boolean
//     var
//         JournalLine: Record "Gen. Journal Line";
//     begin
//         JournalLine.Reset();
//         JournalLine.SetRange("Account Ledger GUID CRM", LedgerGUID);

//         exit(JournalLine.FindFirst());
//     end;

//     local procedure AssertPaymentJournalDeleted(PaymentGUID: Guid)
//     begin
//         Assert.IsFalse(
//             FindPaymentJournal(PaymentGUID),
//             'Payment journal should have been deleted.');
//     end;

//     local procedure AssertConvenienceFeeJournalDeleted(ConvFeeGUID: Guid)
//     begin
//         Assert.IsFalse(
//             FindPaymentJournal(ConvFeeGUID),
//             'Convenience Fee journal should have been deleted.');
//     end;

//     local procedure AssertConvenienceFeeLedgerDeleted(ConvFeeGUID: Guid)
//     begin
//         Assert.IsFalse(
//             FindCustomerLedgerEntry(ConvFeeGUID),
//             'Convenience Fee ledger entry should have been deleted.');
//     end;

//     local procedure FindConvenienceFeeJournal(LedgerGUID: Guid): Boolean
//     begin
//         GenJournalLine.Reset();
//         GenJournalLine.SetRange("Account Ledger GUID CRM", LedgerGUID);
//         exit(GenJournalLine.FindFirst());
//     end;

//     local procedure IsConvenienceFeeReversed(LedgerGUID: Guid): Boolean
//     begin
//         CustomerLedgerEntry.Reset();
//         CustomerLedgerEntry.SetRange("CRM AccountLedger ID", LedgerGUID);

//         if not CustomerLedgerEntry.FindFirst() then
//             exit(false);

//         CustomerLedgerEntry.CalcFields("Remaining Amount");

//         exit(
//             (CustomerLedgerEntry."Remaining Amount" = 0) and
//             (not CustomerLedgerEntry.Open));
//     end;

//     local procedure CreateFailingPaymentData(
//         ConvenienceFee: Decimal;
//         var PaymentGUID: Guid;
//         var ConvFeeGUID: Guid;
//         var CustomerNo: Code[20])
//     begin
//         // Configure payment posting to fail.
//     end;

//     local procedure CreateFailingConvenienceFeeData(
//         ConvenienceFee: Decimal;
//         var PaymentGUID: Guid;
//         var ConvFeeGUID: Guid;
//         var CustomerNo: Code[20])
//     begin
//         // Configure Conv Fee posting to fail.
//     end;

//     local procedure CreateFailingPaymentAfterConvFeeData(
//         ConvenienceFee: Decimal;
//         var PaymentGUID: Guid;
//         var ConvFeeGUID: Guid;
//         var CustomerNo: Code[20])
//     begin
//         // Configure Conv Fee posting to succeed.
//         // Configure Payment posting to fail.
//     end;

//     local procedure ExecutePaymentScenario()
//     begin
//         Clear(PaymentResponse);

//         if PaymentPayload = '' then
//             Error('Payment payload is empty.');

//         PaymentResponse :=
//             PaymentPosting.ApplyEntryForNewPayment(PaymentPayload);

//         if PaymentResponse = '' then
//             Error('Payment API returned an empty response.');
//     end;

//     // local procedure IsEmptyGuid(InputGUID: Guid): Boolean
//     // begin
//     //     exit(
//     //         Format(InputGUID) =
//     //         '00000000-0000-0000-0000-000000000000');
//     // end;

//     local procedure BuildPaymentPayload(
//      CustomerNo: Code[20];
//      BankAccountNo: Code[20];
//      BankingAccountInfoGUID: Guid;
//      LicenseGUID: Guid;
//      ConvenienceFee: Decimal;
//      var PaymentGUID: Guid;
//      var ConvFeeGUID: Guid): Text
//     var
//         PaymentJson: JsonObject;
//         AppliesEntries: JsonArray;
//         Payload: Text;
//     begin
//         PaymentGUID := CreateGuid();
//         ConvFeeGUID := CreateGuid();

//         PaymentJson.Add('accountType', 'CUSTOMER');
//         PaymentJson.Add('accountNo', CustomerNo);
//         PaymentJson.Add('amount', -10);
//         PaymentJson.Add('postingDate', Format(Today, 0, 9));
//         PaymentJson.Add('Sr_Description', 'AUTOMATION TEST PAYMENT');

//         PaymentJson.Add('balaccountType', 'Bank Account');
//         PaymentJson.Add('balaccountNo', BankAccountNo);

//         PaymentJson.Add('chargePaymentType', 'E-PAYMENT');
//         PaymentJson.Add('externalDocumentNo', 'TEST-ONE-TIME-PAYMENT');

//         PaymentJson.Add('license', Format(LicenseGUID));
//         PaymentJson.Add(
//             'bankingAccountInfo',
//             Format(BankingAccountInfoGUID));

//         PaymentJson.Add('convenienceFee', ConvenienceFee);

//         PaymentJson.Add('accountledgerID', Format(PaymentGUID));
//         PaymentJson.Add('convFeeLedgerId', Format(ConvFeeGUID));

//         PaymentJson.Add('appliesEntries', AppliesEntries);

//         PaymentJson.WriteTo(Payload);

//         exit(Payload);
//     end;

//     local procedure CreateBankingAccountInfo(): Guid
//     var
//         BankingAccountInfo: Record "Banking Account Info";
//         BankingAccountInfoGUID: Guid;
//     begin
//         BankingAccountInfo.Init();

//         BankingAccountInfoGUID := CreateGuid();

//         // Set the custom primary key
//         BankingAccountInfo.sr_bankingaccountinfoId := BankingAccountInfoGUID;

//         BankingAccountInfo.sr_accountname := 'AUTOMATION TEST ACCOUNT';
//         BankingAccountInfo.sr_accountnickname := 'TEST ACCOUNT';
//         BankingAccountInfo.sr_bankname := 'TEST BANK';
//         BankingAccountInfo.sr_OneTimePayment := true;

//         BankingAccountInfo.Insert(true);

//         exit(BankingAccountInfoGUID);
//     end;

//     local procedure CreateSalonRepublicSetup()
//     var
//         SalonRepublicSetup: Record "Salon Republic Setup";
//         GenJournalTemplate: Record "Gen. Journal Template";
//         GenJournalBatch: Record "Gen. Journal Batch";
//         NoSeries: Record "No. Series";
//         NoSeriesLine: Record "No. Series Line";
//     begin
//         // Check Journal Template
//         if not GenJournalTemplate.Get('CASHRCPT') then
//             Error('Journal Template CASHRCPT does not exist.');

//         // Check No. Series
//         if not NoSeries.Get('GJNL-RCPT') then
//             Error('No. Series GJNL-RCPT does not exist.');

//         // Check No. Series Line
//         NoSeriesLine.Reset();
//         NoSeriesLine.SetRange("Series Code", 'GJNL-RCPT');

//         if not NoSeriesLine.FindFirst() then
//             Error('No. Series Line does not exist for GJNL-RCPT.');

//         // Create Journal Batch if missing
//         if not GenJournalBatch.Get('CASHRCPT', 'NEWPAYMEN') then begin
//             GenJournalBatch.Init();
//             GenJournalBatch."Journal Template Name" := 'CASHRCPT';
//             GenJournalBatch.Name := 'NEWPAYMEN';
//             GenJournalBatch.Insert(true);
//         end;

//         // Configure Journal Batch
//         GenJournalBatch.Validate("No. Series", 'GJNL-RCPT');
//         GenJournalBatch.Modify(true);

//         // Create Salon Republic Setup if missing
//         if not SalonRepublicSetup.Get('') then begin
//             SalonRepublicSetup.Init();
//             SalonRepublicSetup."Primary Key" := '';
//             SalonRepublicSetup.Insert(true);
//         end;

//         // Configure Payment Setup
//         SalonRepublicSetup.Get('');

//         SalonRepublicSetup.Validate("New Payment Template", 'CASHRCPT');
//         SalonRepublicSetup.Validate("New Payment Batch", 'NEWPAYMEN');

//         // Enable automatic payment posting for TC01
//         SalonRepublicSetup.Validate("Auto Post New Payment", true);

//         SalonRepublicSetup.Modify(true);
//     end;

//     local procedure CreatePaymentMethod()
//     var
//         PaymentMethod: Record "Payment Method";
//     begin
//         if not PaymentMethod.Get('E-PAYMENT') then begin
//             PaymentMethod.Init();
//             PaymentMethod.Code := 'E-PAYMENT';
//             PaymentMethod.Description := 'Electronic Payment';
//             PaymentMethod.Insert(true);
//         end;
//     end;
// }
