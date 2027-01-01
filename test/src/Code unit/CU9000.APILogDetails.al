codeunit 90006 "API Log Management Tests"
{
    Subtype = Test;

    var
        Assert: Codeunit "Library Assert";
        APILogManagement: Codeunit "API Log Management";
        APILogDetails: Record "API Log Details";

    // ---------------------------------------------------------
    // 1. LogErrorDetails
    // ---------------------------------------------------------

    // [Test]
    // procedure TC01_LogErrorDetails_CheckDeposit()
    // var
    //     GenJournalLine: Record "Gen. Journal Line";
    // begin
    //     GenJournalLine.Init();
    //     GenJournalLine."Journal Template Name" := 'CASHRCPT';
    //     GenJournalLine."Journal Batch Name" := 'NEWPAYMEN';
    //     GenJournalLine."Line No." := 10000;
    //     GenJournalLine.Amount := 100;
    //     GenJournalLine.IsCheckDeposit := true;

    //     APILogManagement.LogErrorDetails(GenJournalLine);

    //     APILogDetails.Reset();
    //     APILogDetails.SetRange("Journal Template Name", 'CASHRCPT');
    //     APILogDetails.SetRange("Journal Batch Name", 'NEWPAYMEN');
    //     APILogDetails.SetRange("Gen Jnl Line No.", 10000);

    //     Assert.IsTrue(
    //         APILogDetails.FindLast(),
    //         'Check Deposit API log should be created.');

    //     Assert.AreEqual(
    //         APILogDetails."Payment Type"::"Check Deposit",
    //         APILogDetails."Payment Type",
    //         'Payment Type should be Check Deposit.');
    // end;

    // [Test]
    // procedure TC02_LogErrorDetails_EditPayment()
    // var
    //     GenJournalLine: Record "Gen. Journal Line";
    // begin
    //     GenJournalLine.Init();
    //     GenJournalLine."Journal Template Name" := 'CASHRCPT';
    //     GenJournalLine."Journal Batch Name" := 'NEWPAYMEN';
    //     GenJournalLine."Line No." := 20000;
    //     GenJournalLine.Amount := 200;
    //     GenJournalLine."Edit Payment" := true;

    //     APILogManagement.LogErrorDetails(GenJournalLine);

    //     APILogDetails.Reset();
    //     APILogDetails.SetRange("Journal Template Name", 'CASHRCPT');
    //     APILogDetails.SetRange("Journal Batch Name", 'NEWPAYMEN');
    //     APILogDetails.SetRange("Gen Jnl Line No.", 20000);

    //     Assert.IsTrue(
    //         APILogDetails.FindLast(),
    //         'Edit Payment API log should be created.');

    //     Assert.AreEqual(
    //         APILogDetails."Payment Type"::"Edit Payment",
    //         APILogDetails."Payment Type",
    //         'Payment Type should be Edit Payment.');
    // end;

    // [Test]
    // procedure TC03_LogErrorDetails_NoPaymentType()
    // var
    //     GenJournalLine: Record "Gen. Journal Line";
    //     BeforeCount: Integer;
    //     AfterCount: Integer;
    // begin
    //     APILogDetails.Reset();
    //     BeforeCount := APILogDetails.Count();

    //     GenJournalLine.Init();
    //     GenJournalLine."Journal Template Name" := 'CASHRCPT';
    //     GenJournalLine."Journal Batch Name" := 'NEWPAYMEN';
    //     GenJournalLine."Line No." := 30000;
    //     GenJournalLine.Amount := 50;

    //     APILogManagement.LogErrorDetails(GenJournalLine);

    //     APILogDetails.Reset();
    //     AfterCount := APILogDetails.Count();

    //     Assert.AreEqual(
    //         BeforeCount + 1,
    //         AfterCount,
    //         'Log should be inserted even when no payment type is selected.');
    // end;

    //     // ---------------------------------------------------------
    //     // 2. InsertLogs
    //     // ---------------------------------------------------------


    [Test]
    procedure TC04_InsertLogs_ValidPayload()
    var
        LogEntryNo: Integer;
        Success: Boolean;
        Payload: Text;
    begin
        Payload :=
            '{"accountType":"Customer",' +
            '"accountNo":"TESTCUSTOMER",' +
            '"amount":100,' +
            '"postingDate":"2027-01-01",' +
            '"Sr_Description":"Automation Test",' +
            '"balaccountType":"Bank Account",' +
            '"balaccountNo":"TESTBANK",' +
            '"chargePaymentType":"E-PAYMENT",' +
            '"externalDocumentNo":"TEST001",' +
            '"convenienceFee":0}';

        Success := APILogManagement.InsertLogs(
            Payload,
            'ApplyEntryForNewPayment',
            'Success',
            1001,
            LogEntryNo);

        Assert.IsTrue(
            Success,
            'InsertLogs should succeed for valid JSON.');

        Assert.IsTrue(
            LogEntryNo > 0,
            'Log Entry No. should be generated.');

        Assert.IsTrue(
            APILogDetails.Get(LogEntryNo),
            'API Log Details record should exist.');

        Assert.AreEqual(
            100,
            APILogDetails.Amount,
            'Amount should be stored correctly.');

        Assert.AreEqual(
            'TESTCUSTOMER',
            APILogDetails.AccountNo,
            'Customer Account No. should be stored correctly.');

        Assert.AreEqual(
            0,
            APILogDetails.ConvenienceFee,
            'Convenience Fee should be zero.');

        Assert.IsTrue(
            APILogDetails."Json Payload".HasValue(),
            'JSON Payload should be stored.');
    end;


    [Test]
    procedure TC05_InsertLogs_ConvenienceFeePayload()
    var
        LogEntryNo: Integer;
        Success: Boolean;
        Payload: Text;
    begin
        Payload :=
            '{"accountType":"Customer",' +
            '"accountNo":"TESTCUSTOMER",' +
            '"amount":250,' +
            '"postingDate":"2027-01-01",' +
            '"Sr_Description":"Convenience Fee Test",' +
            '"balaccountType":"Bank Account",' +
            '"balaccountNo":"TESTBANK",' +
            '"chargePaymentType":"E-PAYMENT",' +
            '"externalDocumentNo":"TEST002",' +
            '"convenienceFee":10}';

        Success := APILogManagement.InsertLogs(
            Payload,
            'ApplyEntryForNewPayment',
            'Success',
            1002,
            LogEntryNo);

        Assert.IsTrue(
            Success,
            'InsertLogs should succeed for convenience fee payload.');

        Assert.IsTrue(
            LogEntryNo > 0,
            'Log Entry No. should be generated.');

        Assert.IsTrue(
            APILogDetails.Get(LogEntryNo),
            'Convenience fee log should exist.');

        Assert.AreEqual(
            250,
            APILogDetails.Amount,
            'Amount should be stored correctly.');

        Assert.AreEqual(
            10,
            APILogDetails.ConvenienceFee,
            'Convenience Fee should be 10.');

        Assert.AreEqual(
            'TESTCUSTOMER',
            APILogDetails.AccountNo,
            'Customer Account No. should be stored correctly.');

        Assert.IsTrue(
            APILogDetails."Json Payload".HasValue(),
            'JSON Payload should be stored.');
    end;


    [Test]
    procedure TC06_InsertLogs_InvalidJSON()
    var
        LogEntryNo: Integer;
        Success: Boolean;
    begin
        Clear(LogEntryNo);

        Success := APILogManagement.InsertLogs(
            'INVALID JSON',
            'ApplyEntryForNewPayment',
            'Failed',
            0,
            LogEntryNo);

        Assert.IsFalse(
            Success,
            'InsertLogs should return false for invalid JSON.');

        Assert.AreEqual(
            0,
            LogEntryNo,
            'Log Entry No. should remain zero for invalid JSON.');

        Assert.IsFalse(
            APILogDetails.Get(LogEntryNo),
            'No API Log record should be created for invalid JSON.');
    end;

    //     // ---------------------------------------------------------
    //     // 3. UpdateAPILog
    //     // ---------------------------------------------------------

    //     [Test]
    //     procedure TC07_UpdateAPILog_UpdateReturnValue()
    //     var
    //         LogEntryNo: Integer;
    //     begin
    //         LogEntryNo := CreateTestLog('UpdateAPILog');

    //         APILogManagement.UpdateAPILog(
    //             'UpdateAPILog',
    //             'Payment Successful',
    //             1001,
    //             LogEntryNo);

    //         Assert.IsTrue(
    //             APILogDetails.Get(LogEntryNo),
    //             'API log should exist.');

    //         Assert.AreEqual(
    //             'Payment Successful',
    //             APILogDetails."Returnvalue Description",
    //             'Return value should be updated.');
    //     end;

    //     [Test]
    //     procedure TC08_UpdateAPILog_UpdateCLEEntryNo()
    //     var
    //         LogEntryNo: Integer;
    //     begin
    //         LogEntryNo := CreateTestLog('UpdateAPILog');

    //         APILogManagement.UpdateAPILog(
    //             'UpdateAPILog',
    //             'Posted',
    //             2001,
    //             LogEntryNo);

    //         Assert.IsTrue(
    //             APILogDetails.Get(LogEntryNo),
    //             'API log should exist.');

    //         Assert.AreEqual(
    //             2001,
    //             APILogDetails."CLE Entry No.",
    //             'CLE Entry No. should be updated.');
    //     end;

    //     [Test]
    //     procedure TC09_UpdateAPILog_InvalidLogEntryNo()
    //     var
    //         LogEntryNo: Integer;
    //     begin
    //         LogEntryNo := 999999;

    //         APILogManagement.UpdateAPILog(
    //             'UpdateAPILog',
    //             'Updated',
    //             1001,
    //             LogEntryNo);

    //         Assert.IsFalse(
    //             APILogDetails.Get(LogEntryNo),
    //             'Non-existing log should not be created by UpdateAPILog.');
    //     end;

    //     // ---------------------------------------------------------
    //     // 4. UpdateAPILog2
    //     // ---------------------------------------------------------

    //     [Test]
    //     procedure TC10_UpdateAPILog2_BlankErrorMessage()
    //     var
    //         LogEntryNo: Integer;
    //     begin
    //         LogEntryNo := CreateTestLog('UpdateAPILog2');

    //         APILogDetails.Get(LogEntryNo);
    //         APILogDetails."Error Message" := 'Previous Error';
    //         APILogDetails.Modify();

    //         APILogManagement.UpdateAPILog2(
    //             'UpdateAPILog2',
    //             'Payment Successful',
    //             3001,
    //             LogEntryNo,
    //             '');

    //         APILogDetails.Get(LogEntryNo);

    //         Assert.AreEqual(
    //             'Payment Successful',
    //             APILogDetails."Returnvalue Description",
    //             'Return value should be updated.');

    //         Assert.AreEqual(
    //             'Previous Error',
    //             APILogDetails."Error Message",
    //             'Blank error message should not overwrite existing error.');
    //     end;

    //     [Test]
    //     procedure TC11_UpdateAPILog2_WithErrorMessage()
    //     var
    //         LogEntryNo: Integer;
    //     begin
    //         LogEntryNo := CreateTestLog('UpdateAPILog2');

    //         APILogManagement.UpdateAPILog2(
    //             'UpdateAPILog2',
    //             'Payment Failed',
    //             3002,
    //             LogEntryNo,
    //             'Payment posting failed');

    //         APILogDetails.Get(LogEntryNo);

    //         Assert.AreEqual(
    //             'Payment Failed',
    //             APILogDetails."Returnvalue Description",
    //             'Return value should be updated.');

    //         Assert.AreEqual(
    //             'Payment posting failed',
    //             APILogDetails."Error Message",
    //             'Error message should be updated.');

    //         Assert.AreEqual(
    //             3002,
    //             APILogDetails."CLE Entry No.",
    //             'CLE Entry No. should be updated.');
    //     end;

    //     [Test]
    //     procedure TC12_UpdateAPILog2_InvalidLogEntryNo()
    //     var
    //         LogEntryNo: Integer;
    //     begin
    //         LogEntryNo := 999998;

    //         APILogManagement.UpdateAPILog2(
    //             'UpdateAPILog2',
    //             'Failed',
    //             3003,
    //             LogEntryNo,
    //             'Test Error');

    //         Assert.IsFalse(
    //             APILogDetails.Get(LogEntryNo),
    //             'Non-existing log should not be created.');
    //     end;

    //     // ---------------------------------------------------------
    //     // 5. UpdateAPILogErrorMsg
    //     // ---------------------------------------------------------

    //     [Test]
    //     procedure TC13_UpdateAPILogErrorMsg_ValidError()
    //     var
    //         LogEntryNo: Integer;
    //     begin
    //         LogEntryNo := CreateTestLog('UpdateAPILogErrorMsg');

    //         APILogManagement.UpdateAPILogErrorMsg(
    //             'UpdateAPILogErrorMsg',
    //             'Journal posting failed',
    //             LogEntryNo);

    //         APILogDetails.Get(LogEntryNo);

    //         Assert.AreEqual(
    //             'Journal posting failed',
    //             APILogDetails."Error Message",
    //             'Error message should be updated.');
    //     end;

    //     [Test]
    //     procedure TC14_UpdateAPILogErrorMsg_ReplaceError()
    //     var
    //         LogEntryNo: Integer;
    //     begin
    //         LogEntryNo := CreateTestLog('UpdateAPILogErrorMsg');

    //         APILogDetails.Get(LogEntryNo);
    //         APILogDetails."Error Message" := 'Old Error';
    //         APILogDetails.Modify();

    //         APILogManagement.UpdateAPILogErrorMsg(
    //             'UpdateAPILogErrorMsg',
    //             'New Error',
    //             LogEntryNo);

    //         APILogDetails.Get(LogEntryNo);

    //         Assert.AreEqual(
    //             'New Error',
    //             APILogDetails."Error Message",
    //             'Old error should be replaced with new error.');
    //     end;

    //     [Test]
    //     procedure TC15_UpdateAPILogErrorMsg_InvalidLogEntryNo()
    //     var
    //         LogEntryNo: Integer;
    //     begin
    //         LogEntryNo := 999997;

    //         APILogManagement.UpdateAPILogErrorMsg(
    //             'UpdateAPILogErrorMsg',
    //             'Test Error',
    //             LogEntryNo);

    //         Assert.IsFalse(
    //             APILogDetails.Get(LogEntryNo),
    //             'Non-existing log should not be created.');
    //     end;

    //     // ---------------------------------------------------------
    //     // 6. BuildJournalErrorTxt
    //     // ---------------------------------------------------------

    //     [Test]
    //     procedure TC16_BuildJournalErrorTxt_ValidInput()
    //     var
    //         ResultText: Text;
    //     begin
    //         ResultText := APILogManagement.BuildJournalErrorTxt(
    //             'CASHRCPT',
    //             'NEWPAYMEN',
    //             'Posting failed');

    //         Assert.AreEqual(
    //             'CASHRCPT/NEWPAYMEN : Posting failed',
    //             ResultText,
    //             'Journal error text should be formatted correctly.');
    //     end;

    //     [Test]
    //     procedure TC17_BuildJournalErrorTxt_DifferentInput()
    //     var
    //         ResultText: Text;
    //     begin
    //         ResultText := APILogManagement.BuildJournalErrorTxt(
    //             'GENERAL',
    //             'DEFAULT',
    //             'Invalid account');

    //         Assert.AreEqual(
    //             'GENERAL/DEFAULT : Invalid account',
    //             ResultText,
    //             'Journal error text should contain the supplied values.');
    //     end;

    //     [Test]
    //     procedure TC18_BuildJournalErrorTxt_BlankInput()
    //     var
    //         ResultText: Text;
    //     begin
    //         ResultText := APILogManagement.BuildJournalErrorTxt(
    //             '',
    //             '',
    //             '');

    //         Assert.AreEqual(
    //             ' /  : ',
    //             ResultText,
    //             'Blank input should produce the expected formatted string.');
    //     end;

    // ---------------------------------------------------------
    // Common helper
    // ---------------------------------------------------------

    local procedure CreateTestLog(ProcedureName: Text): Integer
    var
        NewAPILogDetails: Record "API Log Details";
    begin
        NewAPILogDetails.Init();
        NewAPILogDetails."Procedure Name" :=
            CopyStr(
                ProcedureName,
                1,
                MaxStrLen(NewAPILogDetails."Procedure Name"));

        NewAPILogDetails.Validate(Time_stamp, CurrentDateTime);
        NewAPILogDetails.Insert(true);

        exit(NewAPILogDetails."Entry No.");
    end;
}