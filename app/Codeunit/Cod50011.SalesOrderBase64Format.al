/// <summary>
/// Codeunit ProcessReport (ID 50011).
/// </summary>
//SRBC-358 - SY - 27052025 - Did changes in procedure - GetOPSBalanceDueReportPDFInBase64Format, ConvertPDFReportInBase64Fromat
codeunit 50011 ProcessReport
{
    Access = Public;
    // A public function which always returns the string 'Pong'
    // procedure Ping(): Text
    // begin
    //     exit('Pong');
    // end;

    procedure GetSalesOrderReportPDF(DocNo: Code[20]; RepID: Integer) ReportBase64: Text
    var
        SalesHeader: Record "Sales Header";
        JSONManagement: Codeunit "JSON Management";
        SalesDocumentType: enum "Sales Document Type";
        ValueText: Text;
        DocumentNo: Code[20];
        ReportID: Integer;
    begin
        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange("No.", DocNo);
        if SalesHeader.FindFirst() then;
        ReportBase64 := GetSalesReportBase64(SalesHeader, DocNo, RepID);
    end;

    // Function to generate the sales report in base64 format.
    // It takes as input the sales header record, document type, document number, and report ID.
    // It returns the report in base64 format.
    local procedure GetSalesReportBase64(
        var SalesHeader: Record "Sales Header";
        var DocumentNo: Code[20];
        var ReportID: Integer) Base64Text: Text;
    var
        Base64: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        InStream: InStream;
        OutStream: OutStream;
        JsonObject: JsonObject;
    begin
        // Prepare the recordset based on the given document number and type
        SalesHeader.Reset();
        SalesHeader.SetRange("Document Type", SalesHeader."Document Type"::Order);
        SalesHeader.SetRange("No.", DocumentNo);
        //SalesHeader.SetRange("Document Type", SalesDocumentType);

        // If no matching record is found, throw an error
        if not SalesHeader.FindLast() then
            Error('Sales Header %1 not found.', DocumentNo);

        // Generate the report and save it in a temporary blob
        TempBlob.CreateOutStream(OutStream);
        Report.SaveAs(ReportID, '', ReportFormat::Pdf, OutStream, GetRecRef(SalesHeader));

        // Read the blob into a stream
        TempBlob.CreateInStream(InStream, TextEncoding::WINDOWS);

        // Convert the stream to base64
        Base64Text := Base64.ToBase64(InStream);

        // Store the base64 string into a JSON object
        JsonObject.Add('Base64Pdf', Base64Text);
        JsonObject.WriteTo(Base64Text);

        // Return the base64 string
        exit(Base64Text);
    end;

    // This function returns a record reference from a variant.
    // The variant can be either a record or a record reference.
    local procedure GetRecRef(RecVariant: Variant) RecRef: RecordRef
    begin
        if RecVariant.IsRecordRef() then
            exit(RecVariant);
        if RecVariant.IsRecord() then
            RecRef.GetTable(RecVariant);
    end;

    //Report - Discount Details
    procedure GetDiscountDetailReportPDF(EntryNo: Integer) FormatReportBase64Json: Text
    var
        CustLedgEntry: Record "Cust. Ledger Entry";
        RepID: Integer;
        ReturnValue_lVar: JsonObject;
        ErrorMsg: Text;
        FormatReportBase64: Text;
        SuccessError_lVar: Option Success,Error;
        JsonObject: JsonObject;
        JsonToken: JsonToken;
        Base64Text: array[2] of Text;
    begin
        FormatReportBase64 := '';
        ErrorMsg := '';
        Clear(CustLedgEntry);
        Clear(ReturnValue_lVar);

        RepID := 50003;
        CustLedgEntry.Reset();
        CustLedgEntry.SetRange("Entry No.", EntryNo);
        if CustLedgEntry.FindFirst() then begin
            if CustLedgEntry."Transaction Type" <> CustLedgEntry."Transaction Type"::Discount then begin
                ErrorMsg := 'Report Discount Details can not be run for the transaction type ' + Format(CustLedgEntry."Transaction Type");
                InsertCustLedReportLogEntry(ErrorMsg, 50003, CustLedgEntry."Entry No.", SuccessError_lVar::Error);
                ReturnValue_lVar.Add('Base64Format', FormatReportBase64);
                ReturnValue_lVar.Add('Error', ErrorMsg);
                ReturnValue_lVar.WriteTo(FormatReportBase64Json);
                exit(FormatReportBase64Json)
            end else begin
                FormatReportBase64 := GetCustLedEntryBase64(CustLedgEntry, EntryNo, RepID);
                if FormatReportBase64 <> '' then begin
                    JsonObject.ReadFrom(FormatReportBase64);
                    if JsonObject.Get('Base64PdfReportFormat', JsonToken) then begin
                        JsonToken.WriteTo(Base64Text[1]);
                        Base64Text[2] := DelChr(Base64Text[1], '=', '"');
                    end;
                    ReturnValue_lVar.Add('Base64Format', Base64Text[2]);
                    ReturnValue_lVar.Add('Error', ErrorMsg);
                    ReturnValue_lVar.WriteTo(FormatReportBase64Json);
                end;
            end;
        end else begin
            ErrorMsg := 'Report does not exist for this Ledger Entry # %1 ' + Format(EntryNo);
            InsertCustLedReportLogEntry(ErrorMsg, 50003, CustLedgEntry."Entry No.", SuccessError_lVar::Error);
            ReturnValue_lVar.Add('Base64Format', FormatReportBase64);
            ReturnValue_lVar.Add('Error', ErrorMsg);
            ReturnValue_lVar.WriteTo(FormatReportBase64Json);
            exit(FormatReportBase64Json);
        end;

    end;

    //Print Charge Detail
    procedure GetPrintChargeReportPDF(EntryNo: Integer) FormatReportBase64Json: Text
    var
        CustLedgEntry: Record "Cust. Ledger Entry";
        RepID: Integer;
        ReturnValue_lVar: JsonObject;
        ErrorMsg: Text;
        FormatReportBase64: Text;
        SuccessError_lVar: Option Success,Error;
        JsonObject: JsonObject;
        JsonToken: JsonToken;
        Base64Text: array[2] of Text;
    begin
        ErrorMsg := '';
        FormatReportBase64 := '';

        RepID := 50004;
        CustLedgEntry.Reset();
        CustLedgEntry.SetRange("Entry No.", EntryNo);
        if CustLedgEntry.FindFirst() then begin
            if CustLedgEntry."Transaction Type" <> CustLedgEntry."Transaction Type"::Charge then begin
                ErrorMsg := 'Report Print Charge Details can not be run for the transaction type ' + Format(CustLedgEntry."Transaction Type");
                InsertCustLedReportLogEntry(ErrorMsg, 50004, CustLedgEntry."Entry No.", SuccessError_lVar::Error);
                ReturnValue_lVar.Add('Base64Format', FormatReportBase64);
                ReturnValue_lVar.Add('Error', ErrorMsg);
                ReturnValue_lVar.WriteTo(FormatReportBase64Json);
                exit(FormatReportBase64Json)
            end else begin
                FormatReportBase64 := GetCustLedEntryBase64(CustLedgEntry, EntryNo, RepID);
                if FormatReportBase64 <> '' then begin
                    JsonObject.ReadFrom(FormatReportBase64);
                    if JsonObject.Get('Base64PdfReportFormat', JsonToken) then begin
                        JsonToken.WriteTo(Base64Text[1]);
                        Base64Text[2] := DelChr(Base64Text[1], '=', '"');
                    end;
                    ReturnValue_lVar.Add('Base64Format', Base64Text[2]);
                    ReturnValue_lVar.Add('Error', ErrorMsg);
                    ReturnValue_lVar.WriteTo(FormatReportBase64Json);
                    exit(FormatReportBase64Json)
                end;
            end;
        end else begin
            ErrorMsg := 'Report does not exist for this Ledger Entry # %1 ' + Format(EntryNo);
            InsertCustLedReportLogEntry(ErrorMsg, 50004, CustLedgEntry."Entry No.", SuccessError_lVar::Error);
            ReturnValue_lVar.Add('Base64Format', FormatReportBase64);
            ReturnValue_lVar.Add('Error', ErrorMsg);
            ReturnValue_lVar.WriteTo(FormatReportBase64Json);
            exit(FormatReportBase64Json);
        end;
    end;

    //Payment Receipt
    procedure GetPaymentReceiptReportPDF(EntryNo: Integer) PaymentReceiptFormatReportBase64Json: Text
    var
        CustLedgEntry: Record "Cust. Ledger Entry";
        RepID: Integer;
        response: HttpResponseMessage;
        PaymentReceiptFormatReportBase64: Text;
        ReturnValue_lVar: JsonObject;
        ErrorMsg: Text;
        SuccessError_lVar: Option Success,Error;
        JsonObject: JsonObject;
        JsonToken: JsonToken;
        Base64Text: array[2] of Text;
    begin
        PaymentReceiptFormatReportBase64 := '';
        ErrorMsg := '';
        Clear(JsonObject);
        Clear(JsonToken);
        Base64Text[1] := '';
        Base64Text[2] := '';

        RepID := 50005;
        CustLedgEntry.Reset();
        CustLedgEntry.SetRange("Entry No.", EntryNo);
        if CustLedgEntry.FindFirst() then begin
            if (CustLedgEntry."Document Type" <> CustLedgEntry."Document Type"::Payment) then begin
                ErrorMsg := 'Report Payment Receipt can not be run for the document type ' + Format(CustLedgEntry."Document Type");
                InsertCustLedReportLogEntry(ErrorMsg, 50005, CustLedgEntry."Entry No.", SuccessError_lVar::Error);
                ReturnValue_lVar.Add('Base64Format', PaymentReceiptFormatReportBase64);
                ReturnValue_lVar.Add('Error', ErrorMsg);
                ReturnValue_lVar.WriteTo(PaymentReceiptFormatReportBase64Json);
                exit(PaymentReceiptFormatReportBase64Json);
            end else begin
                if CustLedgEntry."Transaction Type" <> CustLedgEntry."Transaction Type"::Payment then begin
                    ErrorMsg := 'Report Payment Receipt can not be run for the transaction type ' + Format(CustLedgEntry."Transaction Type");
                    InsertCustLedReportLogEntry(ErrorMsg, 50005, CustLedgEntry."Entry No.", SuccessError_lVar::Error);
                    ReturnValue_lVar.Add('Base64Format', PaymentReceiptFormatReportBase64);
                    ReturnValue_lVar.Add('Error', ErrorMsg);
                    ReturnValue_lVar.WriteTo(PaymentReceiptFormatReportBase64Json);
                    exit(PaymentReceiptFormatReportBase64Json);
                end;
            end;
            PaymentReceiptFormatReportBase64 := GetCustLedEntryBase64(CustLedgEntry, EntryNo, RepID);
            if PaymentReceiptFormatReportBase64 <> '' then begin
                JsonObject.ReadFrom(PaymentReceiptFormatReportBase64);
                if JsonObject.Get('Base64PdfReportFormat', JsonToken) then begin
                    JsonToken.WriteTo(Base64Text[1]);
                    Base64Text[2] := DelChr(Base64Text[1], '=', '"');
                end;
                ReturnValue_lVar.Add('Base64Format', Base64Text[2]);
                ReturnValue_lVar.Add('Error', ErrorMsg);
                ReturnValue_lVar.WriteTo(PaymentReceiptFormatReportBase64Json);
                exit(PaymentReceiptFormatReportBase64Json);
            end;
        end else begin
            ErrorMsg := 'Report does not exist for this Ledger Entry # ' + Format(EntryNo);
            InsertCustLedReportLogEntry(ErrorMsg, 50005, CustLedgEntry."Entry No.", SuccessError_lVar::Error);
            ReturnValue_lVar.Add('Base64Format', PaymentReceiptFormatReportBase64);
            ReturnValue_lVar.Add('Error', ErrorMsg);
            ReturnValue_lVar.WriteTo(PaymentReceiptFormatReportBase64Json);
            exit(PaymentReceiptFormatReportBase64Json);
        end;

    end;

    procedure GetReturnedPaymentNoticeReportPDF(EntryNo: Integer; user_id: Code[100]) PaymentReceiptFormatReportBase64_Json: Text
    var
        CustLedgEntry_lRec: Record "Cust. Ledger Entry";
        CustomerLedgEntry_lRec: Record "Cust. Ledger Entry";
        RepID: Integer;
        LedgerReportEntryLog_lRec: Record "Ledger Report Log Entry";
        ReturnValue_JObject: JsonObject;
        JsonObject: JsonObject;
        JsonToken: JsonToken;
        Base64Text: array[2] of Text;
        ErrorMsg: Text;
        PaymentReceiptFormatReportBase64: Text;
    begin
        Clear(Base64Text[2]);
        Clear(Base64Text[1]);
        Clear(JsonObject);
        Clear(JsonToken);
        Clear(ErrorMsg);
        Clear(PaymentReceiptFormatReportBase64);

        RepID := 50006;
        CustLedgEntry_lRec.Reset();
        CustLedgEntry_lRec.SetRange("Entry No.", EntryNo);
        if CustLedgEntry_lRec.FindFirst() then begin
            if (CustLedgEntry_lRec."Document Type" = CustLedgEntry_lRec."Document Type"::" ") or (CustLedgEntry_lRec."Document Type" = CustLedgEntry_lRec."Document Type"::"Credit Memo") or (CustLedgEntry_lRec."Document Type" = CustLedgEntry_lRec."Document Type"::"Finance Charge Memo") or (CustLedgEntry_lRec."Document Type" = CustLedgEntry_lRec."Document Type"::Invoice) or (CustLedgEntry_lRec."Document Type" = CustLedgEntry_lRec."Document Type"::Reminder) then begin
                ErrorMsg := ' Document type must be Payment or Refund for this Report';
                InsertLedgerReportLogEntry(ErrorMsg, RepID, EntryNo);
                ReturnValue_JObject.Add('Base64Format', PaymentReceiptFormatReportBase64);
                ReturnValue_JObject.Add('Error', ErrorMsg);
                ReturnValue_JObject.WriteTo(PaymentReceiptFormatReportBase64_Json);
                exit(PaymentReceiptFormatReportBase64_Json);
            end;

            if CustLedgEntry_lRec."Document Type" <> CustLedgEntry_lRec."Document Type"::Refund then begin
                CustomerLedgEntry_lRec.Reset();
                CustomerLedgEntry_lRec.SetRange("Entry No.", CustLedgEntry_lRec."Entry No.");
                CustomerLedgEntry_lRec.SetRange("Document Type", CustLedgEntry_lRec."Document Type"::Payment);
                CustomerLedgEntry_lRec.SetRange(Reversed, true);
                CustomerLedgEntry_lRec.SetFilter("Reversed Entry No.", '<>%1', 0);
                if not CustomerLedgEntry_lRec.FindFirst() then begin
                    ErrorMsg := 'Report does not exist for this Ledger Entry # ' + Format(EntryNo);
                    InsertLedgerReportLogEntry(ErrorMsg, RepID, EntryNo);
                    ReturnValue_JObject.Add('Base64Format', PaymentReceiptFormatReportBase64);
                    ReturnValue_JObject.Add('Error', ErrorMsg);
                    ReturnValue_JObject.WriteTo(PaymentReceiptFormatReportBase64_Json);
                    exit(PaymentReceiptFormatReportBase64_Json);
                end;
            end;
        end else begin
            ErrorMsg := 'Report does not exist for this Ledger Entry # ' + Format(EntryNo);
            InsertLedgerReportLogEntry(ErrorMsg, RepID, EntryNo);
            ReturnValue_JObject.Add('Base64Format', PaymentReceiptFormatReportBase64);
            ReturnValue_JObject.Add('Error', ErrorMsg);
            ReturnValue_JObject.WriteTo(PaymentReceiptFormatReportBase64_Json);
            exit(PaymentReceiptFormatReportBase64_Json);
        end;
        PaymentReceiptFormatReportBase64 := GetCustLedEntryReturnPaymentNoticeBase64(CustLedgEntry_lRec, EntryNo, RepID, user_id);
        InsertLedgerReportLogEntry(PaymentReceiptFormatReportBase64, RepID, EntryNo);

        JsonObject.ReadFrom(PaymentReceiptFormatReportBase64);
        if JsonObject.Get('Base64PdfReportFormat', JsonToken) then begin
            JsonToken.WriteTo(Base64Text[1]);
            Base64Text[2] := DelChr(Base64Text[1], '=', '"');
        end;
        ReturnValue_JObject.Add('Base64Format', Base64Text[2]);
        ReturnValue_JObject.Add('Error', ErrorMsg);
        ReturnValue_JObject.WriteTo(PaymentReceiptFormatReportBase64_Json);
        exit(PaymentReceiptFormatReportBase64_Json);
    end;

    //ReturnPaymentNotice - Start
    procedure GetCustLedEntryReturnPaymentNoticeBase64(var CustLedgerEntry: Record "Cust. Ledger Entry"; var EntryNum: Integer; var ReportID: Integer; var CRMUserID_gVar: code[100]) FormatBase64Text: Text;
    var
        Base64: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        InStream: InStream;
        OutStream: OutStream;
        JsonObject: JsonObject;
        CustomerLedgerEntries: Record "Cust. Ledger Entry";
        ReturnPaymentNoticeReport: Report "Return Payment Notice";
    begin
        CustomerLedgerEntries.Reset();
        CustomerLedgerEntries.SetRange("Entry No.", EntryNum);
        if CustomerLedgerEntries.FindFirst() then begin
            TempBlob.CreateOutStream(OutStream);
            ReturnPaymentNoticeReport.SetTableView(CustomerLedgerEntries);
            ReturnPaymentNoticeReport.UseRequestPage(false);
            ReturnPaymentNoticeReport.GetCRMUserID(CRMUserID_gVar);
            ReturnPaymentNoticeReport.SaveAs('', ReportFormat::Pdf, OutStream, GetRecRef(CustLedgerEntry));
            TempBlob.CreateInStream(InStream, TextEncoding::WINDOWS);
            FormatBase64Text := Base64.ToBase64(InStream);
            JsonObject.Add('Base64PdfReportFormat', FormatBase64Text);
            JsonObject.WriteTo(FormatBase64Text);
            exit(FormatBase64Text);
        end else
            FormatBase64Text := 'There is no entry within this entry no. ' + Format(EntryNum);// + ' and Document Type must be Payment or Refund for this report.';
    end;

    procedure GetCustLedEntryBase64(var CustLedgerEntry: Record "Cust. Ledger Entry"; var EntryNum: Integer; var ReportID: Integer) FormatBase64Text: Text;
    var
        Base64: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        InStream: InStream;
        OutStream: OutStream;
        JsonObject: JsonObject;
        CustomerLedgerEntries: Record "Cust. Ledger Entry";
        SuccessError_lVar: Option Success,Error;
    begin
        CustomerLedgerEntries.Reset();
        CustomerLedgerEntries.SetRange("Entry No.", EntryNum);
        if CustomerLedgerEntries.FindFirst() then begin
            TempBlob.CreateOutStream(OutStream);
            Report.SaveAs(ReportID, '', ReportFormat::Pdf, OutStream, GetRecRef(CustLedgerEntry));
            TempBlob.CreateInStream(InStream, TextEncoding::WINDOWS);
            FormatBase64Text := Base64.ToBase64(InStream);
            JsonObject.Add('Base64PdfReportFormat', FormatBase64Text);
            JsonObject.WriteTo(FormatBase64Text);
            //InsertCustLedReportLogEntry(FormatBase64Text, ReportID, EntryNum);
            InsertCustLedReportLogEntry(FormatBase64Text, ReportID, EntryNum, SuccessError_lVar::Success);
            exit(FormatBase64Text);
        end;
    end;

    local procedure InsertCustLedReportLogEntry(LastError: Text; ReportID: Integer; EntryNo: Integer; SuccessError_lVar: Option Success,Error)
    var
        LedgerReportEntryLog_lRec: Record "Ledger Report Log Entry";
    begin
        if SuccessError_lVar = SuccessError_lVar::Error then begin
            LedgerReportEntryLog_lRec.Init();
            LedgerReportEntryLog_lRec."Object ID" := ReportID;
            LedgerReportEntryLog_lRec.UserID := UserId;
            LedgerReportEntryLog_lRec.Status := SuccessError_lVar;
            LedgerReportEntryLog_lRec.Error := LastError;
            LedgerReportEntryLog_lRec.Status := SuccessError_lVar::Error;
            LedgerReportEntryLog_lRec.Insert(true);
        end else begin
            if SuccessError_lVar = SuccessError_lVar::Success then begin
                LedgerReportEntryLog_lRec.Init();
                LedgerReportEntryLog_lRec."Object ID" := ReportID;
                LedgerReportEntryLog_lRec.UserID := UserId;
                LedgerReportEntryLog_lRec.Status := SuccessError_lVar;
                LedgerReportEntryLog_lRec.Status := SuccessError_lVar::Success;
                LedgerReportEntryLog_lRec.Description := 'Report generated successfully within Ledger entry # ' + Format(EntryNo);
                LedgerReportEntryLog_lRec.Insert(true);
            end;
        end;
    end;

    local procedure InsertLedgerReportLogEntry(LastError: Text; ReportID: Integer; EntryNo: Integer)
    var
        LedgerReportEntryLog_lRec: Record "Ledger Report Log Entry";
        CopyMessage_lVar: Text;
        SuccessError_lVar: Option Success,Error;
    begin
        CopyMessage_lVar := '';
        CopyMessage_lVar := CopyStr(LastError, 1, 18);
        if CopyMessage_lVar = 'Document type must' then begin
            SuccessError_lVar := SuccessError_lVar::Error;
            LedgerReportEntryLog_lRec.Init();
            LedgerReportEntryLog_lRec."Object ID" := ReportID;
            LedgerReportEntryLog_lRec.UserID := UserId;
            LedgerReportEntryLog_lRec.Status := SuccessError_lVar;
            if ReportID = 50005 then
                LedgerReportEntryLog_lRec.Error := 'Document type must be Payment for this Ledger entry # ' + Format(EntryNo)
            else
                LedgerReportEntryLog_lRec.Error := 'Document type must be Payment or Refund for this Ledger entry # ' + Format(EntryNo);

            LedgerReportEntryLog_lRec.Insert(true);
            exit;
        end;

        if CopyMessage_lVar = 'Report does not exist' then begin
            SuccessError_lVar := SuccessError_lVar::Error;
            LedgerReportEntryLog_lRec.Init();
            LedgerReportEntryLog_lRec."Object ID" := ReportID;
            LedgerReportEntryLog_lRec.UserID := UserId;
            LedgerReportEntryLog_lRec.Status := SuccessError_lVar;
            LedgerReportEntryLog_lRec.Error := 'Report does not exist for this Ledger Entry # ' + Format(EntryNo);
            LedgerReportEntryLog_lRec.Insert(true);
            exit;
        end;

        LedgerReportEntryLog_lRec.Init();
        LedgerReportEntryLog_lRec."Object ID" := ReportID;
        LedgerReportEntryLog_lRec.UserID := UserId;
        LedgerReportEntryLog_lRec.Status := LedgerReportEntryLog_lRec.Status::Success;
        LedgerReportEntryLog_lRec.Description := 'Report generated successfully within Ledger entry # ' + Format(EntryNo);
        LedgerReportEntryLog_lRec.Insert(true);
    end;

    procedure GetOPSBalanceDueReportPDFInBase64Format(AgreementID: Guid; UserName: Text[100]) FormatReportBase64: Text
    var
        CustLedgEntry_lRec: Record "Cust. Ledger Entry";
        RepID: Integer;
        LedgerReportEntryLog_lRec: Record "Ledger Report Log Entry";
        Customer_lRec: Record Customer;
        Status: Option Success,Error;
        Agreement_lRec: Record Agreements;//SRBC-358
    begin
        //SRBC-358 Start 
        if Agreement_lRec.get(AgreementID) then begin
            if Agreement_lRec.MoveoutTerminate then
                RepID := 50024
            else
                RepId := 50018;
        end;
        //SRBC-358 End
        CustLedgEntry_lRec.Reset();
        CustLedgEntry_lRec.SetRange("Agreement ID", AgreementID);
        if CustLedgEntry_lRec.FindFirst() then begin
            if Customer_lRec.Get(CustLedgEntry_lRec."Customer No.") then begin
                FormatReportBase64 := ConvertPDFReportInBase64Fromat(CustLedgEntry_lRec, RepID, UserName);
                InsertLedgerReportLogEntry(AgreementID, RepID, Status::Error, 'Report generated successfully within Agreement ID # ' + AgreementID);
            end else begin
                FormatReportBase64 := 'Customer does not exist within Agreement ID # ' + AgreementID;
                InsertLedgerReportLogEntry(AgreementID, RepID, Status::Error, 'Customer does not exit within Agreement ID # ' + AgreementID);
            end;
        end else begin
            FormatReportBase64 := 'Agreement ID does not exist';
            InsertLedgerReportLogEntry(AgreementID, RepID, Status::Error, 'Agreements does not exist within Agreement ID # ' + AgreementID);
        end;
    end;

    procedure InsertLedgerReportLogEntry(AgreementID: Guid; ReportID: Integer; Status: Option Success,Error; Error: Text[100])
    var
        LedgerReportEntryLog_lRec: Record "Ledger Report Log Entry";
    begin
        LedgerReportEntryLog_lRec.Init();
        LedgerReportEntryLog_lRec."Agreement ID" := AgreementID;
        LedgerReportEntryLog_lRec."Object ID" := ReportID;
        LedgerReportEntryLog_lRec.UserID := UserId;
        LedgerReportEntryLog_lRec.Status := Status;
        LedgerReportEntryLog_lRec.Error := Error;
        LedgerReportEntryLog_lRec.Insert(true);
    end;

    procedure ConvertPDFReportInBase64Fromat(CustLedgEntry: Record "Cust. Ledger Entry"; var ReportID: Integer; CRMUserID: Text) FormatBase64Text: Text;
    var
        Base64: Codeunit "Base64 Convert";
        TempBlob: Codeunit "Temp Blob";
        InStream: InStream;
        OutStream: OutStream;
        JsonObject: JsonObject;
        CustomerLedgerEntries: Record "Cust. Ledger Entry";
        MoveOutStatement_lRep: Report "OPS-Balance Due";
        MoveOutTerminate_lRep: Report "Move Out Terminate 2"; //SRBC-358
        Integer_lRec: Record Integer; //SRBC-358
    begin
        CustomerLedgerEntries.Reset();
        CustomerLedgerEntries.SetRange("Agreement ID", CustLedgEntry."Agreement ID");
        if CustomerLedgerEntries.FindFirst() then begin
            //SRBC-358 Start
            TempBlob.CreateOutStream(OutStream);
            case ReportID of
                50018:
                    begin
                        MoveOutStatement_lRep.SetTableView(CustomerLedgerEntries);
                        MoveOutStatement_lRep.UseRequestPage(false);
                        MoveOutStatement_lRep.GetCRMUserID(CRMUserID);
                        MoveOutStatement_lRep.SaveAs('', ReportFormat::Pdf, OutStream, GetRecRef(CustomerLedgerEntries));
                    end;
                50024:
                    begin
                        Integer_lRec.SetFilter(Number, '%1', 1);
                        MoveOutTerminate_lRep.SetTableView(Integer_lRec);
                        MoveOutTerminate_lRep.UseRequestPage(false);
                        MoveOutTerminate_lRep.GetCRMUserID(CRMUserID);
                        MoveOutTerminate_lRep.GetAgreementID(CustLedgEntry."Agreement ID");
                        MoveOutTerminate_lRep.SaveAs('', ReportFormat::Pdf, OutStream, GetRecRef(Integer_lRec));
                    end;
            end;
            //SRBC-358 End
            TempBlob.CreateInStream(InStream, TextEncoding::WINDOWS);
            FormatBase64Text := Base64.ToBase64(InStream);
            JsonObject.Add('Base64PdfReportFormat', FormatBase64Text);
            JsonObject.WriteTo(FormatBase64Text);
            exit(FormatBase64Text);
        end;

        // CustomerLedgerEntries.Reset();
        // CustomerLedgerEntries.SetRange("Customer No.", CustomerNo);
        // if CustomerLedgerEntries.FindSet() then
        //     repeat
        //     until CustomerLedgerEntries.Next() = 0;
        // //Pending work on it.
        // TempBlob.CreateOutStream(OutStream);
        // Report.SaveAs(ReportID, '', ReportFormat::Pdf, OutStream, GetRecRef(CustomerLedgerEntries));
        // TempBlob.CreateInStream(InStream, TextEncoding::WINDOWS);
        // FormatBase64Text := Base64.ToBase64(InStream);
        // JsonObject.Add('Base64PdfReportFormat', FormatBase64Text);
        // JsonObject.WriteTo(FormatBase64Text);
    end;
}