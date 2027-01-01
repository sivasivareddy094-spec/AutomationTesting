//SRBC-298 - SY - 23042025 - Created this codeunit for API Request Log functionality.
//         - SY - 05052025 - Create procedure - LogErrorDetails
//SRBC-412 - NT - 22082025 - Created InsertLogs procedure to insert data in log details table post API calls in APIManagement CU procedures.
//         - AM - 04062026 - Created procedure - UpdateAPILog for update inserted API log entry
//SRBC-412 - AM - 29062026 - Updated the length of description variable from 100 to 2048
//SRBC-509 - AM - 12082026 - Created a new procedure UpdateAPILogErrorMsg to update the error msg for failed journal posting
//SRBC-535 - SY - 29092026 - Did changes in the InsertLogs, UpdateAPILog and UpdateAPILogErrorMsg to update the log entry based on entry no
codeunit 50015 "API Log Management"
{
    trigger OnRun()
    begin
    end;

    //SRBC-298 Start
    procedure LogErrorDetails(Rec: Record "Gen. Journal Line")
    var
        APILogDetails: Record "API Log Details";
        EnvironmentInformation: Codeunit "Environment Information";
        SandboxName: Text;
    begin
        SandboxName := '';
        APILogDetails.Init();
        APILogDetails.Validate(Time_stamp, CurrentDateTime);
        // APILogDetails.Validate("Log Level",);
        APILogDetails.Validate(Environment, EnvironmentInformation.GetEnvironmentName());
        // APILogDetails.Validate("Service Name",);
        // APILogDetails.Validate("API Endpoint", );
        if Rec.IsCheckDeposit then
            APILogDetails.Validate("Payment Type", APILogDetails."Payment Type"::"Check Deposit");
        if Rec."Studio Transfer" then
            APILogDetails.Validate("Payment Type", APILogDetails."Payment Type"::"Studio Transfer");
        if Rec."Edit Charge" then
            APILogDetails.Validate("Payment Type", APILogDetails."Payment Type"::"Edit Charge");
        if Rec."Delete Charge" then
            APILogDetails.Validate("Payment Type", APILogDetails."Payment Type"::"Delete Charge");
        if Rec."Edit Payment" then
            APILogDetails.Validate("Payment Type", APILogDetails."Payment Type"::"Edit Payment");
        if Rec."Delete Payment" then
            APILogDetails.Validate("Payment Type", APILogDetails."Payment Type"::"Delete Payment");
        if Rec."Edit Discount" then
            APILogDetails.Validate("Payment Type", APILogDetails."Payment Type"::"Edit Discount");
        if Rec."Delete Discount" then
            APILogDetails.Validate("Payment Type", APILogDetails."Payment Type"::"Delete Discount");
        APILogDetails.Validate("HTTP Method", APILogDetails."HTTP Method"::POST);

        APILogDetails.Validate("User Agent", UserId);
        APILogDetails.Validate("Error Message", GetLastErrorText);
        APILogDetails.Validate("Journal Template Name", Rec."Journal Template Name");
        APILogDetails.Validate("Journal Batch Name", Rec."Journal Batch Name");
        APILogDetails.Validate("Gen Jnl Line No.", Rec."Line No.");
        APILogDetails.Validate(Amount, Rec.Amount);
        APILogDetails.Insert();
    end;
    //SRBC-298 End
    //SRBC-412 START
    // [TryFunction]
    procedure InsertLogs(JsonText: Text; ProcedureName: Text[1024]; ReturnValue: Text; CLEEntryNo: Integer; var LogEntryNo: Integer) //SRBC-535 29092026
    // procedure InsertLogs(JsonText: Text; ProcedureName: Text[1024]; ReturnValue: Text; CLEEntryNo: Integer)//SRBC-535 29092026
    var
        APILogDetails: Record "API Log Details";
        EnvironmentInformation: Codeunit "Environment Information";
        JsonObject: JsonObject;
        JsonToken: JsonToken;
        // Variables for JSON fields
        AccountType: Text;
        AccountTypeEnum: Enum "Gen. Journal Account Type";
        AccountNo: Text;
        Amtounttex: Text;
        Amt: Decimal;
        //Headeramount: Decimal;
        PostingDatetext: Text;
        Postingndate: Date;
        descriptionJsonTxt: Text;
        // description: Text[100]; //SRBC-412 AM 29062026
        description: Text[2048]; //SRBC-412 AM 29062026
        BalAccType: Text;
        BalAccEnum: Enum "Gen. Journal Account Type";
        BalAccNo: Text;
        Charge_Payment_Type: Text;
        Charge_Payment_TypeCod: Text;
        External_Document_No: Text;
        External_DocumentCod: TextBuilder;
        License: Text;
        Licenseguid: Guid;
        bankingAccountInfo: Text;
        bankingAccountInfoGUID: Guid;
        ConvenienceFee: Text;
        ConvenienceFeeDec: Decimal;
        accountledgerID: Text;
        accountledgerGUID: Guid;
        ConFeeaccountledgerID: Text;
        ConFeeaccountledgerGUID: Guid;
        OutStr: OutStream;
    begin
        // Parse JSON
        if not JsonObject.ReadFrom(JsonText) then
            Error('Invalid JSON payload');

        // Extract fields only if they exist
        if JsonObject.Get('accountType', JsonToken) then begin
            AccountType := DelChr(Format(JsonToken), '<>', '"');
            Evaluate(AccountTypeEnum, AccountType);
        end;
        if JsonObject.Get('accountNo', JsonToken) then
            AccountNo := DelChr(Format(JsonToken), '<>', '"');
        if JsonObject.Get('amount', JsonToken) then begin
            Amtounttex := DelChr(Format(JsonToken), '<>', '"');
            Evaluate(Amt, Amtounttex);
        end;
        if JsonObject.Get('postingDate', JsonToken) then begin
            PostingDatetext := DelChr(Format(JsonToken), '<>', '"');
            Evaluate(Postingndate, PostingDatetext);
        end;
        if JsonObject.Get('Sr_Description', JsonToken) then begin
            descriptionJsonTxt := DelChr(Format(JsonToken), '<>', '"');
            Evaluate(description, descriptionJsonTxt);
        end;
        if JsonObject.Get('balaccountType', JsonToken) then begin
            BalAccType := DelChr(Format(JsonToken), '<>', '"');
            Evaluate(BalAccEnum, BalAccType);
        end;
        if JsonObject.Get('balaccountNo', JsonToken) then
            BalAccNo := DelChr(Format(JsonToken), '<>', '"');
        if JsonObject.Get('chargePaymentType', JsonToken) then begin
            Charge_Payment_Type := DelChr(Format(JsonToken), '<>', '"');
            Evaluate(Charge_Payment_TypeCod, CopyStr(Charge_Payment_Type, 1, 20));
        end;
        if JsonObject.Get('externalDocumentNo', JsonToken) then begin
            External_Document_No := DelChr(Format(JsonToken), '<>', '"');
            Evaluate(External_DocumentCod, CopyStr(External_Document_No, 1, 35));
        end;
        if JsonObject.Get('license', JsonToken) then begin
            License := DelChr(Format(JsonToken), '<>', '"');
            Evaluate(Licenseguid, License);
        end;
        if JsonObject.Get('bankingAccountInfo', JsonToken) then begin
            bankingAccountInfo := DelChr(Format(JsonToken), '<>', '"');
            Evaluate(bankingAccountInfoGUID, bankingAccountInfo);
        end;
        if JsonObject.Get('convenienceFee', JsonToken) then begin
            ConvenienceFee := DelChr(Format(JsonToken), '<>', '"');
            Evaluate(ConvenienceFeeDec, ConvenienceFee);
        end;
        if JsonObject.Get('accountledgerID', JsonToken) then begin
            accountledgerID := DelChr(Format(JsonToken), '<>', '"');
            Evaluate(accountledgerGUID, accountledgerID);
        end;
        if JsonObject.Get('convFeeLedgerId', JsonToken) then begin
            ConFeeaccountledgerID := DelChr(Format(JsonToken), '<>', '"');
            Evaluate(ConFeeaccountledgerGUID, ConFeeaccountledgerID);
        end;

        // Insert into API Log Details
        APILogDetails.Init();
        APILogDetails."Entry No." := 0;
        APILogDetails.Validate(Time_stamp, CurrentDateTime);
        APILogDetails.Validate("User Agent", UserId);
        APILogDetails.Validate(Environment, EnvironmentInformation.GetEnvironmentName());
        APILogDetails.Validate("HTTP Method", APILogDetails."HTTP Method"::POST);
        APILogDetails.Amount := Amt;
        APILogDetails.AccountNo := AccountNo;
        APILogDetails.ConvenienceFee := ConvenienceFeeDec;
        APILogDetails.PostingDate := Postingndate;
        APILogDetails.BalAccType := CopyStr(BalAccType, 1, MaxStrLen(APILogDetails.BalAccType));
        APILogDetails."Bal Account No." := BalAccNo;
        APILogDetails.chargepaymenttype := Charge_Payment_TypeCod;
        APILogDetails."License ID" := Licenseguid;
        APILogDetails."Banking Acc Info" := bankingAccountInfoGUID;
        APILogDetails."Acc Ledger Id" := accountledgerGUID;
        APILogDetails."Conv fee Acc Ledger Id" := ConFeeaccountledgerGUID;
        APILogDetails."Procedure Name" := ProcedureName;
        APILogDetails."Returnvalue Description" := CopyStr(ReturnValue, 1, MaxStrLen(APILogDetails."Returnvalue Description"));
        APILogDetails."CLE Entry No." := CLEEntryNo;
        APILogDetails."Json Payload".CreateOutStream(OutStr, TextEncoding::UTF8);
        OutStr.WriteText(JsonText);
        APILogDetails.Insert(true);
        LogEntryNo := APILogDetails."Entry No."; //SRBC-535 29092026
        Commit(); //SRBC-412 AM 04062026
    end;
    //SRBC-412 END
    //SRBC-412 Start AM 04062026
    // procedure UpdateAPILog(ProcedureName: Text; APIReturnValue: Text; EntryNo: Integer) //SRBC-535 29092026
    procedure UpdateAPILog(ProcedureName: Text; APIReturnValue: Text; EntryNo: Integer; LogEntryNo: Integer)//SRBC-535 29092026
    var
        APILogDetails: Record "API Log Details";
    begin
        APILogDetails.Reset();
        APILogDetails.SetRange("Procedure Name", ProcedureName);
        APILogDetails.SetRange("Entry No.", LogEntryNo);//SRBC-535 29092026
        if APILogDetails.FindLast() then begin
            APILogDetails.Validate("Returnvalue Description", APIReturnValue);
            APILogDetails.Validate("CLE Entry No.", EntryNo);
            APILogDetails.Modify();
        end;
    end;
    //SRBC-557 Start
    procedure UpdateAPILog2(ProcedureName: Text; APIReturnValue: Text; EntryNo: Integer; LogEntryNo: Integer; ErrorMsg: Text)
    var
        APILogDetails: Record "API Log Details";
    begin
        APILogDetails.Reset();
        APILogDetails.SetRange("Procedure Name", ProcedureName);
        APILogDetails.SetRange("Entry No.", LogEntryNo);//SRBC-535 29092026
        if APILogDetails.FindLast() then begin
            APILogDetails.Validate("Returnvalue Description", APIReturnValue);
            APILogDetails.Validate("CLE Entry No.", EntryNo);
            if ErrorMsg <> '' then
                APILogDetails.Validate("Error Message", ErrorMsg);
            APILogDetails.Modify();
        end;
    end;
    //SRBC-557 End
    //SRBC-412 End AM 04062026
    //SRBC-509 Start
    // procedure UpdateAPILogErrorMsg(ProcedureName: Text; ErrorMsg: Text)//SRBC-535 29092026
    procedure UpdateAPILogErrorMsg(ProcedureName: Text; ErrorMsg: Text; LogEntryNo: Integer)//SRBC-535 29092026
    var
        APILogDetails: Record "API Log Details";
    begin
        APILogDetails.Reset();
        APILogDetails.SetRange("Procedure Name", ProcedureName);
        APILogDetails.SetRange("Entry No.", LogEntryNo);//SRBC-535 29092026
        if APILogDetails.FindLast() then begin
            APILogDetails.Validate("Error Message", ErrorMsg);
            APILogDetails.Modify();
        end;
    end;

    procedure BuildJournalErrorTxt(TemplateName: Code[10]; BatchName: Code[10]; ErrorMsg: Text): Text
    begin
        exit(StrSubstNo('%1/%2 : %3', TemplateName, BatchName, ErrorMsg));
    end;
    //SRBC-509 End
}