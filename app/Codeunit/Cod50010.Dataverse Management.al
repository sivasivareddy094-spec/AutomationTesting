//Created Custom Codeunit for CRM CUSTOM field to BC CUSTOM field Integration Table and Field mappings
codeunit 50010 "Dataverse Management"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CDS Setup Defaults", 'OnAfterResetContactContactMapping', '', false, false)]
    local procedure HandleOnAfterResetContactContactMapping(IntegrationTableMappingName: Code[20])
    var
        CRMContact: Record "CRM Contact";
        Contact: Record Contact;
        IntegrationFieldMapping: Record "Integration Field Mapping";
        CDSSetupDefault: Codeunit "CDS Setup Defaults";
    begin
        IntegrationFieldMapping.CreateRecord(
            IntegrationTableMappingName,
            Contact.FieldNo("CRM Contact ID"),
            CRMContact.FieldNo(ContactId),
            IntegrationFieldMapping.Direction::FromIntegrationTable,
            '', true, false);

    end;
    //HandleOnAfterResetCustomerAccountMapping
    [EventSubscriber(ObjectType::Table, Database::"CDS sr_accountledger", 'OnBeforeInsertEvent', '', true, true)]
    local procedure CdsaccountledgerOnBeforeInsertEvent(var Rec: Record "CDS sr_accountledger"; RunTrigger: Boolean)
    var
        CDSAL: Record "CDS sr_accountledger";
    begin
        // CDSAL.Reset();
        // CDSAL.SetRange(sr_bccustomerledgerentryno, Rec.sr_bccustomerledgerentryno);
        // if CDSAL.FindFirst() then begin
        //     //if GuiAllowed then
        //     //Error('sr_accountledger table already have a record with BC Entry No. %1', Rec.sr_bccustomerledgerentryno);
        //     CDSAL.Delete();
        // end;
    end;

    [EventSubscriber(ObjectType::Table, Database::"CDS sr_accountledger", 'OnBeforeModifyEvent', '', true, true)]
    local procedure CdsAccountledgerOnBeforeModifyEvent(var Rec: Record "CDS sr_accountledger"; RunTrigger: Boolean)
    var

    begin


    end;


    [EventSubscriber(ObjectType::Table, Database::"CDS sr_accountledger", 'OnAfterModifyEvent', '', true, true)]
    local procedure CdsAccountledgerOnAfterModify(var Rec: Record "CDS sr_accountledger"; RunTrigger: Boolean)
    var
        CLE: Record "Cust. Ledger Entry";
    begin
        if not CLE.get(Rec.sr_bccustomerledgerentryno) then
            exit;
        if Rec.sr_Deposited then begin
            cle.validate(sr_Deposited, rec.sr_Deposited);
            cle.Modify();
        end;

    end;

    [EventSubscriber(ObjectType::Table, Database::"CDS sr_agreement", 'OnAfterInsertEvent', '', true, true)]
    local procedure CdsagreementOnAfterInsertEvent(var Rec: Record "CDS sr_agreement"; RunTrigger: Boolean)
    var
        CDSsragreement: Record "CDS sr_agreement";
        JQEVENTS: Codeunit "Job Queue Events";
    begin
        // Clear(JQEVENTS);
        // JQEVENTS.RestartCDSAgreementsJQ();
    end;

    [EventSubscriber(ObjectType::Table, Database::"CDS sr_agreement", 'OnAfterModifyEvent', '', true, true)]
    local procedure CdsagreementOnAfterModifyEvent(var Rec: Record "CDS sr_agreement"; RunTrigger: Boolean)
    var
        CDSAL: Record "CDS sr_accountledger";
        JQEVENTS: Codeunit "Job Queue Events";
        Agreements: Record Agreements;
        cdsagreementpage: Page "Agreement - Dataverse";
    begin
        Clear(JQEVENTS);
        JQEVENTS.RestartCDSAgreementsJQ();
        //Clear(cdsagreementpage);
        // cdsagreementpage.Activate();
        // cdsagreementpage.Update(true);
        // Agreements.Reset();
        // if Agreements.Get(Rec.sr_agreementId) then begin
        //     Agreements."Current Agreement Start Date" := Rec.sr_currentagreementstartdate;
        //     Agreements."Current Agreement End Date" := Rec.sr_currentagreementenddate;
        //     Agreements.modify;
        // end;
    end;

    // [EventSubscriber(ObjectType::Table, Database::"CDS sr_autocharge", 'OnAfterInsertEvent', '', true, true)]
    // local procedure CDSsrautochargeOnAfterInsertEvent(var Rec: Record "CDS sr_autocharge"; RunTrigger: Boolean)
    // var
    //     ReccCharges: Record "Recurring Charges";
    // begin
    //     if Rec.sr_autochargeId <> '' then begin
    //         ReccCharges.Reset();
    //         ReccCharges.SetRange("Entry No.", Rec.new_SrBCEntryNo);
    //         if ReccCharges.FindFirst() then begin
    //             ReccCharges.Validate("AutoCharge ID", Rec.sr_autochargeId);
    //             ReccCharges.Modify();
    //         end;
    //     end;

    // end;
}