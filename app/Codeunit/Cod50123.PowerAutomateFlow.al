//SRBC-448 - NT&LB - 07112025 - Created this CU to make PowerAutomate API POST.
//SRBC-412 - SY - 09042026 - In procedure-PowerAutomateFlow Updated field-"Procedure Name" in API Log Details
//SRBC-538 - NU - 05102026 - Create procedure InsertPowerAutomateProcessLog and CallPowerAutomateProcessAPI to run the CRM flow  after bulk posting
codeunit 50123 "Power Automate Flow"
{
    procedure GenerateAccessToken(): Text
    var
        HttpClient: HttpClient;
        HttpContent: HttpContent;
        HttpHeaders: HttpHeaders;
        HttpResponse: HttpResponseMessage;
        ResponseText: Text;
        TokenUrl: Text;
        TokenBody: Text;
        JsonObject: JsonObject;
        AccessJsonToken: JsonToken;
        AccessToken: Text;
        SalonRepublicSetup: Record "Salon Republic Setup";
    begin
        if SalonRepublicSetup.Get() then begin
            TokenUrl := SalonRepublicSetup."Power Automate Token URL";

            TokenBody :=
           'grant_type=' + SalonRepublicSetup."Grant Type" +
           '&client_id=' + SalonRepublicSetup."Client ID" +
           '&client_secret=' + SalonRepublicSetup."Client Secret" +
           '&scope=' + SalonRepublicSetup.Scope;

            HttpContent.WriteFrom(TokenBody);
            HttpContent.GetHeaders(HttpHeaders);
            HttpHeaders.Clear();
            HttpHeaders.Add('Content-Type', (SalonRepublicSetup."Content-Type"));

            if not HttpClient.Post(TokenUrl, HttpContent, HttpResponse) then
                exit;
            if not HttpResponse.IsSuccessStatusCode then
                exit;
            HttpResponse.Content.ReadAs(ResponseText);

            if not JsonObject.ReadFrom(ResponseText) then
                exit;

            if JsonObject.Get('access_token', AccessJsonToken) then begin
                AccessToken := AccessJsonToken.AsValue().AsText();
                exit(AccessToken);
            end;
        end;
    end;

    procedure PowerAutomateFlow(CLEEntryNo: Integer)
    var
        HttpClient: HttpClient;
        HttpContent: HttpContent;
        HttpResponse: HttpResponseMessage;
        JsonText: Text;
        Url: Text;
        AccessToken: Text;
        SalonRepublicSetup: Record "Salon Republic Setup";
        APILogDetails: Record "API Log Details";
        EnvironmentInformation: Codeunit "Environment Information";
    begin
        AccessToken := GenerateAccessToken();
        if SalonRepublicSetup.Get() then begin
            Url := SalonRepublicSetup."Power Automate URL";
            HttpClient.DefaultRequestHeaders.Clear();
            HttpClient.DefaultRequestHeaders.Add('Authorization', 'Bearer ' + AccessToken);
            HttpContent.WriteFrom('');
            if HttpClient.Post(Url, HttpContent, HttpResponse) then begin
                HttpResponse.Content.ReadAs(JsonText);
                APILogDetails.Init();
                APILogDetails."Entry No." := 0;
                APILogDetails."CLE Entry No." := CLEEntryNo;
                APILogDetails.Validate(Time_stamp, CurrentDateTime);
                APILogDetails.Validate("User Agent", UserId);
                APILogDetails.Validate(Environment, EnvironmentInformation.GetEnvironmentName());
                APILogDetails."HTTP Method" := APILogDetails."HTTP Method"::POST;
                APILogDetails."Response Status" := HttpResponse.HttpStatusCode;
                APILogDetails."Response Message" := JsonText;
                APILogDetails."Procedure Name" := 'PowerAutomateFlow';//SRBC-412
                APILogDetails.Insert(true);
            end;
        end;
    end;
    //SRBC-538 Start
    procedure CallPowerAutomateProcessAPI(ProcessCompleted: Boolean; ProcessingDate: DateTime)
    var
        HttpClient: HttpClient;
        HttpRequest: HttpRequestMessage;
        HttpResponse: HttpResponseMessage;
        HttpContent: HttpContent;
        ContentHeaders: HttpHeaders;
        JsonPayload: JsonObject;
        ResponseText: Text;
        ProcessingDateText: Text;
        SalonSetup: Record "Salon Republic Setup";
        PayloadText: Text;
        LastErrorText: Text;
        FailureText: Text;
    begin
        if not SalonSetup.Get() then
            exit;

        if SalonSetup."Power Automate URL" = '' then
            exit;
        ProcessingDateText := Format(ProcessingDate, 0, '<Year4>-<Month,2>-<Day,2>T<Hours24,2>:<Minutes,2>:<Seconds,2>Z');
        JsonPayload.Add('processcompleted', ProcessCompleted);
        JsonPayload.Add('processingdate', ProcessingDateText);
        JsonPayload.WriteTo(PayloadText);
        HttpContent.WriteFrom(PayloadText);
        HttpContent.GetHeaders(ContentHeaders);
        ContentHeaders.Clear();
        if SalonSetup."Content-Type" <> '' then
            ContentHeaders.Add('Content-Type', SalonSetup."Content-Type")
        else
            exit;
        HttpRequest.Method := 'POST';
        HttpRequest.SetRequestUri(SalonSetup."Power Automate URL");
        HttpRequest.Content := HttpContent;

        // Request could not be sent: store GetLastErrorText and continue
        //Add else condition
        if HttpClient.Send(HttpRequest, HttpResponse) then begin
            HttpResponse.Content.ReadAs(ResponseText);
            if HttpResponse.IsSuccessStatusCode() then begin
                // 200/202/204: log and continue
                if ResponseText = '' then
                    ResponseText := StrSubstNo('CRM notification sent successfully. HTTP Status Code: %1, Reason: %2', HttpResponse.HttpStatusCode(), HttpResponse.ReasonPhrase())
                else
                    ResponseText := StrSubstNo('CRM notification sent successfully. HTTP Status Code: %1, Response: %2', HttpResponse.HttpStatusCode(), ResponseText);
                InsertPowerAutomateProcessLog(HttpResponse.HttpStatusCode(), ResponseText);
            end else
                // 400/401/403/500/503: store the failure details and continue
                InsertPowerAutomateProcessLog(HttpResponse.HttpStatusCode(), StrSubstNo('Power Automate API request failed. HTTP Status Code: %1, Reason: %2, Response: %3', HttpResponse.HttpStatusCode(), HttpResponse.ReasonPhrase(), ResponseText));
        end else begin
            // Request could not be sent: store GetLastErrorText and continue
            LastErrorText := GetLastErrorText();
            if LastErrorText = '' then
                LastErrorText := 'Unable to send request to Power Automate.';
            InsertPowerAutomateProcessLog(0, LastErrorText);
        end;
    end;

    local procedure InsertPowerAutomateProcessLog(StatusCode: Integer; ResponseMessage: Text)
    var
        APILogDetails: Record "API Log Details";
        EnvironmentInformation: Codeunit "Environment Information";
    begin
        APILogDetails.Init();
        APILogDetails."Entry No." := 0;
        APILogDetails.Validate(Time_stamp, CurrentDateTime());
        APILogDetails.Validate("User Agent", UserId());
        APILogDetails.Validate(Environment, EnvironmentInformation.GetEnvironmentName());
        APILogDetails."HTTP Method" := APILogDetails."HTTP Method"::POST;
        APILogDetails."Response Status" := StatusCode;
        // APILogDetails."Response Message" := CopyStr(ResponseMessage, 1, MaxStrLen(APILogDetails."Response Message")); //SRBC-538 22102026
        APILogDetails."Returnvalue Description" := CopyStr(ResponseMessage, 1, MaxStrLen(APILogDetails."Response Message")); //SRBC-538
        APILogDetails."Procedure Name" := 'CallPowerAutomateProcessAPI';
        APILogDetails.Insert(true);
    end;
    //SRBC-538 End

}



