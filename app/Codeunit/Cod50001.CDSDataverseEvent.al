/// <summary>
/// Codeunit CDS Dataverse Event (ID 50001).
/// </summary>
//SRBC-210 - Added New Field Sr_Description.
//         - Flow Sr_Description same as Standard Description field.
//         - replaces description with sr_description in integration mappings
//SRBC-266 - 10012025 - SY - Payment plan
//SRBC-349 - 20250530 - NU - Did settings Changes Related to sr_autoepayments , agreements etc
//SRBC-349 - NU - 20260627 - Changed Table Mappings for Epay Schedule Table Payor and Licenseid fields
//SRBC-380 - SY - 11072025 - Did changs in procedure - AddPaymentsSRBCMapping added field - "Studio Modification Deposit"
//SRBC-406 - SY - 07082025 - Did changes in procedure - AddPaymentsSRBCMapping added field - sr_paidontext
//SRBC-405 - SY - 20082025 - Did changes in procedure - AddAgreementScheduleMapping
//SRBC-409 - 20250826 - NU - Added a new field mapping in local procedure AddPaymentPlanMapping. (CRM --> BC)
//                         - if sr_typeofpaymentplan::E-Payment then only created E-Pay Schedules from Agreement Payment Plan.
//SRBC-421 - 03092025 - SY - Did changes in procedure - AddAutoChargeRecurringChargeMapping mapped fields - Due Day, Week Day, Month Day, Month Name.
//                         - Did changes in procedure - AddEpaymentScheduleMapping mapped field - Week Day, Month Day, Month Name & for fields -"Auto Epayment CRM ID", "License ID" change direction as - Bidirectional.
//SRBC-473 - 30012026 - SY - Did changes in procedure - AddEpaymentScheduleMapping, AddACHPaymentMapping for flow data from CRM to BC in field-"Payment For"
//         - 29042026 - AM - Did changed in procedure - AddACHPaymentMapping and changed it from Payment For to Payment For ID.
//SRBC-432 - 15042026 - SY - Did changes in procedure - AddBankingAccountInfoMapping added field-sr_BCCustomerBankAccountCode, "BC Cust. Bank Account" for sync with BC field
//SRBC-493 - 09082026 - SY - Did changes on procedure - AddBankingAccountInfoMapping added fields-"Stripe Account Status", "Status Description", "Status Reason", "Stripe Finger Print ID"
//SRBC-498 - 24062026 - SY - Did changes on procedure-AddAgreementScheduleMapping mapped field SequencNo for sync data from CRM to BC & BC to CRM
//SRBC-500 - 15072026 - SY - Added event-OnBeforeTextToDate for update date field as blank in BC when the CRM passes a null value.
//SRBC-518 - 16102026 - SY - Did changes in procedure-AddAutoChargeRecurringChargeMapping added field-"Frequency of Charge"
codeunit 50001 "CDS Dataverse Event"
{
    var
        IntegrationTablePrefixTok: Label 'Dataverse', Comment = 'Product name', Locked = true;
        JobQueueEntryNameTok: Label ' %1 - %2 synchronization job.', Comment = '%1 = The Integration Table Name to synchronized (ex. CUSTOMER), %2 = CRM product name';

    //CRM Setup Default -->Enable coupling and synchronization between Dataverse and in Business Central.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CRM Setup Defaults", 'OnGetCDSTableNo', '', false, false)]
    local procedure HandleOnGetCDSTableNo(BCTableNo: Integer; var CDSTableNo: Integer; var handled: Boolean)
    begin
        if BCTableNo = DATABASE::"Salon Building" then begin
            CDSTableNo := DATABASE::"CDS sr_Building";
            handled := true;
        end;
        if BCTableNo = Database::Studio then begin
            CDSTableNo := Database::"CDS sr_Studio";
            handled := true;
        end;
        if BCTableNo = Database::"Payments SR BC" then begin
            CDSTableNo := Database::"CDS sr_payment";
            handled := true;
        end;
        if BCTableNo = Database::"Prospect Lead " then begin
            CDSTableNo := Database::"CDS Lead";
            handled := true;
        end;
        if BCTableNo = Database::"Recurring Charges" then begin
            CDSTableNo := Database::"CDS sr_autocharge";
            handled := true;
        end;
        if BCTableNo = Database::"Auto Charge" then begin
            CDSTableNo := Database::"CDS sr_autochargetype";
            handled := true;
        end;
        if BCTableNo = Database::"Cust. Ledger Entry" then begin
            CDSTableNo := Database::"CDS sr_accountledger";
            handled := true;
        end;
        if BCTableNo = Database::Agreements then begin
            CDSTableNo := Database::"CDS sr_agreement";
            handled := true;
        end;
        if BCTableNo = Database::"Agreement Schedule" then begin
            CDSTableNo := Database::"CDS sr_agreementschedule";
            handled := true;
        end;
        //SY
        if BCTableNo = Database::"Banking Account Info" then begin
            CDSTableNo := Database::"CDS sr_bankingaccountinfo";
            handled := true;
        end;
        if BCTableNo = Database::"E Payment Schedule" then begin
            CDSTableNo := Database::"CDS sr_autoepayment";
            handled := true;
        end;
        if BCTableNo = DATABASE::"ACH Payment List" then begin
            CDSTableNo := DATABASE::"CDS sr_achpayment";
            handled := true;
        end;
        if BCTableNo = DATABASE::"Agreement Payment Plan" then begin
            CDSTableNo := DATABASE::"CDS sr_AgreementPaymentPlan";
            handled := true;
        end;
    end;

    //Lookup CRM Tables--> use the table to create a page for coupling Business Central records with Microsoft Dataverse rows.
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Lookup CRM Tables", 'OnLookupCRMTables', '', false, false)]
    local procedure HandleOnLookupCRMTables(CRMTableID: Integer; NAVTableId: Integer; SavedCRMId: Guid; var CRMId: Guid; IntTableFilter: Text; var Handled: Boolean)
    begin
        if CRMTableID = Database::"CDS sr_Building" then
            Handled := LookupCDSSalonBuilding(SavedCRMId, CRMId, IntTableFilter);
        if CRMTableID = Database::"CDS sr_Studio" then
            Handled := LookupCDSStudio(SavedCRMId, CRMId, IntTableFilter);
        if CRMTableID = Database::"CDS sr_payment" then
            Handled := LookupCDSPayments(SavedCRMId, CRMId, IntTableFilter);
        if CRMTableID = Database::"CDS Lead" then
            Handled := LookupCDSProspectLead(SavedCRMId, CRMId, IntTableFilter);
        if CRMTableID = Database::"CDS sr_autocharge" then
            Handled := LookupCDSAutoCharge(SavedCRMId, CRMId, IntTableFilter);
        if CRMTableID = Database::"CDS sr_autochargetype" then
            Handled := LookupCDSAutoChargeType(SavedCRMId, CRMId, IntTableFilter);
        if CRMTableID = Database::"CDS sr_accountledger" then
            Handled := LookupCDSAccountLedger(SavedCRMId, CRMId, IntTableFilter);
        if CRMTableID = Database::"CDS sr_agreement" then
            Handled := LookupCDSAgreement(SavedCRMId, CRMId, IntTableFilter);
        if CRMTableID = Database::"CDS sr_agreementschedule" then
            Handled := LookupCDSAgreeSchedule(SavedCRMId, CRMId, IntTableFilter);
        //SY
        if CRMTableID = Database::"CDS sr_bankingaccountinfo" then
            Handled := LookupCDSBankingAccountInfo(SavedCRMId, CRMId, IntTableFilter);

        if CRMTableID = Database::"CDS sr_autoepayment" then
            Handled := LookupCDSEpaymentSchedule(SavedCRMId, CRMId, IntTableFilter);

        if CRMTableID = Database::"CDS sr_achpayment" then
            Handled := LookupCDSACHPayments(SavedCRMId, CRMId, IntTableFilter);

        if CRMTableID = Database::"CDS sr_AgreementPaymentPlan" then
            Handled := LookupCDSACHPayments(SavedCRMId, CRMId, IntTableFilter);
    end;


    local procedure LookupCDSACHPayments(SavedCRMId: Guid; var CRMId: Guid; IntTableFilter: Text): Boolean
    var
        CDSACHPayments: Record "CDS sr_achpayment";
        OriginalCDSACHPayments: Record "CDS sr_achpayment";
        OriginalCDSACHPaymentsList: page "ACH Payments Dataverse";
    begin
        if not IsNullGuid(CRMId) then begin
            if CDSACHPayments.Get(CRMId) then
                OriginalCDSACHPaymentsList.SetRecord(CDSACHPayments);
            if not IsNullGuid(SavedCRMId) then
                if OriginalCDSACHPayments.Get(SavedCRMId) then
                    OriginalCDSACHPaymentsList.SetCurrentlyCoupledCDSACHPayments(OriginalCDSACHPayments);
        end;
        CDSACHPayments.SetView(IntTableFilter);
        OriginalCDSACHPaymentsList.SetTableView(CDSACHPayments);
        OriginalCDSACHPaymentsList.LookupMode(true);
        if OriginalCDSACHPaymentsList.RunModal = ACTION::LookupOK then begin
            OriginalCDSACHPaymentsList.GetRecord(CDSACHPayments);
            CRMId := CDSACHPayments.sr_achpaymentId;
            exit(true);
        end;
        exit(false);
    end;

    //Epayment Schedule
    local procedure LookupCDSEpaymentSchedule(SavedCRMId: Guid; var CRMId: Guid; IntTableFilter: Text): Boolean
    var
        CDSCrmEpaymentSchedule: Record "CDS sr_autoepayment";
        OriginalCDSCrmEpaymentSchedule: Record "CDS sr_autoepayment";
        OriginalCDSCrmEpaymentDataverseList: page "Epayment Dataverse";
    begin
        if not IsNullGuid(CRMId) then begin
            if CDSCrmEpaymentSchedule.Get(CRMId) then
                OriginalCDSCrmEpaymentDataverseList.SetRecord(CDSCrmEpaymentSchedule);
            if not IsNullGuid(SavedCRMId) then
                if OriginalCDSCrmEpaymentSchedule.Get(SavedCRMId) then
                    OriginalCDSCrmEpaymentDataverseList.SetCurrentlyCoupledCDSEpaymentSchedule(OriginalCDSCrmEpaymentSchedule);
        end;
        CDSCrmEpaymentSchedule.SetView(IntTableFilter);
        OriginalCDSCrmEpaymentDataverseList.SetTableView(CDSCrmEpaymentSchedule);
        OriginalCDSCrmEpaymentDataverseList.LookupMode(true);
        if OriginalCDSCrmEpaymentDataverseList.RunModal = ACTION::LookupOK then begin
            OriginalCDSCrmEpaymentDataverseList.GetRecord(CDSCrmEpaymentSchedule);
            CRMId := CDSCrmEpaymentSchedule.sr_autoepaymentId;
            exit(true);
        end;
        exit(false);
    end;



    //SY
    //Banking Account Info
    local procedure LookupCDSBankingAccountInfo(SavedCRMId: Guid; var CRMId: Guid; IntTableFilter: Text): Boolean
    var
        CDSCrmBankingAccountInfo: Record "CDS sr_bankingaccountinfo";
        OriginalCDSCrmBankingAccountInfo: Record "CDS sr_bankingaccountinfo";
        OriginalCDSCrmBankingAccountInfoList: page "CDS Banking Account Info";
    begin
        if not IsNullGuid(CRMId) then begin
            if CDSCrmBankingAccountInfo.Get(CRMId) then
                OriginalCDSCrmBankingAccountInfoList.SetRecord(CDSCrmBankingAccountInfo);
            if not IsNullGuid(SavedCRMId) then
                if OriginalCDSCrmBankingAccountInfo.Get(SavedCRMId) then
                    OriginalCDSCrmBankingAccountInfoList.SetCurrentlyCoupledCDSBankingAccountInfo(OriginalCDSCrmBankingAccountInfo);
        end;
        CDSCrmBankingAccountInfo.SetView(IntTableFilter);
        OriginalCDSCrmBankingAccountInfoList.SetTableView(CDSCrmBankingAccountInfo);
        OriginalCDSCrmBankingAccountInfoList.LookupMode(true);
        if OriginalCDSCrmBankingAccountInfoList.RunModal = ACTION::LookupOK then begin
            OriginalCDSCrmBankingAccountInfoList.GetRecord(CDSCrmBankingAccountInfo);
            CRMId := CDSCrmBankingAccountInfo.sr_bankingaccountinfoId;
            exit(true);
        end;
        exit(false);
    end;

    local procedure LookupCDSSalonBuilding(SavedCRMId: Guid; var CRMId: Guid; IntTableFilter: Text): Boolean
    var
        CDSCrmSalonBuilding: Record "CDS sr_Building";
        OriginalCDSCrmSalonBuilding: Record "CDS sr_Building";
        OriginalCDSSalonCRMList: Page "CDS Salon Crm List";
    begin
        if not IsNullGuid(CRMId) then begin
            if CDSCrmSalonBuilding.Get(CRMId) then
                OriginalCDSSalonCRMList.SetRecord(CDSCrmSalonBuilding);
            if not IsNullGuid(SavedCRMId) then
                if OriginalCDSCrmSalonBuilding.Get(SavedCRMId) then
                    OriginalCDSSalonCRMList.SetCurrentlyCoupledCDSSalonBuilding(OriginalCDSCrmSalonBuilding);
        end;

        CDSCrmSalonBuilding.SetView(IntTableFilter);
        OriginalCDSSalonCRMList.SetTableView(CDSCrmSalonBuilding);
        OriginalCDSSalonCRMList.LookupMode(true);
        if OriginalCDSSalonCRMList.RunModal = ACTION::LookupOK then begin
            OriginalCDSSalonCRMList.GetRecord(CDSCrmSalonBuilding);
            CRMId := CDSCrmSalonBuilding.sr_BuildingId;
            exit(true);
        end;
        exit(false);
    end;
    //Studio
    local procedure LookupCDSStudio(SavedCRMId: Guid; var CRMId: Guid; IntTableFilter: Text): Boolean
    var
        CDSCrmStudio: Record "CDS sr_Studio";
        OriginalCDSCrmStudio: Record "CDS sr_Studio";
        OriginalCDSStudioList: Page "CDS Studio Crm List";
    begin
        if not IsNullGuid(CRMId) then begin
            if CDSCrmStudio.Get(CRMId) then
                OriginalCDSStudioList.SetRecord(CDSCrmStudio);
            if not IsNullGuid(SavedCRMId) then
                if OriginalCDSCrmStudio.Get(SavedCRMId) then
                    OriginalCDSStudioList.SetCurrentlyCoupledCDSStudio(OriginalCDSCrmStudio);
        end;

        CDSCrmStudio.SetView(IntTableFilter);
        OriginalCDSStudioList.SetTableView(CDSCrmStudio);
        OriginalCDSStudioList.LookupMode(true);
        if OriginalCDSStudioList.RunModal = ACTION::LookupOK then begin
            OriginalCDSStudioList.GetRecord(CDSCrmStudio);
            CRMId := CDSCrmStudio.sr_StudioId;
            exit(true);
        end;
        exit(false);
    end;

    //sr agreements
    local procedure LookupCDSAgreement(SavedCRMId: Guid; var CRMId: Guid; IntTableFilter: Text): Boolean
    var
        CdsAgreement: Record "CDS sr_agreement";
        OriginalCDSAgreement: Record "CDS sr_agreement";
        OriginalCDSAgreementList: Page "Agreement - Dataverse";
    begin
        if not IsNullGuid(CRMId) then begin
            if CdsAgreement.Get(CRMId) then
                OriginalCDSAgreementList.SetRecord(CdsAgreement);
            if not IsNullGuid(SavedCRMId) then
                if OriginalCDSAgreement.Get(SavedCRMId) then
                    OriginalCDSAgreementList.SetCurrentlyCoupledCDSagreement(OriginalCDSAgreement);
        end;

        CdsAgreement.SetView(IntTableFilter);
        OriginalCDSAgreementList.SetTableView(CdsAgreement);
        OriginalCDSAgreementList.LookupMode(true);
        if OriginalCDSAgreementList.RunModal = ACTION::LookupOK then begin
            OriginalCDSAgreementList.GetRecord(CdsAgreement);
            CRMId := CdsAgreement.sr_agreementId;
            exit(true);
        end;
        exit(false);
    end;

    //sr agreement Schedule
    local procedure LookupCDSAgreeSchedule(SavedCRMId: Guid; var CRMId: Guid; IntTableFilter: Text): Boolean
    var
        CdsAgreementSchedule: Record "CDS sr_agreementschedule";
        OriginalCdsAgreementSchedule: Record "CDS sr_agreementschedule";
        OriginalCdsAgreementScheduletList: Page "Agreement Schedule-Dataverse";
    begin
        if not IsNullGuid(CRMId) then begin
            if CdsAgreementSchedule.Get(CRMId) then
                OriginalCdsAgreementScheduletList.SetRecord(CdsAgreementSchedule);
            if not IsNullGuid(SavedCRMId) then
                if OriginalCdsAgreementSchedule.Get(SavedCRMId) then
                    OriginalCdsAgreementScheduletList.SetCurrentlyCoupledCDSAgreementSchedule(OriginalCdsAgreementSchedule);
        end;

        CdsAgreementSchedule.SetView(IntTableFilter);
        OriginalCdsAgreementScheduletList.SetTableView(CdsAgreementSchedule);
        OriginalCdsAgreementScheduletList.LookupMode(true);
        if OriginalCdsAgreementScheduletList.RunModal = ACTION::LookupOK then begin
            OriginalCdsAgreementScheduletList.GetRecord(CdsAgreementSchedule);
            CRMId := CdsAgreementSchedule.sr_agreementscheduleId;
            exit(true);
        end;
        exit(false);
    end;

    //sr payments
    local procedure LookupCDSPayments(SavedCRMId: Guid; var CRMId: Guid; IntTableFilter: Text): Boolean
    var
        CDSPayments: Record "CDS sr_payment";
        OriginalCDSPayments: Record "CDS sr_payment";
        OriginalCDSPaymentsList: Page "Show CDS Payments";
    begin
        if not IsNullGuid(CRMId) then begin
            if CDSPayments.Get(CRMId) then
                OriginalCDSPaymentsList.SetRecord(CDSpayments);
            if not IsNullGuid(SavedCRMId) then
                if OriginalCDSPayments.Get(SavedCRMId) then
                    OriginalCDSPaymentsList.SetCurrentlyCoupledCDSPayments(OriginalCDSPayments);
        end;

        CDSPayments.SetView(IntTableFilter);
        OriginalCDSPaymentsList.SetTableView(CDSPayments);
        OriginalCDSPaymentsList.LookupMode(true);
        if OriginalCDSPaymentsList.RunModal = ACTION::LookupOK then begin
            OriginalCDSPaymentsList.GetRecord(CDSPayments);
            CRMId := CDSPayments.sr_paymentId;
            exit(true);
        end;
        exit(false);
    end;

    //Sr Lead
    local procedure LookupCDSProspectLead(SavedCRMId: Guid; var CRMId: Guid; IntTableFilter: Text): Boolean
    var
        CDSLead: Record "CDS Lead";
        OriginalCDSLead: Record "CDS Lead";
        OriginalCDSLeadList: Page "CDS Prospect CRM List";
    begin
        if not IsNullGuid(CRMId) then begin
            if CDSLead.Get(CRMId) then
                OriginalCDSLeadList.SetRecord(CDSLead);
            if not IsNullGuid(SavedCRMId) then
                if OriginalCDSLead.Get(SavedCRMId) then
                    OriginalCDSLeadList.SetCurrentlyCoupledCDSLead(OriginalCDSLead);
        end;

        CDSLead.SetView(IntTableFilter);
        OriginalCDSLeadList.SetTableView(CDSLead);
        OriginalCDSLeadList.LookupMode(true);
        if OriginalCDSLeadList.RunModal = ACTION::LookupOK then begin
            OriginalCDSLeadList.GetRecord(CDSLead);
            CRMId := CDSLead.LeadId;
            exit(true);
        end;
        exit(false);
    end;

    //sr auto charge
    local procedure LookupCDSAutoCharge(SavedCRMId: Guid; var CRMId: Guid; IntTableFilter: Text): Boolean
    var
        CDSAutocharge: Record "CDS sr_autocharge";
        OriginalCDSAutocharge: Record "CDS sr_autocharge";
        OriginalCDSAutoChargeList: Page "AutoCharge - Dataverse";
    begin
        if not IsNullGuid(CRMId) then begin
            if CDSAutocharge.Get(CRMId) then
                OriginalCDSAutoChargeList.SetRecord(CDSAutocharge);
            if not IsNullGuid(SavedCRMId) then
                if OriginalCDSAutocharge.Get(SavedCRMId) then
                    OriginalCDSAutoChargeList.SetCurrentlyCoupledCDSAutoCharge(OriginalCDSAutocharge);
        end;

        CDSAutocharge.SetView(IntTableFilter);
        OriginalCDSAutoChargeList.SetTableView(CDSAutocharge);
        OriginalCDSAutoChargeList.LookupMode(true);
        Commit();//MSFT change
        if OriginalCDSAutoChargeList.RunModal = ACTION::LookupOK then begin
            OriginalCDSAutoChargeList.GetRecord(CDSAutocharge);
            CRMId := CDSAutocharge.sr_autochargeId;
            exit(true);
        end;
        exit(false);
    end;


    //sr auto charge Type
    local procedure LookupCDSAutoChargeType(SavedCRMId: Guid; var CRMId: Guid; IntTableFilter: Text): Boolean
    var
        CDSAutochargeType: Record "CDS sr_autochargetype";
        OriginalCDSAutochargeType: Record "CDS sr_autochargetype";
        OriginalCDSAutoChargeTypeList: Page "Auto Charge Type - Dataverse";
    begin
        if not IsNullGuid(CRMId) then begin
            if CDSAutochargeType.Get(CRMId) then
                OriginalCDSAutoChargeTypeList.SetRecord(CDSAutochargeType);
            if not IsNullGuid(SavedCRMId) then
                if OriginalCDSAutochargeType.Get(SavedCRMId) then
                    OriginalCDSAutoChargeTypeList.SetCurrentlyCoupledCDSAutoChargeType(OriginalCDSAutochargeType);
        end;

        CDSAutochargeType.SetView(IntTableFilter);
        OriginalCDSAutoChargeTypeList.SetTableView(CDSAutochargeType);
        OriginalCDSAutoChargeTypeList.LookupMode(true);
        Commit();//MSFT change
        if OriginalCDSAutoChargeTypeList.RunModal = ACTION::LookupOK then begin
            OriginalCDSAutoChargeTypeList.GetRecord(CDSAutochargeType);
            CRMId := CDSAutochargeType.sr_autochargetypeId;
            exit(true);
        end;
        exit(false);
    end;


    //sr account ledger table
    local procedure LookupCDSAccountLedger(SavedCRMId: Guid; var CRMId: Guid; IntTableFilter: Text): Boolean
    var
        CDSaccountledger: Record "CDS sr_accountledger";
        OriginalCDSaccountledger: Record "CDS sr_accountledger";
        OriginalCDSaccountledgerList: Page "Account Ledger - Dataverse";
    begin
        if not IsNullGuid(CRMId) then begin
            if CDSaccountledger.Get(CRMId) then
                OriginalCDSaccountledgerList.SetRecord(CDSaccountledger);
            if not IsNullGuid(SavedCRMId) then
                if OriginalCDSaccountledger.Get(SavedCRMId) then
                    OriginalCDSaccountledgerList.SetCurrentlyCoupledCDSAccountLedger(OriginalCDSaccountledger);
        end;

        CDSaccountledger.SetView(IntTableFilter);
        OriginalCDSaccountledgerList.SetTableView(CDSaccountledger);
        OriginalCDSaccountledgerList.LookupMode(true);
        Commit();//MSFT change
        if OriginalCDSaccountledgerList.RunModal = ACTION::LookupOK then begin
            OriginalCDSaccountledgerList.GetRecord(CDSaccountledger);
            CRMId := CDSaccountledger.sr_accountledgerId;
            exit(true);
        end;
        exit(false);
    end;


    local procedure LookupCDSPaymentPlan(SavedCRMId: Guid; var CRMId: Guid; IntTableFilter: Text): Boolean
    var
        CDSPaymentPlan: Record "CDS sr_AgreementPaymentPlan";
        OriginalCDSPaymentPlan: Record "CDS sr_AgreementPaymentPlan";
        OriginalCDSPaymentPlanList: Page "Payment Plan-Dataverse";
    begin
        if not IsNullGuid(CRMId) then begin
            if CDSPaymentPlan.Get(CRMId) then
                OriginalCDSPaymentPlanList.SetRecord(CDSPaymentPlan);
            if not IsNullGuid(SavedCRMId) then
                if OriginalCDSPaymentPlan.Get(SavedCRMId) then
                    OriginalCDSPaymentPlanList.SetCurrentlyCoupledCDSPaymentPlan(OriginalCDSPaymentPlan);
        end;
        CDSPaymentPlan.SetView(IntTableFilter);
        OriginalCDSPaymentPlanList.SetTableView(CDSPaymentPlan);
        OriginalCDSPaymentPlanList.LookupMode(true);
        if OriginalCDSPaymentPlanList.RunModal = ACTION::LookupOK then begin
            OriginalCDSPaymentPlanList.GetRecord(CDSPaymentPlan);
            CRMId := CDSPaymentPlan.sr_AgreementPaymentPlanId;
            exit(true);
        end;
        exit(false);
    end;

    //CRM Setup Defaults OnAddEntityTableMapping--->enable deep linking between coupled Business Central records and Microsoft Dataverse records
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CRM Setup Defaults", 'OnAddEntityTableMapping', '', false, false)]
    local procedure HandleOnAddEntityTableMapping(var TempNameValueBuffer: Record "Name/Value Buffer" temporary);
    var
        CRMSetupDefaults: Codeunit "CRM Setup Defaults";
    begin
        CRMSetupDefaults.AddEntityTableMapping('SalonBuilding', DATABASE::"Salon Building", TempNameValueBuffer);  //MSFT
        CRMSetupDefaults.AddEntityTableMapping('SalonBuilding', DATABASE::"CDS sr_Building", TempNameValueBuffer);  //MSFT
        CRMSetupDefaults.AddEntityTableMapping('Studios', DATABASE::Studio, TempNameValueBuffer);  //MSFT
        CRMSetupDefaults.AddEntityTableMapping('Studios', DATABASE::"CDS sr_Studio", TempNameValueBuffer);  //MSFT
        CRMSetupDefaults.AddEntityTableMapping('Payments SR', DATABASE::"Payments SR BC", TempNameValueBuffer);  //MSFT
        CRMSetupDefaults.AddEntityTableMapping('Payments SR', DATABASE::"CDS sr_payment", TempNameValueBuffer);  //MSFT
        CRMSetupDefaults.AddEntityTableMapping('Prospects', DATABASE::"Prospect Lead ", TempNameValueBuffer);  //MSFT
        CRMSetupDefaults.AddEntityTableMapping('Prospects', DATABASE::"CDS Lead", TempNameValueBuffer);  //MSFT
        CRMSetupDefaults.AddEntityTableMapping('AutoCharge', DATABASE::"Recurring Charges", TempNameValueBuffer);  //MSFT
        CRMSetupDefaults.AddEntityTableMapping('AutoCharge', DATABASE::"CDS sr_autocharge", TempNameValueBuffer);  //MSFT
        CRMSetupDefaults.AddEntityTableMapping('AutoChargeType', DATABASE::"Auto Charge", TempNameValueBuffer);  //MSFT
        CRMSetupDefaults.AddEntityTableMapping('AutoChargeType', DATABASE::"CDS sr_autochargetype", TempNameValueBuffer);  //MSFT
        CRMSetupDefaults.AddEntityTableMapping('CustLedgerEntries', DATABASE::"Cust. Ledger Entry", TempNameValueBuffer);  //MSFT
        CRMSetupDefaults.AddEntityTableMapping('CustLedgerEntries', DATABASE::"CDS sr_accountledger", TempNameValueBuffer);  //MSFT
        CRMSetupDefaults.AddEntityTableMapping('Agreements', DATABASE::Agreements, TempNameValueBuffer);  //MSFT
        CRMSetupDefaults.AddEntityTableMapping('Agreements', DATABASE::"CDS sr_agreement", TempNameValueBuffer);  //MSFT
        CRMSetupDefaults.AddEntityTableMapping('Agreement Sch.', DATABASE::"Agreement Schedule", TempNameValueBuffer);  //MSFT
        CRMSetupDefaults.AddEntityTableMapping('Agreement Sch.', DATABASE::"CDS sr_agreementschedule", TempNameValueBuffer);  //MSFT
        //CRMSetupDefaults.AddEntityTableMapping('LicAgreement', DATABASE::"License Agreement", TempNameValueBuffer);  //MSFT
        //CRMSetupDefaults.AddEntityTableMapping('LicAgreement', DATABASE::"CDS sr_licenseeagreement", TempNameValueBuffer);  //MSFT
        //SY
        CRMSetupDefaults.AddEntityTableMapping('BankingAccountInfo', Database::"Banking Account Info", TempNameValueBuffer);
        CRMSetupDefaults.AddEntityTableMapping('BankingAccountInfo', Database::"CDS sr_bankingaccountinfo", TempNameValueBuffer);
        CRMSetupDefaults.AddEntityTableMapping('EpaymentSchedule', Database::"E Payment Schedule", TempNameValueBuffer);
        CRMSetupDefaults.AddEntityTableMapping('EpaymentSchedule', Database::"CDS sr_autoepayment", TempNameValueBuffer);
        CRMSetupDefaults.AddEntityTableMapping('ACH Payments', Database::"ACH Payment List", TempNameValueBuffer);
        CRMSetupDefaults.AddEntityTableMapping('ACH Payments', Database::"CDS sr_achpayment", TempNameValueBuffer);
        CRMSetupDefaults.AddEntityTableMapping('Payment Plan', Database::"CDS sr_AgreementPaymentPlan", TempNameValueBuffer);
    end;

    //CDS Setup Defaults -->
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CDS Setup Defaults", 'OnAfterResetConfiguration', '', false, false)]
    local procedure HandleOnAfterResetConfiguration(CDSConnectionSetup: Record "CDS Connection Setup")
    begin
        //MSFT
        AddPaymentsSRBCMapping('Payments SR', true);

        AddSalonBuildingMapping('SalonBuilding', true);

        AddStudioMapping('Studios', true);

        AddProspectLeadMapping('Prospects', true);

        AddAutoChargeRecurringChargeMapping('AutoCharge', true);

        AddAutoChargeTypeMapping('AutoChargeType', true);

        AddCustLedgerEntryMapping('CustLedgerEntries', true);

        AddAgreementsMapping('Agreements', true);

        AddAgreementScheduleMapping('Agreement Sch.', true);

        //SY
        AddBankingAccountInfoMapping('BankingAccountInfo', true);

        AddEpaymentScheduleMapping('EpaymentSchedule', true);

        AddACHPaymentMapping('ACH Payment', true);

        AddPaymentPlanMapping('Payment Plan', true);
        //MSFT
    end;

    //"CDS sr_Building" <---> "Salon Building" Mapping
    local procedure AddSalonBuildingMapping(IntegrationTableMappingName: Code[20]; ShouldRecreateJobQueueEntry: Boolean)
    var
        IntegrationTableMapping: Record "Integration Table Mapping";
        IntegrationFieldMapping: Record "Integration Field Mapping";
        CDSSalonBuilding: Record "CDS sr_Building";
        SalonBuildingBC: Record "Salon Building";
    begin
        InsertFromIntegrationTableMapping(
          IntegrationTableMapping, IntegrationTableMappingName,
          Database::"Salon Building", Database::"CDS sr_Building",
          CDSSalonBuilding.FieldNo(sr_BuildingId), CDSSalonBuilding.FieldNo(ModifiedOn),
          '', '', false);

        IntegrationTableMapping.SetIntegrationTableFilter(
          GetTableFilterFromView(Database::"CDS sr_Building", CDSSalonBuilding.TableCaption(), CDSSalonBuilding.GetView()));
        IntegrationTableMapping.Modify;

        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_CRMSalonPK), CDSSalonBuilding.FieldNo(sr_BuildingId), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_buildingcode), CDSSalonBuilding.FieldNo(sr_buildingcode), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_Name), CDSSalonBuilding.FieldNo(sr_Name), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(statecode), CDSSalonBuilding.FieldNo(statecode), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(statuscode), CDSSalonBuilding.FieldNo(statuscode), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(CreatedOn), CDSSalonBuilding.FieldNo(CreatedOn), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(ModifiedOn), CDSSalonBuilding.FieldNo(ModifiedOn), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(VersionNumber), CDSSalonBuilding.FieldNo(VersionNumber), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_BuildingPermittedServices), CDSSalonBuilding.FieldNo(sr_BuildingPermittedServices), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_DesigParkforEmploLicensees), CDSSalonBuilding.FieldNo(sr_DesignatedParkingforEmployeesLicensees), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_client_parkingfee), CDSSalonBuilding.FieldNo(sr_client_parkingfee), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_client_parkingfee_Base), CDSSalonBuilding.FieldNo(sr_client_parkingfee_Base), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_createreferencedata), CDSSalonBuilding.FieldNo(sr_createreferencedata), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_fulltimeavailablemachines), CDSSalonBuilding.FieldNo(sr_fulltimeavailablemachines), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_laundrymachinefee), CDSSalonBuilding.FieldNo(sr_laundrymachinefee), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_laundrymachinefee_Base), CDSSalonBuilding.FieldNo(sr_laundrymachinefee_Base), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_licenseparkingper), CDSSalonBuilding.FieldNo(sr_licenseparkingper), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_loc_onprem), CDSSalonBuilding.FieldNo(sr_loc_onprem), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_nooffloor), CDSSalonBuilding.FieldNo(sr_nooffloor), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_numberofstudio), CDSSalonBuilding.FieldNo(sr_numberofstudio), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_numberofstudio_Date), CDSSalonBuilding.FieldNo(sr_numberofstudio_Date), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_parkingfee), CDSSalonBuilding.FieldNo(sr_parkingfee), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_parkingfee_Base), CDSSalonBuilding.FieldNo(sr_parkingfee_Base), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_paymentppplicationlink), CDSSalonBuilding.FieldNo(sr_paymentppplicationlink), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_salon_amenities), CDSSalonBuilding.FieldNo(sr_salon_amenities), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_salonemailaddress), CDSSalonBuilding.FieldNo(sr_salonemailaddress), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_salonn_address), CDSSalonBuilding.FieldNo(sr_salonn_address), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_salonphone), CDSSalonBuilding.FieldNo(sr_salonphone), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, SalonBuildingBC.FieldNo(sr_totalarea), CDSSalonBuilding.FieldNo(sr_totalarea), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);

        RecreateJobQueueEntryFromIntTableMapping(IntegrationTableMapping, 5, ShouldRecreateJobQueueEntry, 0);
    end;

    //"CDS sr_Studio" <---> Studio Mapping
    local procedure AddStudioMapping(IntegrationTableMappingName: Code[20]; ShouldRecreateJobQueueEntry: Boolean)
    var
        IntegrationTableMapping: Record "Integration Table Mapping";
        IntegrationFieldMapping: Record "Integration Field Mapping";
        CDSStudio: Record "CDS sr_Studio";
        Studio: Record Studio;
    begin
        InsertFromIntegrationTableMapping(
          IntegrationTableMapping, IntegrationTableMappingName,
          Database::Studio, Database::"CDS sr_Studio",
          CDSStudio.FieldNo(sr_StudioId), CDSStudio.FieldNo(ModifiedOn),
          '', '', false);

        IntegrationTableMapping.SetIntegrationTableFilter(
          GetTableFilterFromView(Database::"CDS sr_Studio", CDSStudio.TableCaption(), CDSStudio.GetView()));
        IntegrationTableMapping.Modify;

        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_StudioId), CDSStudio.FieldNo(sr_StudioId), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_Name), CDSStudio.FieldNo(sr_Name), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_number_of_days_vacant), CDSStudio.FieldNo(sr_number_of_days_vacant), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_rate), CDSStudio.FieldNo(sr_rate), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(ModifiedOn), CDSStudio.FieldNo(ModifiedOn), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(CreatedOn), CDSStudio.FieldNo(CreatedOn), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(VersionNumber), CDSStudio.FieldNo(VersionNumber), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_anticipated_moveout_date), CDSStudio.FieldNo(sr_anticipated_moveout_date), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_building), CDSStudio.FieldNo(sr_building), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_combined_with), CDSStudio.FieldNo(sr_combined_with), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_current_rent_rate), CDSStudio.FieldNo(sr_current_rent_rate), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_current_rent_rate_Base), CDSStudio.FieldNo(sr_current_rent_rate_Base), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_floor_number), CDSStudio.FieldNo(sr_floor_number), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_combined_with), CDSStudio.FieldNo(sr_combined_with), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_staggered_rent_pricing), CDSStudio.FieldNo(sr_staggered_rent_pricing), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(srnumberofdaybefschmoveoutdate), CDSStudio.FieldNo(sr_number_of_days_before_schmoveoutdate), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_number_of_weeks_applicable), CDSStudio.FieldNo(sr_number_of_weeks_applicable), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_quantity), CDSStudio.FieldNo(sr_quantity), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_rate_Base), CDSStudio.FieldNo(sr_rate_Base), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_staggered_rent_pricing_data), CDSStudio.FieldNo(sr_staggered_rent_pricing_data), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_studio_number), CDSStudio.FieldNo(sr_studio_number), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_studio_size), CDSStudio.FieldNo(sr_studio_size), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_target_rent), CDSStudio.FieldNo(sr_target_rent), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_target_rent_Base), CDSStudio.FieldNo(sr_target_rent_Base), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(sr_total_area), CDSStudio.FieldNo(sr_total_area), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(statecode), CDSStudio.FieldNo(statecode), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Studio.FieldNo(statuscode), CDSStudio.FieldNo(statuscode), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);

        RecreateJobQueueEntryFromIntTableMapping(IntegrationTableMapping, 5, ShouldRecreateJobQueueEntry, 0);
    end;

    //"CDS Lead" <---> "Prospect Lead " Mappings
    local procedure AddProspectLeadMapping(IntegrationTableMappingName: Code[20]; ShouldRecreateJobQueueEntry: Boolean)
    var
        IntegrationTableMapping: Record "Integration Table Mapping";
        IntegrationFieldMapping: Record "Integration Field Mapping";
        CDSLead: Record "CDS Lead";
        Lead: Record "Prospect Lead ";
    begin
        InsertfromIntegrationTableMapping(
          IntegrationTableMapping, IntegrationTableMappingName,
          Database::"Prospect Lead ", Database::"CDS Lead",
          CDSLead.FieldNo(LeadId), CDSLead.FieldNo(ModifiedOn),
          '', '', false);

        IntegrationTableMapping.SetIntegrationTableFilter(
          GetTableFilterFromView(Database::"CDS Lead", CDSLead.TableCaption(), CDSLead.GetView()));
        IntegrationTableMapping.Modify;

        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(LeadId), CDSLead.FieldNo(LeadId), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(FullName), CDSLead.FieldNo(FullName), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_HoldDepositAmount), CDSLead.FieldNo(sr_HoldDepositAmount), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_HoldDepositReceived), CDSLead.FieldNo(sr_HoldDepositReceived), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_newdepositamount), CDSLead.FieldNo(sr_newdepositamount), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_newdepositamount_Base), CDSLead.FieldNo(sr_newdepositamount_Base), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_holddepositamount_Base), CDSLead.FieldNo(sr_holddepositamount_Base), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_HoldDepositAgreementSigned), CDSLead.FieldNo(sr_HoldDepositAgreementSigned), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_HoldDepositAgrmntSignedOn), CDSLead.FieldNo(sr_HoldDepositAgreementSignedOn), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);

        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(Address1_AddressId), CDSLead.FieldNo(Address1_AddressId), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_IsHoldDepositAgrmntSigned), CDSLead.FieldNo(sr_IsHoldDepositAgreementSigned), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(Address1_AddressTypeCode), CDSLead.FieldNo(Address1_AddressTypeCode), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(Address1_City), CDSLead.FieldNo(Address1_City), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(Address1_Composite), CDSLead.FieldNo(Address1_Composite), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(Address1_Country), CDSLead.FieldNo(Address1_Country), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(Address1_County), CDSLead.FieldNo(Address1_County), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(Address1_Fax), CDSLead.FieldNo(Address1_Fax), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(Address1_Line1), CDSLead.FieldNo(Address1_Line1), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(Address1_PostalCode), CDSLead.FieldNo(Address1_PostalCode), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(Address1_ShippingMethodCode), CDSLead.FieldNo(Address1_ShippingMethodCode), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(Address1_StateOrProvince), CDSLead.FieldNo(Address1_StateOrProvince), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(Address1_Telephone1), CDSLead.FieldNo(Address1_Telephone1), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(Address1_Telephone2), CDSLead.FieldNo(Address1_Telephone2), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(Address1_UPSZone), CDSLead.FieldNo(Address1_UPSZone), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(BudgetAmount), CDSLead.FieldNo(BudgetAmount), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(BudgetAmount_Base), CDSLead.FieldNo(BudgetAmount_Base), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(CompanyName), CDSLead.FieldNo(CompanyName), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(DecisionMaker), CDSLead.FieldNo(DecisionMaker), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(EMailAddress1), CDSLead.FieldNo(EMailAddress1), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(EstimatedValue), CDSLead.FieldNo(EstimatedValue), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(EstimatedAmount_Base), CDSLead.FieldNo(EstimatedAmount_Base), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(FirstName), CDSLead.FieldNo(FirstName), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(Address1_Name), CDSLead.FieldNo(Address1_Name), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(LastName), CDSLead.FieldNo(LastName), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(MasterId), CDSLead.FieldNo(MasterId), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(MobilePhone), CDSLead.FieldNo(MobilePhone), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(StateCode), CDSLead.FieldNo(StateCode), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(StatusCode), CDSLead.FieldNo(StatusCode), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_ApprovalReceived), CDSLead.FieldNo(sr_ApprovalReceived), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_ApproximateofTotalClients), CDSLead.FieldNo(sr_ApproximateofTotalClients), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        //AverageServiceIncomePerWeek //AverageServiceIncomePerWeek(IntegrationTableMappingName  InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_HoldDepositAgrmntEnvelopId), CDSLead.FieldNo(sr_HoldDepositAgreementEnvelopId), IntegrationTableMapping2.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_HoldDepositAgrmtLinkSentOn), CDSLead.FieldNo(sr_HoldDepositAgreementLinkSentOn), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        //InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_HoldDepositAgreementSigned), CDSLead.FieldNo(sr_HoldDepositAgreementSigned), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        //InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_HoldDepositAgrmntSignedOn), CDSLead.FieldNo(sr_HoldDepositAgreementSignedOn), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        //InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_HoldDepositAmount), CDSLead.FieldNo(sr_HoldDepositAmount), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        //InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_HoldDepositReceived), CDSLead.FieldNo(sr_HoldDepositReceived), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_HoldDepositReceivedOn), CDSLead.FieldNo(sr_HoldDepositReceivedOn), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_LicenseCertificateNumber), CDSLead.FieldNo(sr_LicenseCertificateNumber), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_MaxServiceChargePerClient), CDSLead.FieldNo(sr_MaximumServiceChargePerClient), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_MinServiceChargePerClient), CDSLead.FieldNo(sr_MinimumServiceChargePerClient), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        //Minimum number of Clients
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_NameofRentalSalonSuiteOther), CDSLead.FieldNo(sr_NameofRentalSalonSuiteOther), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_NameofSalonWorkplace), CDSLead.FieldNo(sr_NameofSalonWorkplace), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_ProspectStatus), CDSLead.FieldNo(sr_ProspectStatus), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_ReferralCreditAmount), CDSLead.FieldNo(sr_ReferralCreditAmount), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_SalonLocation), CDSLead.FieldNo(sr_SalonLocation), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_StudiowhichHoldDepositRecvd), CDSLead.FieldNo(sr_StudiosforwhichHoldDepositReceived), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_TotalIncentiveAmount), CDSLead.FieldNo(sr_TotalIncentiveAmount), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_TotalWeeklyIncomeHighest), CDSLead.FieldNo(sr_TotalWeeklyIncomeHighest), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_TotalWeeklyIncomeLowest), CDSLead.FieldNo(sr_TotalWeeklyIncomeLowest), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        //InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_holddepositamount_Base), CDSLead.FieldNo(sr_holddepositamount_Base), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        //HoldDepositTransferRequestd
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_newdepositamount), CDSLead.FieldNo(sr_newdepositamount), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_newdepositamount_Base), CDSLead.FieldNo(sr_newdepositamount_Base), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_referralcreditamount_Base), CDSLead.FieldNo(sr_referralcreditamount_Base), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_totalincentiveamount_Base), CDSLead.FieldNo(sr_totalincentiveamount_Base), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        //TotalWeeklyIncome(Highest)(Base) ------- this field is in CDSLead but not in Lead
        //TotalWeeklyIncome(Lowestt)(Base)  ------this field is in CDSLead but not in Lead
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(sr_transferredstudio), CDSLead.FieldNo(sr_transferredstudio), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(CreatedOn), CDSLead.FieldNo(CreatedOn), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, Lead.FieldNo(ModifiedOn), CDSLead.FieldNo(ModifiedOn), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        RecreateJobQueueEntryFromIntTableMapping(IntegrationTableMapping, 5, ShouldRecreateJobQueueEntry, 0);
    end;

    //"CDS sr_autocharge" <--> "Recurring Charges" Mappings
    local procedure AddAutoChargeRecurringChargeMapping(IntegrationTableMappingName: Code[20]; ShouldRecreateJobQueueEntry: Boolean)
    var
        IntegrationTableMapping: Record "Integration Table Mapping";
        IntegrationFieldMapping: Record "Integration Field Mapping";
        CDSAutoCharge: Record "CDS sr_autocharge";
        RecurringCharges: Record "Recurring Charges";
    begin
        //SRBC-349
        InsertIntegrationTableMapping(
          IntegrationTableMapping, IntegrationTableMappingName,
          Database::"Recurring Charges", Database::"CDS sr_autocharge",
          CDSAutoCharge.FieldNo(sr_autochargeId), CDSAutoCharge.FieldNo(ModifiedOn),
          '', '', false);

        IntegrationTableMapping.SetIntegrationTableFilter(
          GetTableFilterFromView(Database::"CDS sr_autocharge", CDSAutoCharge.TableCaption(), CDSAutoCharge.GetView()));
        IntegrationTableMapping.Modify;
        //SRBC-349 - Start
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("AutoCharge ID"), CDSAutoCharge.FieldNo(sr_autochargeId), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("Entry No."), CDSAutoCharge.FieldNo(new_SrBCEntryNo), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);//SRBC-421 JSG 18092025 
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("Agreement ID"), CDSAutoCharge.FieldNo(sr_agreementid), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        //InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo(Licensee), CDSAutoCharge.FieldNo(new_LicenseID), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("Start Date"), CDSAutoCharge.FieldNo(sr_chargestartdate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("End Date"), CDSAutoCharge.FieldNo(sr_chargeenddate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo(Amount), CDSAutoCharge.FieldNo(sr_amount), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("Charge Anticipated End Date"), CDSAutoCharge.FieldNo(sr_chargeanticipatedenddate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo(sr_autochargetypecode), CDSAutoCharge.FieldNo(sr_autochargetypecode), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo(Description), CDSAutoCharge.FieldNo(sr_description), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("Due Day"), CDSAutoCharge.FieldNo(sr_dueday), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("Last Charged Date"), CDSAutoCharge.FieldNo(sr_lastposteddate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("Agreement Start Date"), CDSAutoCharge.FieldNo(new_AgreementStartDate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("Next Charge Date"), CDSAutoCharge.FieldNo(new_NextChargeDate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo(Frequency), CDSAutoCharge.FieldNo(sr_frequency), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("Shortcut Dimension 1 Code"), CDSAutoCharge.FieldNo(new_SalonCode), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("Shortcut Dimension 2 Code"), CDSAutoCharge.FieldNo(new_StudioCode), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo(Inactive), CDSAutoCharge.FieldNo(sr_Inactive), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo(IsBC), CDSAutoCharge.FieldNo(sr_IsBC), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("No. of Days for Disc"), CDSAutoCharge.FieldNo(sr_NoofDays), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo(sr_IsRecurring), CDSAutoCharge.FieldNo(sr_IsRecurring), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo(sr_IsCRM), CDSAutoCharge.FieldNo(sr_IsCRM), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        //SRBC-421 Start
        //InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("Due Day"), CDSAutoCharge.FieldNo(sr_dueday), IntegrationFieldMapping.Direction::Bidirectional, '', true, false); //SRBC-421 JSG 10092025 
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("Week Day"), CDSAutoCharge.FieldNo(sr_WeekDays), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("Month Day"), CDSAutoCharge.FieldNo(sr_MonthDay), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("Month Name"), CDSAutoCharge.FieldNo(sr_MonthName), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);

        //SRBC-421 End
        InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo("Frequency of Charge"), CDSAutoCharge.FieldNo(sr_FrequencyofCharge), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);//SRBC-518 -N
        //SRBC-349 - End
        //InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo(CreatedBy), CDSAutoCharge.FieldNo(CreatedBy), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        //InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo(CreatedOn), CDSAutoCharge.FieldNo(CreatedOn), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        //InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo(ModifiedBy), CDSAutoCharge.FieldNo(ModifiedBy), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, RecurringCharges.FieldNo(ModifiedOn), CDSAutoCharge.FieldNo(ModifiedOn), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);

        RecreateJobQueueEntryFromIntTableMapping(IntegrationTableMapping, 1, ShouldRecreateJobQueueEntry, 0);
    end;

    //"CDS sr_autochargetype <--> "Auto Charge"
    local procedure AddAutoChargeTypeMapping(IntegrationTableMappingName: Code[20]; ShouldRecreateJobQueueEntry: Boolean)
    var
        IntegrationTableMapping: Record "Integration Table Mapping";
        IntegrationFieldMapping: Record "Integration Field Mapping";
        CdsAutoChargeType: Record "CDS sr_autochargetype";
        AutoChargeBC: Record "Auto Charge";
    begin
        InsertIntegrationTableMapping(
          IntegrationTableMapping, IntegrationTableMappingName,
          Database::"Auto Charge", Database::"CDS sr_autochargetype",
          CdsAutoChargeType.FieldNo(sr_autochargetypeId), CdsAutoChargeType.FieldNo(ModifiedOn),
          '', '', false);

        IntegrationTableMapping.SetIntegrationTableFilter(
          GetTableFilterFromView(Database::"CDS sr_autochargetype", CdsAutoChargeType.TableCaption(), CdsAutoChargeType.GetView()));
        IntegrationTableMapping.Modify;

        InsertIntegrationFieldMapping(IntegrationTableMappingName, AutoChargeBC.FieldNo("Transaction Type"), CdsAutoChargeType.FieldNo(sr_TransactionType), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, AutoChargeBC.FieldNo(Code), CdsAutoChargeType.FieldNo(sr_autochargecode), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, AutoChargeBC.FieldNo(sr_autochargetypeId), CdsAutoChargeType.FieldNo(sr_autochargetypeId), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, AutoChargeBC.FieldNo("GL Account No."), CdsAutoChargeType.FieldNo(sr_LinkedGLAccount), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, AutoChargeBC.FieldNo("Charge Category"), CdsAutoChargeType.FieldNo(sr_ChargesCategory), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, AutoChargeBC.FieldNo(CreatedBy), CdsAutoChargeType.FieldNo(CreatedBy), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, AutoChargeBC.FieldNo(CreatedOn), CdsAutoChargeType.FieldNo(CreatedOn), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, AutoChargeBC.FieldNo(ModifiedBy), CdsAutoChargeType.FieldNo(ModifiedBy), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, AutoChargeBC.FieldNo(ModifiedOn), CdsAutoChargeType.FieldNo(ModifiedOn), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);

        RecreateJobQueueEntryFromIntTableMapping(IntegrationTableMapping, 1, ShouldRecreateJobQueueEntry, 0);
    end;

    //"CDS sr_accountledger"  <--> "Cust. Ledger Entry" Mappings
    local procedure AddCustLedgerEntryMapping(IntegrationTableMappingName: Code[20]; ShouldRecreateJobQueueEntry: Boolean)
    var
        IntegrationTableMapping: Record "Integration Table Mapping";
        IntegrationFieldMapping: Record "Integration Field Mapping";
        CdsAccountLedger: Record "CDS sr_accountledger";
        CustomerLedgerEntry: Record "Cust. Ledger Entry";
    begin
        //SRBC-349
        InsertToIntegrationTableMapping(
          IntegrationTableMapping, IntegrationTableMappingName,
          Database::"Cust. Ledger Entry", Database::"CDS sr_accountledger",
          CdsAccountLedger.FieldNo(sr_accountledgerId), CdsAccountLedger.FieldNo(ModifiedOn),
          '', '', false);

        IntegrationTableMapping.SetIntegrationTableFilter(
          GetTableFilterFromView(Database::"CDS sr_accountledger", CdsAccountLedger.TableCaption(), CdsAccountLedger.GetView()));
        IntegrationTableMapping.SetTableFilter(
          GetTableFilterFromView(DATABASE::"Cust. Ledger Entry", CustomerLedgerEntry.TableCaption(), CustomerLedgerEntry.GetView()));
        //SRBC-349
        IntegrationTableMapping."Update-Conflict Resolution" := IntegrationTableMapping."Update-Conflict Resolution"::"Send Update to Integration";
        IntegrationTableMapping."Deletion-Conflict Resolution" := IntegrationTableMapping."Deletion-Conflict Resolution"::"Restore Records";
        IntegrationTableMapping."Disable Event Job Resch." := true;
        //SRBC-349
        IntegrationTableMapping.Modify;

        //InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("CRM AccountLedger ID"), CdsAccountLedger.FieldNo(sr_accountledgerId), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Agreement ID"), CdsAccountLedger.FieldNo(sr_agreementid), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo(License), CdsAccountLedger.FieldNo(sr_licenseeid), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo(Amount), CdsAccountLedger.FieldNo(sr_amount), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);

        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Entry No."), CdsAccountLedger.FieldNo(sr_bccustomerledgerentryno), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Customer No."), CdsAccountLedger.FieldNo(sr_bccustomerno), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        //InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo(sr_Deposited), CdsAccountLedger.FieldNo(sr_Deposited), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo(Sr_Description), CdsAccountLedger.FieldNo(sr_description), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);  //SRBC-210
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("External Document No."), CdsAccountLedger.FieldNo(sr_externaldocumentno), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Customer Name"), CdsAccountLedger.FieldNo(sr_name), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Payer/Licensee Name"), CdsAccountLedger.FieldNo(sr_payerorlicenseename), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Payment Status"), CdsAccountLedger.FieldNo(sr_paymentstatus), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Posting Date"), CdsAccountLedger.FieldNo(sr_postingdate), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Remaining Amount"), CdsAccountLedger.FieldNo(sr_remainingamount), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Transaction Type"), CdsAccountLedger.FieldNo(sr_transactiontype), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        // //InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("AutoCharge ID"), CdsAccountLedger.FieldNo(sr_autochargepaymenttype), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("CRM Account Charge Type GUID"), CdsAccountLedger.FieldNo(sr_autochargepaymenttype), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Security Deposit"), CdsAccountLedger.FieldNo(sr_SecurityDeposit), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Amount Paid"), CdsAccountLedger.FieldNo(sr_AmountPaid), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo(Reversed), CdsAccountLedger.FieldNo(sr_Reversed), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Reversed Entry No."), CdsAccountLedger.FieldNo(sr_ReversedByEntryNo), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo(Open), CdsAccountLedger.FieldNo(sr_Open), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo(RunningBalance), CdsAccountLedger.FieldNo(sr_Balance), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo(FromPowerFlow), CdsAccountLedger.FieldNo(sr_FromPowerFlow), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo(IsCheckDeposit), CdsAccountLedger.FieldNo(sr_IsCheckDeposit), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo(ReversedFromCRM), CdsAccountLedger.FieldNo(sr_ReversedFromCRM), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Edit Charge"), CdsAccountLedger.FieldNo(sr_EditCharge), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Delete Charge"), CdsAccountLedger.FieldNo(sr_DeleteCharge), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Edit Payment"), CdsAccountLedger.FieldNo(sr_EditPayment), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Delete Payment"), CdsAccountLedger.FieldNo(sr_DeletePayment), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Edit Discount"), CdsAccountLedger.FieldNo(sr_EditDiscount), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Delete Discount"), CdsAccountLedger.FieldNo(sr_DeleteDiscount), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Check NSF"), CdsAccountLedger.FieldNo(sr_CheckNSF), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo(sr_Deposited), CdsAccountLedger.FieldNo(sr_Deposited), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Payment Status Failure Code"), CdsAccountLedger.FieldNo(sr_PaymentStatusFailureCode), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Payment Status Failure Reason"), CdsAccountLedger.FieldNo(sr_PaymentStatusFailureReason), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Opening Balance"), CdsAccountLedger.FieldNo(sr_bool_opening_balance), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false); //SRBC-349
        //InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Stripe Payment Status"), CdsAccountLedger.FieldNo(sr_StripePaymentStatus), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Modified By"), CdsAccountLedger.FieldNo(ModifiedBy), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, CustomerLedgerEntry.FieldNo("Modified On"), CdsAccountLedger.FieldNo(ModifiedOn), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        RecreateJobQueueEntryFromIntTableMapping(IntegrationTableMapping, 1, ShouldRecreateJobQueueEntry, 0);
    end;

    //"CDS sr_agreement" <---> Agreements Mappings
    local procedure AddAgreementsMapping(IntegrationTableMappingName: Code[20]; ShouldRecreateJobQueueEntry: Boolean)
    var
        IntegrationTableMapping: Record "Integration Table Mapping";
        IntegrationFieldMapping: Record "Integration Field Mapping";
        CdsAgreement: Record "CDS sr_agreement";
        Agreements: Record Agreements;
    begin
        InsertIntegrationTableMapping(
          IntegrationTableMapping, IntegrationTableMappingName,
          Database::Agreements, Database::"CDS sr_agreement",
          CdsAgreement.FieldNo(sr_agreementId), CdsAgreement.FieldNo(ModifiedOn),
          '', '', false);

        IntegrationTableMapping.SetIntegrationTableFilter(
          GetTableFilterFromView(Database::"CDS sr_agreement", CdsAgreement.TableCaption(), CdsAgreement.GetView()));
        IntegrationTableMapping."Update-Conflict Resolution" := IntegrationTableMapping."Update-Conflict Resolution"::"Get Update from Integration"; //SRBC-349
        IntegrationTableMapping.Modify;

        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo("Agreement ID"), CdsAgreement.FieldNo(sr_agreementId), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        //InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo("Licensee ID"), CdsAgreement.FieldNo(sr_licenseeid), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_name), CdsAgreement.FieldNo(sr_name), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_salonlocationid), CdsAgreement.FieldNo(sr_salonlocationid), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        //InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_studioid), CdsAgreement.FieldNo(sr_studioid), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo("Agreement Status"), CdsAgreement.FieldNo(statecode), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo("Agreement Status Reason"), CdsAgreement.FieldNo(statuscode), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo("Customer Code"), CdsAgreement.FieldNo(sr_BCAccountNo), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo("Current Rent Rate"), CdsAgreement.FieldNo(sr_currentrentrate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_Licensee), CdsAgreement.FieldNo(sr_Licensee), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_Studio), CdsAgreement.FieldNo(sr_Studio), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        //AP-NS 22-12-2023
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo("Current Agreement Start Date"), CdsAgreement.FieldNo(sr_currentagreementstartdate), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo("Current Agreement End Date"), CdsAgreement.FieldNo(sr_currentagreementenddate), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo("New Start Date"), CdsAgreement.FieldNo(sr_newstartdate), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo("New End Date"), CdsAgreement.FieldNo(sr_newenddate), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo("Balance As Due"), CdsAgreement.FieldNo(sr_LatestBalanceAccountLedger), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_AdditionalSecDepAmtrequired), CdsAgreement.FieldNo(sr_AdditionalSecurityDepositAmountrequired), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);


        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_securitydepositamount), CdsAgreement.FieldNo(sr_securitydepositamount), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_petdepositamount), CdsAgreement.FieldNo(sr_petdepositamount), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_stylingchairdepositamount), CdsAgreement.FieldNo(sr_stylingchairdepositamount), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_constrmoddepositamount), CdsAgreement.FieldNo(sr_constructionmodificationdepositamount), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_paintwallpaperdepositamount), CdsAgreement.FieldNo(sr_paintwallpaperdepositamount), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_moveindate), CdsAgreement.FieldNo(sr_moveindate), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_vacateddate), CdsAgreement.FieldNo(sr_vacateddate), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);

        //Agreement Transfer
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_holddepositamount), CdsAgreement.FieldNo(sr_holddepositamount), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_holddeposittransferreq), CdsAgreement.FieldNo(sr_holddeposittransferrequested), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_DepositAmtforStudiotransto), CdsAgreement.FieldNo(sr_DepositAmountforStudiotransferringto), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_docusignintegstatustransfer), CdsAgreement.FieldNo(sr_docusignintegrationstatus_transfer), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo("New Agreement"), CdsAgreement.FieldNo(sr_NewAgreement), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);

        //Construction Agreement
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_studiomodcoststolicensee), CdsAgreement.FieldNo(sr_studiomodificationcoststolicensee), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_studiomodificationcoststosr), CdsAgreement.FieldNo(sr_studiomodificationcoststosr), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_studiomodsecdeptolicens), CdsAgreement.FieldNo(sr_studiomodificationsecuritydeposittolicens), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_studiomodpaymentreclicensee), CdsAgreement.FieldNo(sr_studiomodificationpaymentreceivedlicensee), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_constructionagreeexecuted), CdsAgreement.FieldNo(sr_constructionagreementexecuted), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_modificationcostagreement), CdsAgreement.FieldNo(sr_modificationcostagreement), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_combinationmodexecuted), CdsAgreement.FieldNo(sr_combinationmodificationexecuted), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_studiocombinationstatus), CdsAgreement.FieldNo(sr_studiocombinationstatus), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);

        //Payment Plan
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_PaymentPlanStatus), CdsAgreement.FieldNo(sr_PaymentPlanStatus), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_weeklyaddpaymentamount), CdsAgreement.FieldNo(sr_weeklyadditionalpaymentamount), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_estimatedplancompletiondate), CdsAgreement.FieldNo(sr_estimatedplancompletiondate), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_planstartdate), CdsAgreement.FieldNo(sr_planstartdate), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_PaymentPlanLicensee), CdsAgreement.FieldNo(sr_PaymentPlanLicensee), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_totalweeklypaymentplan), CdsAgreement.FieldNo(sr_totalweeklypaymentplan), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);

        //Renewal Agreement
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_RenewalQuantityOfMonths), CdsAgreement.FieldNo(sr_RenewalQuantityOfMonths), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_RenewalNewStartDate), CdsAgreement.FieldNo(sr_RenewalNewStartDate), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_RenewalNewEndDate), CdsAgreement.FieldNo(sr_RenewalNewEndDate), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_RenewalNewSecDepositAmount), CdsAgreement.FieldNo(sr_RenewalNewSecurityDepositAmount), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_RenewalLAStatus), CdsAgreement.FieldNo(sr_RenewalLAStatus), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_AdditionalSecurityDepAmt), CdsAgreement.FieldNo(sr_AdditionalSecurityDepositAmount), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_docusignintegrastatus_la), CdsAgreement.FieldNo(sr_docusignintegrationstatus_la), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo(sr_LASecurityDepositAmount), CdsAgreement.FieldNo(sr_LASecurityDepositAmount), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo("Created On"), CdsAgreement.FieldNo(CreatedOn), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo("Created By"), CdsAgreement.FieldNo(CreatedBy), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo("Modified By"), CdsAgreement.FieldNo(ModifiedBy), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, Agreements.FieldNo("Modified On"), CdsAgreement.FieldNo(ModifiedOn), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        //AP-NE 22-12-2023

        RecreateJobQueueEntryFromIntTableMapping(IntegrationTableMapping, 1, ShouldRecreateJobQueueEntry, 0);
    end;
    //SY
    //"CDS Banking AccountInfo" <--> "Banking Account Info"
    local procedure AddBankingAccountInfoMapping(IntegrationTableMappingName: Code[20]; ShouldRecreateJobQueueEntry: Boolean)
    var
        IntegrationTableMapping: Record "Integration Table Mapping";
        IntegrationFieldMapping: Record "Integration Field Mapping";
        CDSBankingAccountInfo: Record "CDS sr_bankingaccountinfo";
        BankingAccInfo: Record "Banking Account Info";
    begin
        InsertIntegrationTableMapping(
          IntegrationTableMapping, IntegrationTableMappingName,
          Database::"Banking Account Info", Database::"CDS sr_bankingaccountinfo",
          CDSBankingAccountInfo.FieldNo(sr_bankingaccountinfoId), CDSBankingAccountInfo.FieldNo(ModifiedOn),
          '', '', false);

        IntegrationTableMapping.SetIntegrationTableFilter(
        GetTableFilterFromView(Database::"CDS sr_bankingaccountinfo", CDSBankingAccountInfo.TableCaption(), CDSBankingAccountInfo.GetView()));
        IntegrationTableMapping.Modify;

        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_bankingaccountinfoId), CDSBankingAccountInfo.FieldNo(sr_bankingaccountinfoId), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_AccountAddress), CDSBankingAccountInfo.FieldNo(sr_AccountAddress), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_accountname), CDSBankingAccountInfo.FieldNo(sr_accountname), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_accountnickname), CDSBankingAccountInfo.FieldNo(sr_accountnickname), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_accountnumber), CDSBankingAccountInfo.FieldNo(sr_accountnumber), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_accountnumbermasked), CDSBankingAccountInfo.FieldNo(sr_accountnumbermasked), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_accounttype), CDSBankingAccountInfo.FieldNo(sr_accounttype), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_achdocumentenvelopeid), CDSBankingAccountInfo.FieldNo(sr_achdocumentenvelopeid), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_achlicenseeguid), CDSBankingAccountInfo.FieldNo(sr_achlicenseeguid), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_achsalonandpropertymanager), CDSBankingAccountInfo.FieldNo(sr_achsalonandpropertymanagerguid), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_address2), CDSBankingAccountInfo.FieldNo(sr_address2), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_agreement), CDSBankingAccountInfo.FieldNo(sr_agreement), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_authorizedepaymentamount), CDSBankingAccountInfo.FieldNo(sr_authorizedepaymentamount), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_authorizedepaymentamt_Base), CDSBankingAccountInfo.FieldNo(sr_authorizedepaymentamount_Base), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_authorizedepaymentfrequency), CDSBankingAccountInfo.FieldNo(sr_authorizedepaymentfrequency), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_authorizedepaymentstartdate), CDSBankingAccountInfo.FieldNo(sr_authorizedepaymentstartdate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_bankname), CDSBankingAccountInfo.FieldNo(sr_bankname), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_billingaddress), CDSBankingAccountInfo.FieldNo(sr_billingaddress), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_billingemail), CDSBankingAccountInfo.FieldNo(sr_billingemail), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_birthdate), CDSBankingAccountInfo.FieldNo(sr_birthdate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_city), CDSBankingAccountInfo.FieldNo(sr_city), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);

        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_currentparticipation), CDSBankingAccountInfo.FieldNo(sr_currentparticipation), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_drivinglicensenumber), CDSBankingAccountInfo.FieldNo(sr_drivinglicensenumber), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_drivinglicensestateprovince), CDSBankingAccountInfo.FieldNo(sr_drivinglicensestateprovince), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(ExchangeRate), CDSBankingAccountInfo.FieldNo(ExchangeRate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_expirydate), CDSBankingAccountInfo.FieldNo(sr_expirydate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_firstname), CDSBankingAccountInfo.FieldNo(sr_firstname), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_frequencyother), CDSBankingAccountInfo.FieldNo(sr_frequencyother), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(ImportSequenceNumber), CDSBankingAccountInfo.FieldNo(ImportSequenceNumber), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_keepitsecret), CDSBankingAccountInfo.FieldNo(sr_keepitsecret), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_lastname), CDSBankingAccountInfo.FieldNo(sr_lastname), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);


        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_licenseeid), CDSBankingAccountInfo.FieldNo(sr_licenseeid), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(TransactionCurrencyId), CDSBankingAccountInfo.FieldNo(TransactionCurrencyId), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);

        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_phonenumber), CDSBankingAccountInfo.FieldNo(sr_phonenumber), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_routingnumber), CDSBankingAccountInfo.FieldNo(sr_routingnumber), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_salonid), CDSBankingAccountInfo.FieldNo(sr_salonid), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_socialsecuritynumber), CDSBankingAccountInfo.FieldNo(sr_socialsecuritynumber), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_stateprovince), CDSBankingAccountInfo.FieldNo(sr_stateprovince), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(statuscode), CDSBankingAccountInfo.FieldNo(statuscode), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_studioid), CDSBankingAccountInfo.FieldNo(sr_studioid), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(TimeZoneRuleVersionNumber), CDSBankingAccountInfo.FieldNo(TimeZoneRuleVersionNumber), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(UTCConversionTimeZoneCode), CDSBankingAccountInfo.FieldNo(UTCConversionTimeZoneCode), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(VersionNumber), CDSBankingAccountInfo.FieldNo(VersionNumber), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_zippostalcode), CDSBankingAccountInfo.FieldNo(sr_zippostalcode), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_StripePaymentMethodId), CDSBankingAccountInfo.FieldNo(sr_StripePaymentMethodId), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_StripeCustomerId), CDSBankingAccountInfo.FieldNo(sr_StripeCustomerId), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_StripeSetupIntentId), CDSBankingAccountInfo.FieldNo(sr_StripeSetupIntentId), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_StripeSecret), CDSBankingAccountInfo.FieldNo(sr_StripeSecret), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_OneTimePayment), CDSBankingAccountInfo.FieldNo(sr_OneTimePayment), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(sr_SyncedToBC), CDSBankingAccountInfo.FieldNo(sr_SyncedToBC), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo("BC Cust. Bank Account"), CDSBankingAccountInfo.FieldNo(sr_BCCustomerBankAccountCode), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);//SRBC-432 15042026
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(CreatedBy), CDSBankingAccountInfo.FieldNo(CreatedBy), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(CreatedOn), CDSBankingAccountInfo.FieldNo(CreatedOn), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(ModifiedBy), CDSBankingAccountInfo.FieldNo(ModifiedBy), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo(ModifiedOn), CDSBankingAccountInfo.FieldNo(ModifiedOn), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        //SRBC-493 Start
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo("Stripe Finger Print ID"), CDSBankingAccountInfo.FieldNo(sr_stripefingerprint), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo("Status Reason"), CDSBankingAccountInfo.FieldNo(sr_StripeVerificationStatusReason), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo("Status Description"), CDSBankingAccountInfo.FieldNo(sr_StripeMessage), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo("Stripe Account Status"), CDSBankingAccountInfo.FieldNo(sr_MandateStatus), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, BankingAccInfo.FieldNo("Stripe Verification Status"), CDSBankingAccountInfo.FieldNo(sr_StripeVerificationStatus), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        //SRBC-493 End
        RecreateJobQueueEntryFromIntTableMapping(IntegrationTableMapping, 1, ShouldRecreateJobQueueEntry, 0);
    end;

    //"CDS sr_agreementschedule" <--> "Agreement Schedule" Mappings
    local procedure AddAgreementScheduleMapping(IntegrationTableMappingName: Code[20]; ShouldRecreateJobQueueEntry: Boolean)
    var
        IntegrationTableMapping: Record "Integration Table Mapping";
        IntegrationFieldMapping: Record "Integration Field Mapping";
        CdsAgreementSchedule: Record "CDS sr_agreementschedule";
        AgreementSchedule: Record "Agreement Schedule";
    begin
        InsertIntegrationTableMapping(
          IntegrationTableMapping, IntegrationTableMappingName,
          Database::"Agreement Schedule", Database::"CDS sr_agreementschedule",
          CdsAgreementSchedule.FieldNo(sr_agreementscheduleId), CdsAgreementSchedule.FieldNo(ModifiedOn),
          '', '', false);

        IntegrationTableMapping.SetIntegrationTableFilter(
          GetTableFilterFromView(Database::"CDS sr_agreementschedule", CdsAgreementSchedule.TableCaption(), CdsAgreementSchedule.GetView()));
        IntegrationTableMapping.Modify;

        InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo(sr_agreementscheduleId), CdsAgreementSchedule.FieldNo(sr_agreementscheduleId), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo(sr_agreementid), CdsAgreementSchedule.FieldNo(sr_agreementid), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo(sr_feeduedate), CdsAgreementSchedule.FieldNo(sr_feeduedate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo(sr_from), CdsAgreementSchedule.FieldNo(sr_from), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo(sr_name), CdsAgreementSchedule.FieldNo(sr_name), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo(sr_to), CdsAgreementSchedule.FieldNo(sr_to), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo(sr_weeklylicensefee), CdsAgreementSchedule.FieldNo(sr_weeklylicensefee), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo(sr_weeklylicensefee_Base), CdsAgreementSchedule.FieldNo(sr_weeklylicensefee_Base), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo(new_abatementfee), CdsAgreementSchedule.FieldNo(sr_abatementfee), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo(new_abatementfee_Base), CdsAgreementSchedule.FieldNo(sr_abatementfee_Base), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo(sr_IsLastRow), CdsAgreementSchedule.FieldNo(sr_IsLastRow), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo("CRM Renewal"), CdsAgreementSchedule.FieldNo(sr_renewedfromcrm), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo(sr_renewalLADocuSign), CdsAgreementSchedule.FieldNo(sr_renewalLADocuSign), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);//SRBC-405 
        InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo(Sequence), CdsAgreementSchedule.FieldNo(sr_SequenceNo), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);//SRBC-498
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo(CreatedBy), CdsAgreementSchedule.FieldNo(CreatedBy), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo(CreatedOn), CdsAgreementSchedule.FieldNo(CreatedOn), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo(ModifiedBy), CdsAgreementSchedule.FieldNo(ModifiedBy), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, AgreementSchedule.FieldNo(ModifiedOn), CdsAgreementSchedule.FieldNo(ModifiedOn), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);

        RecreateJobQueueEntryFromIntTableMapping(IntegrationTableMapping, 1, ShouldRecreateJobQueueEntry, 0);
    end;

    //"CDS sr_payment" <--> "Payments SR BC"
    local procedure AddPaymentsSRBCMapping(IntegrationTableMappingName: Code[20]; ShouldRecreateJobQueueEntry: Boolean)
    var
        IntegrationTableMapping: Record "Integration Table Mapping";
        IntegrationFieldMapping: Record "Integration Field Mapping";
        Dataversepayment: Record "CDS sr_payment";
        PaymentSRBC: Record "Payments SR BC";
    begin
        InsertIntegrationTableMapping(
          IntegrationTableMapping, IntegrationTableMappingName,
          Database::"Payments SR BC", Database::"CDS sr_payment",
          Dataversepayment.FieldNo(sr_paymentId), Dataversepayment.FieldNo(ModifiedOn),
          '', '', false);

        IntegrationTableMapping.SetIntegrationTableFilter(
          GetTableFilterFromView(Database::"CDS sr_payment", Dataversepayment.TableCaption(), Dataversepayment.GetView()));
        IntegrationTableMapping.Modify();


        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentSRBC.FieldNo(sr_paymentId), Dataversepayment.FieldNo(sr_paymentId), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);

        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentSRBC.FieldNo(sr_amount), Dataversepayment.FieldNo(sr_amount), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);

        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentSRBC.FieldNo(sr_amount_Base), Dataversepayment.FieldNo(sr_amount_Base), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);

        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentSRBC.FieldNo(sr_chargeid), Dataversepayment.FieldNo(sr_chargeid), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);

        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentSRBC.FieldNo(sr_name), Dataversepayment.FieldNo(sr_name), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);

        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentSRBC.FieldNo(sr_payment_id), Dataversepayment.FieldNo(sr_payment_id), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);

        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentSRBC.FieldNo(sr_studio), Dataversepayment.FieldNo(sr_studio), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentSRBC.FieldNo(sr_paidon), Dataversepayment.FieldNo(sr_paidon), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentSRBC.FieldNo(sr_agreementid), Dataversepayment.FieldNo(sr_agreementid), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentSRBC.FieldNo(sr_licenseID), Dataversepayment.FieldNo(sr_licenseeid), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentSRBC.FieldNo(sr_prospectid), Dataversepayment.FieldNo(sr_prospectid), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentSRBC.FieldNo(sr_AmountShare), Dataversepayment.FieldNo(sr_AmountShare), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentSRBC.FieldNo(sr_DocusignPaymentType), Dataversepayment.FieldNo(sr_DocusignPaymentType), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentSRBC.FieldNo(IsLastRow), Dataversepayment.FieldNo(sr_IsLastRow), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentSRBC.FieldNo("Studio Modification Deposit"), Dataversepayment.FieldNo(sr_StudioModificationSecurityDeposit), IntegrationFieldMapping.Direction::FromIntegrationTable, '', true, false);//SRBC-380
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentSRBC.FieldNo(sr_paidontext), Dataversepayment.FieldNo(sr_paidontext), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);//SRBC-406

        // InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentSRBC.FieldNo(ModifiedOn), Dataversepayment.FieldNo(ModifiedOn), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        RecreateJobQueueEntryFromIntTableMapping(IntegrationTableMapping, 1, ShouldRecreateJobQueueEntry, 0);
    end;
    //AddEpaymentScheduleMapping
    local procedure AddEpaymentScheduleMapping(IntegrationTableMappingName: Code[20]; ShouldRecreateJobQueueEntry: Boolean)
    var
        IntegrationTableMapping: Record "Integration Table Mapping";
        IntegrationFieldMapping: Record "Integration Field Mapping";
        CDSAutoepayment: Record "CDS sr_autoepayment";
        EpaymentSchedule: Record "E Payment Schedule";
    begin
        InsertIntegrationTableMapping(
          IntegrationTableMapping, IntegrationTableMappingName,
          Database::"E Payment Schedule", Database::"CDS sr_autoepayment",
          CDSAutoepayment.FieldNo(sr_autoepaymentId), CDSAutoepayment.FieldNo(ModifiedOn),
          '', '', false);

        IntegrationTableMapping.SetIntegrationTableFilter(
          GetTableFilterFromView(Database::"CDS sr_autoepayment", CDSAutoepayment.TableCaption(), CDSAutoepayment.GetView()));
        IntegrationTableMapping.Modify;
        //SRBC-349 - Start
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo("Auto Epayment CRM ID"), CDSAutoepayment.FieldNo(sr_autoepaymentId), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);//SRBC-349 //SRBC-421
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo("Banking Account Info"), CDSAutoepayment.FieldNo(sr_accountid), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo("Entry No."), CDSAutoepayment.FieldNo(sr_BCEntryNo), IntegrationFieldMapping.Direction::ToIntegrationTable, '', true, false);//SRBC-421 JSG 18092925
        //InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo(Licensee), CDSAutoCharge.FieldNo(), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo("Agreement ID"), CDSAutoepayment.FieldNo(sr_agreementid), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo("Start Date"), CDSAutoepayment.FieldNo(sr_paymentstartdate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo("End Date"), CDSAutoepayment.FieldNo(sr_paymentenddate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo(Amount), CDSAutoepayment.FieldNo(sr_amount), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo(sr_ConvenienceFee), CDSAutoepayment.FieldNo(sr_ConvenienceFee), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo(sr_TotalAmount), CDSAutoepayment.FieldNo(sr_TotalAmount), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo(sr_IsBC), CDSAutoepayment.FieldNo(sr_IsBC), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo(sr_IsCRM), CDSAutoepayment.FieldNo(sr_IsCRM), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo(Frequency), CDSAutoepayment.FieldNo(sr_FrequencyofCharge), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo(Description), CDSAutoepayment.FieldNo(sr_description), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo(Inactive), CDSAutoepayment.FieldNo(sr_Inactive), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        //InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo("License ID"), CDSAutoepayment.FieldNo(sr_licenseids), IntegrationFieldMapping.Direction::Bidirectional, '', true, false); //SRBC-349 - NU - 20260627
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo("License ID"), CDSAutoepayment.FieldNo(sr_payorlicenseeid), IntegrationFieldMapping.Direction::Bidirectional, '', true, false); //SRBC-349 - NU - 20260627 //SRBC-421
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo("Last Charged Date"), CDSAutoepayment.FieldNo(sr_lastposteddate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo(sr_IsRecurring), CDSAutoepayment.FieldNo(sr_IsRecurring), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo("Next Charge Date"), CDSAutoepayment.FieldNo(sr_nextpayment), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo(Payer), CDSAutoepayment.FieldNo(sr_newpayorlicenseeid), IntegrationFieldMapping.Direction::Bidirectional, '', true, false); //SRBC-349 - NU - 20260627
        //SRBC-421 Start
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo("Week Day"), CDSAutoepayment.FieldNo(sr_WeekDays), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo("Due Day"), CDSAutoepayment.FieldNo(sr_dueday), IntegrationFieldMapping.Direction::Bidirectional, '', true, false); //SRBC-421 JSG 15092925
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo("Month Day"), CDSAutoepayment.FieldNo(sr_MonthDay), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo("Month Name"), CDSAutoepayment.FieldNo(sr_MonthName), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        //SRBC-421 End
        //SRBC-349 - End
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo("Payment For"), CDSAutoepayment.FieldNo("sr_PaymentFor"), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);//SRBC-473 -28012026
        InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo("Payment For Id"), CDSAutoepayment.FieldNo("sr_PaymentFor"), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);//SRBC-473 -29042026
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo("Payment For"), CDSAutoepayment.FieldNo(sr_PaymentFor), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);//SRBC-473 04052026
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo(CreatedOn), CDSAutoepayment.FieldNo(CreatedOn), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo(ModifiedBy), CDSAutoepayment.FieldNo(ModifiedBy), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, EpaymentSchedule.FieldNo(ModifiedOn), CDSAutoepayment.FieldNo(ModifiedOn), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        RecreateJobQueueEntryFromIntTableMapping(IntegrationTableMapping, 1, ShouldRecreateJobQueueEntry, 0);
    end;


    //AddACHPayment
    local procedure AddACHPaymentMapping(IntegrationTableMappingName: Code[20]; ShouldRecreateJobQueueEntry: Boolean)
    var
        IntegrationTableMapping: Record "Integration Table Mapping";
        IntegrationFieldMapping: Record "Integration Field Mapping";
        CDSACHPayment: Record "CDS sr_achpayment";
        ACHPayment: Record "ACH Payment List";
    begin
        InsertIntegrationTableMapping(
          IntegrationTableMapping, IntegrationTableMappingName,
          Database::"ACH Payment List", Database::"CDS sr_achpayment",
          CDSACHPayment.FieldNo(sr_achpaymentId), CDSACHPayment.FieldNo(ModifiedOn),
          '', '', false);

        IntegrationTableMapping.SetIntegrationTableFilter(
          GetTableFilterFromView(Database::"CDS sr_autoepayment", CDSACHPayment.TableCaption(), CDSACHPayment.GetView()));
        IntegrationTableMapping.Modify;


        InsertIntegrationFieldMapping(IntegrationTableMappingName, ACHPayment.FieldNo("ACH Payments ID"), CDSACHPayment.FieldNo(sr_achpaymentId), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, ACHPayment.FieldNo("Agreement ID"), CDSACHPayment.FieldNo(sr_Agreement), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);

        InsertIntegrationFieldMapping(IntegrationTableMappingName, ACHPayment.FieldNo("Bank Account Info ID"), CDSACHPayment.FieldNo(sr_BankAccount), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, ACHPayment.FieldNo("License ID"), CDSACHPayment.FieldNo(sr_Licensee), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, ACHPayment.FieldNo("Authorized E-Payment Amount"), CDSACHPayment.FieldNo(sr_AuthorizedEPaymentAmount), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, ACHPayment.FieldNo("Authorized E-Payment Frequency"), CDSACHPayment.FieldNo(sr_AuthorizedEPaymentFrequencyMain), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, ACHPayment.FieldNo(sr_authorizedepaymentstartdate), CDSACHPayment.FieldNo(sr_authorizedepaymentstartdate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        // InsertIntegrationFieldMapping(IntegrationTableMappingName, ACHPayment.FieldNo("Payment For"), CDSACHPayment.FieldNo("sr_PaymentFor"), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);//SRBC-473 04052026
        InsertIntegrationFieldMapping(IntegrationTableMappingName, ACHPayment.FieldNo("Payment For Id"), CDSACHPayment.FieldNo("sr_PaymentFor"), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);//SRBC-473 -29042026

        RecreateJobQueueEntryFromIntTableMapping(IntegrationTableMapping, 1, ShouldRecreateJobQueueEntry, 0);
    end;

    //PaymentPlan
    local procedure AddPaymentPlanMapping(IntegrationTableMappingName: Code[20]; ShouldRecreateJobQueueEntry: Boolean)
    var
        IntegrationTableMapping: Record "Integration Table Mapping";
        IntegrationFieldMapping: Record "Integration Field Mapping";
        CDSPaymentPlan: Record "CDS sr_AgreementPaymentPlan";
        PaymentPlan: Record "Agreement Payment Plan";
    begin
        InsertIntegrationTableMapping(
          IntegrationTableMapping, IntegrationTableMappingName,
          Database::"Agreement Payment Plan", Database::"CDS sr_AgreementPaymentPlan",
          CDSPaymentPlan.FieldNo(sr_AgreementPaymentPlanId), CDSPaymentPlan.FieldNo(ModifiedOn),
          '', '', false);

        IntegrationTableMapping.SetIntegrationTableFilter(
          GetTableFilterFromView(Database::"CDS sr_AgreementPaymentPlan", CDSPaymentPlan.TableCaption(), CDSPaymentPlan.GetView()));
        IntegrationTableMapping.Modify;


        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentPlan.FieldNo(sr_AgreementPaymentPlanId), CDSPaymentPlan.FieldNo(sr_AgreementPaymentPlanId), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentPlan.FieldNo(sr_Agreement), CDSPaymentPlan.FieldNo(sr_Agreement), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentPlan.FieldNo(sr_EnvelopID), CDSPaymentPlan.FieldNo(sr_EnvelopID), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentPlan.FieldNo(sr_EstimatedPlanCompletionDate), CDSPaymentPlan.FieldNo(sr_EstimatedPlanCompletionDate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentPlan.FieldNo(sr_LicThirdPartyEnteringPay), CDSPaymentPlan.FieldNo(sr_LicenseeThirdPartyEnteringPaymentPlan), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentPlan.FieldNo(sr_PaymentPlanStatus), CDSPaymentPlan.FieldNo(sr_PaymentPlanStatus), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentPlan.FieldNo(sr_PlanStartDate), CDSPaymentPlan.FieldNo(sr_PlanStartDate), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentPlan.FieldNo(sr_TotalWeeklyPaymentAmount), CDSPaymentPlan.FieldNo(sr_TotalWeeklyPaymentAmount), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentPlan.FieldNo(sr_WeeklyAdditionalPaymentAmt), CDSPaymentPlan.FieldNo(sr_WeeklyAdditionalPaymentAmount), IntegrationFieldMapping.Direction::Bidirectional, '', true, false);
        InsertIntegrationFieldMapping(IntegrationTableMappingName, PaymentPlan.FieldNo(sr_typeofpaymentplan), CDSPaymentPlan.FieldNo(sr_typeofpaymentplan), IntegrationFieldMapping.Direction::Bidirectional, '', true, false); //SRBC-409

        RecreateJobQueueEntryFromIntTableMapping(IntegrationTableMapping, 1, ShouldRecreateJobQueueEntry, 0);
    end;



    //MSFT 

    //Setfilter on integration table
    local procedure GetTableFilterFromView(TableID: Integer; Caption: Text; View: Text): Text
    var
        FilterBuilder: FilterPageBuilder;
    begin
        FilterBuilder.AddTable(Caption, TableID);
        FilterBuilder.SetView(Caption, View);
        exit(FilterBuilder.GetView(Caption, true));
    end;

    procedure InsertIntegrationFieldMapping(IntegrationTableMappingName: Code[20]; TableFieldNo: Integer; IntegrationTableFieldNo: Integer; SynchDirection: Option; ConstValue: Text; ValidateField: Boolean; ValidateIntegrationTableField: Boolean)
    var
        IntegrationFieldMapping: Record "Integration Field Mapping";
    begin
        IntegrationFieldMapping.CreateRecord(IntegrationTableMappingName, TableFieldNo, IntegrationTableFieldNo, SynchDirection,
            ConstValue, ValidateField, ValidateIntegrationTableField);
    end;

    //Create Default integration table mappings
    local procedure InsertIntegrationTableMapping(var IntegrationTableMapping: Record "Integration Table Mapping"; MappingName: Code[20]; TableNo: Integer; IntegrationTableNo: Integer; IntegrationTableUIDFieldNo: Integer; IntegrationTableModifiedFieldNo: Integer; TableConfigTemplateCode: Code[10]; IntegrationTableConfigTemplateCode: Code[10]; SynchOnlyCoupledRecords: Boolean)
    begin
        IntegrationTableMapping.CreateRecord(MappingName, TableNo, IntegrationTableNo, IntegrationTableUIDFieldNo, IntegrationTableModifiedFieldNo, TableConfigTemplateCode, IntegrationTableConfigTemplateCode, SynchOnlyCoupledRecords, IntegrationTableMapping.Direction::Bidirectional, IntegrationTablePrefixTok);
    end;

    local procedure InsertFromIntegrationTableMapping(var IntegrationTableMapping: Record "Integration Table Mapping"; MappingName: Code[20]; TableNo: Integer; IntegrationTableNo: Integer; IntegrationTableUIDFieldNo: Integer; IntegrationTableModifiedFieldNo: Integer; TableConfigTemplateCode: Code[10]; IntegrationTableConfigTemplateCode: Code[10]; SynchOnlyCoupledRecords: Boolean)
    begin
        IntegrationTableMapping.CreateRecord(MappingName, TableNo, IntegrationTableNo, IntegrationTableUIDFieldNo, IntegrationTableModifiedFieldNo, TableConfigTemplateCode, IntegrationTableConfigTemplateCode, SynchOnlyCoupledRecords, IntegrationTableMapping.Direction::FromIntegrationTable, IntegrationTablePrefixTok);
    end;

    local procedure InsertToIntegrationTableMapping(var IntegrationTableMapping: Record "Integration Table Mapping"; MappingName: Code[20]; TableNo: Integer; IntegrationTableNo: Integer; IntegrationTableUIDFieldNo: Integer; IntegrationTableModifiedFieldNo: Integer; TableConfigTemplateCode: Code[10]; IntegrationTableConfigTemplateCode: Code[10]; SynchOnlyCoupledRecords: Boolean)
    begin
        IntegrationTableMapping.CreateRecord(MappingName, TableNo, IntegrationTableNo, IntegrationTableUIDFieldNo, IntegrationTableModifiedFieldNo, TableConfigTemplateCode, IntegrationTableConfigTemplateCode, SynchOnlyCoupledRecords, IntegrationTableMapping.Direction::ToIntegrationTable, IntegrationTablePrefixTok);
    end;

    local procedure RecreateJobQueueEntryFromIntTableMapping(IntegrationTableMapping: Record "Integration Table Mapping"; IntervalInMinutes: Integer; ShouldRecreateJobQueueEntry: Boolean; InactivityTimeoutPeriod: Integer)
    var
        JobQueueEntry: Record "Job Queue Entry";
    begin
        JobQueueEntry.SetRange("Object Type to Run", JobQueueEntry."Object Type to Run"::Codeunit);
        JobQueueEntry.SetRange("Object ID to Run", Codeunit::"Integration Synch. Job Runner");
        JobQueueEntry.SetRange("Record ID to Process", IntegrationTableMapping.RecordId);
        JobQueueEntry.DeleteTasks();

        JobQueueEntry.InitRecurringJob(IntervalInMinutes);
        JobQueueEntry."Object Type to Run" := JobQueueEntry."Object Type to Run"::Codeunit;
        JobQueueEntry."Object ID to Run" := Codeunit::"Integration Synch. Job Runner";
        JobQueueEntry."Record ID to Process" := IntegrationTableMapping.RecordId;
        JobQueueEntry."Run in User Session" := false;
        JobQueueEntry.Description :=
          CopyStr(StrSubstNo(JobQueueEntryNameTok, IntegrationTableMapping.Name, 'Dataverse'), 1, MaxStrLen(JobQueueEntry.Description));
        JobQueueEntry."Maximum No. of Attempts to Run" := 10;
        JobQueueEntry.Status := JobQueueEntry.Status::Ready;
        JobQueueEntry."Rerun Delay (sec.)" := 30;
        JobQueueEntry."Inactivity Timeout Period" := InactivityTimeoutPeriod;
        if ShouldRecreateJobQueueEntry then
            Codeunit.Run(Codeunit::"Job Queue - Enqueue", JobQueueEntry)
        else
            JobQueueEntry.Insert(true);
    end;
    //SRBC-500 Start
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Outlook Synch. Type Conv", OnBeforeTextToDate, '', false, false)]
    local procedure "Outlook Synch. Type Conv_OnBeforeTextToDate"(InputText: Text; var DateVar: Date; UseLocalTime: Boolean; var IsConverted: Boolean; var IsHandled: Boolean)
    begin
        if InputText = '' then begin
            IsConverted := true;
            DateVar := 0D;
            IsHandled := true;
        end;
    end;
    //SRBC-500 End
}
