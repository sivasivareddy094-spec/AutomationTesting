codeunit 50005 "Salon Code Management"
{
    procedure CustmerWiseStudioListUpdate(Var Rec: Record Customer)
    var

        Agreement_Rec: Record Agreements;
        DefaulatDimensionValue_rec: Record "Default Dimension";
        StudioRec: Record Studio;
        StudioCustomerList_Rec: Record "Studio List Customer Wise";
        StudioShowList: Page "Studio List Customer";
        StudioList_Customer_Rec: Record "Studio List Customer Wise";
        StudionListCUstomerRec: Record "Studio List Customer Wise";
    begin
        StudioCustomerList_Rec.Reset();
        StudioCustomerList_Rec.SetRange(AgridID, Rec."CRM Agreement ID");
        if not StudioCustomerList_Rec.FindFirst() then begin
            Agreement_Rec.Reset();
            Agreement_Rec.SetRange("Agreement ID", Rec."CRM Agreement ID");
            if Agreement_Rec.FindFirst() then begin
                if Format(Agreement_Rec."Studio 1") <> '' then begin
                    if StudioRec.Get(Agreement_Rec."Studio 1") then begin
                        StudioCustomerList_Rec.Init();
                        StudioCustomerList_Rec.sr_StudioId := StudioRec.sr_StudioId;
                        StudioCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        StudioCustomerList_Rec.sr_studio_number := StudioRec.sr_studio_number;
                        StudioCustomerList_Rec.sr_Name := StudioRec.sr_Name;
                        StudioCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Studio 2") <> '' then begin
                    if StudioRec.Get(Agreement_Rec."Studio 2") then begin
                        StudioCustomerList_Rec.Init();
                        StudioCustomerList_Rec.sr_StudioId := StudioRec.sr_StudioId;
                        StudioCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        StudioCustomerList_Rec.sr_studio_number := StudioRec.sr_studio_number;
                        StudioCustomerList_Rec.sr_Name := StudioRec.sr_Name;
                        StudioCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Studio 3") <> '' then begin
                    if StudioRec.Get(Agreement_Rec."Studio 3") then begin
                        StudioCustomerList_Rec.Init();
                        StudioCustomerList_Rec.sr_StudioId := StudioRec.sr_StudioId;
                        StudioCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        StudioCustomerList_Rec.sr_studio_number := StudioRec.sr_studio_number;
                        StudioCustomerList_Rec.sr_Name := StudioRec.sr_Name;
                        StudioCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Studio 4") <> '' then begin
                    if StudioRec.Get(Agreement_Rec."Studio 4") then begin
                        StudioCustomerList_Rec.Init();
                        StudioCustomerList_Rec.sr_StudioId := StudioRec.sr_StudioId;
                        StudioCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        StudioCustomerList_Rec.sr_studio_number := StudioRec.sr_studio_number;
                        StudioCustomerList_Rec.sr_Name := StudioRec.sr_Name;
                        StudioCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Studio 5") <> '' then begin
                    if StudioRec.Get(Agreement_Rec."Studio 5") then begin
                        StudioCustomerList_Rec.Init();
                        StudioCustomerList_Rec.sr_StudioId := StudioRec.sr_StudioId;
                        StudioCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        StudioCustomerList_Rec.sr_studio_number := StudioRec.sr_studio_number;
                        StudioCustomerList_Rec.sr_Name := StudioRec.sr_Name;
                        StudioCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Studio 6") <> '' then begin
                    if StudioRec.Get(Agreement_Rec."Studio 6") then begin
                        StudioCustomerList_Rec.Init();
                        StudioCustomerList_Rec.sr_StudioId := StudioRec.sr_StudioId;
                        StudioCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        StudioCustomerList_Rec.sr_studio_number := StudioRec.sr_studio_number;
                        StudioCustomerList_Rec.sr_Name := StudioRec.sr_Name;
                        StudioCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Studio 7") <> '' then begin
                    if StudioRec.Get(Agreement_Rec."Studio 7") then begin
                        StudioCustomerList_Rec.Init();
                        StudioCustomerList_Rec.sr_StudioId := StudioRec.sr_StudioId;
                        StudioCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        StudioCustomerList_Rec.sr_studio_number := StudioRec.sr_studio_number;
                        StudioCustomerList_Rec.sr_Name := StudioRec.sr_Name;
                        StudioCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Studio 8") <> '' then begin
                    if StudioRec.Get(Agreement_Rec."Studio 8") then begin
                        StudioCustomerList_Rec.Init();
                        StudioCustomerList_Rec.sr_StudioId := StudioRec.sr_StudioId;
                        StudioCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        StudioCustomerList_Rec.sr_studio_number := StudioRec.sr_studio_number;
                        StudioCustomerList_Rec.sr_Name := StudioRec.sr_Name;
                        StudioCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Studio 9") <> '' then begin
                    if StudioRec.Get(Agreement_Rec."Studio 9") then begin
                        StudioCustomerList_Rec.Init();
                        StudioCustomerList_Rec.sr_StudioId := StudioRec.sr_StudioId;
                        StudioCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        StudioCustomerList_Rec.sr_studio_number := StudioRec.sr_studio_number;
                        StudioCustomerList_Rec.sr_Name := StudioRec.sr_Name;
                        StudioCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Studio 10") <> '' then begin
                    if StudioRec.Get(Agreement_Rec."Studio 10") then begin
                        StudioCustomerList_Rec.Init();
                        StudioCustomerList_Rec.sr_StudioId := StudioRec.sr_StudioId;
                        StudioCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        StudioCustomerList_Rec.sr_studio_number := StudioRec.sr_studio_number;
                        StudioCustomerList_Rec.sr_Name := StudioRec.sr_Name;
                        StudioCustomerList_Rec.Insert(True);
                    end;
                end;
            end;
            StudioList_Customer_Rec.Reset();
            StudioList_Customer_Rec.SetRange(AgridID, Rec."CRM Agreement ID");
            if StudioList_Customer_Rec.FindSet() then begin
                Clear(StudioShowList);
                StudioShowList.SetTableView(StudioList_Customer_Rec);
                StudioShowList.Run();
            end;
        end
        else begin
            StudioList_Customer_Rec.Reset();
            StudioList_Customer_Rec.SetRange(AgridID, Rec."CRM Agreement ID");
            if StudioList_Customer_Rec.FindSet() then begin
                Clear(StudioShowList);
                StudioShowList.SetTableView(StudioList_Customer_Rec);
                StudioShowList.Run();
            end;
        end;
    end;

    procedure CustmerWiseLicenseListUpdate(Var Rec: Record Customer)
    var

        Agreement_Rec: Record Agreements;
        ContactRec: Record Contact;
        LicenseCustomerList_Rec: Record "License List Customer Wise";
        LicneseeShowList: Page "License List Customer";
        LicenseeList_Customer_Rec: Record "License List Customer Wise";

    begin
        LicenseCustomerList_Rec.Reset();
        LicenseCustomerList_Rec.SetRange(AgridID, Rec."CRM Agreement ID");
        if not LicenseCustomerList_Rec.FindFirst() then begin
            Agreement_Rec.Reset();
            Agreement_Rec.SetRange("Agreement ID", Rec."CRM Agreement ID");
            if Agreement_Rec.FindFirst() then begin
                if Format(Agreement_Rec."Licensee 1") <> '' then begin
                    ContactRec.Reset();
                    ContactRec.SetRange("CRM Contact ID", Format(Agreement_Rec."Licensee 1"));
                    if ContactRec.FindFirst() then begin
                        LicenseCustomerList_Rec.Init();
                        LicenseCustomerList_Rec.sr_LicenseId := ContactRec."CRM Contact ID";
                        LicenseCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        LicenseCustomerList_Rec.sr_License_number := ContactRec."No.";
                        LicenseCustomerList_Rec.sr_Name := ContactRec.Name;
                        LicenseCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Licensee 2") <> '' then begin
                    ContactRec.Reset();
                    ContactRec.SetRange("CRM Contact ID", Format(Agreement_Rec."Licensee 2"));
                    if ContactRec.FindFirst() then begin
                        LicenseCustomerList_Rec.Init();
                        LicenseCustomerList_Rec.sr_LicenseId := ContactRec."CRM Contact ID";
                        LicenseCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        LicenseCustomerList_Rec.sr_License_number := ContactRec."No.";
                        LicenseCustomerList_Rec.sr_Name := ContactRec.Name;
                        LicenseCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Licensee 3") <> '' then begin
                    ContactRec.Reset();
                    ContactRec.SetRange("CRM Contact ID", Agreement_Rec."Licensee 3");
                    if ContactRec.FindFirst() then begin
                        LicenseCustomerList_Rec.Init();
                        LicenseCustomerList_Rec.sr_LicenseId := ContactRec."CRM Contact ID";
                        LicenseCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        LicenseCustomerList_Rec.sr_License_number := ContactRec."No.";
                        LicenseCustomerList_Rec.sr_Name := ContactRec.Name;
                        LicenseCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Licensee 4") <> '' then begin
                    ContactRec.Reset();
                    ContactRec.SetRange("CRM Contact ID", Agreement_Rec."Licensee 4");
                    if ContactRec.FindFirst() then begin
                        LicenseCustomerList_Rec.Init();
                        LicenseCustomerList_Rec.sr_LicenseId := ContactRec."CRM Contact ID";
                        LicenseCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        LicenseCustomerList_Rec.sr_License_number := ContactRec."No.";
                        LicenseCustomerList_Rec.sr_Name := ContactRec.Name;
                        LicenseCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Licensee 5") <> '' then begin
                    ContactRec.Reset();
                    ContactRec.SetRange("CRM Contact ID", Agreement_Rec."Licensee 5");
                    if ContactRec.FindFirst() then begin
                        LicenseCustomerList_Rec.Init();
                        LicenseCustomerList_Rec.sr_LicenseId := ContactRec."CRM Contact ID";
                        LicenseCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        LicenseCustomerList_Rec.sr_License_number := ContactRec."No.";
                        LicenseCustomerList_Rec.sr_Name := ContactRec.Name;
                        LicenseCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Licensee 6") <> '' then begin
                    ContactRec.Reset();
                    ContactRec.SetRange("CRM Contact ID", Agreement_Rec."Licensee 6");
                    if ContactRec.FindFirst() then begin
                        LicenseCustomerList_Rec.Init();
                        LicenseCustomerList_Rec.sr_LicenseId := ContactRec."CRM Contact ID";
                        LicenseCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        LicenseCustomerList_Rec.sr_License_number := ContactRec."No.";
                        LicenseCustomerList_Rec.sr_Name := ContactRec.Name;
                        LicenseCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Licensee 7") <> '' then begin
                    ContactRec.Reset();
                    ContactRec.SetRange("CRM Contact ID", Agreement_Rec."Licensee 7");
                    if ContactRec.FindFirst() then begin
                        LicenseCustomerList_Rec.Init();
                        LicenseCustomerList_Rec.sr_LicenseId := ContactRec."CRM Contact ID";
                        LicenseCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        LicenseCustomerList_Rec.sr_License_number := ContactRec."No.";
                        LicenseCustomerList_Rec.sr_Name := ContactRec.Name;
                        LicenseCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Licensee 8") <> '' then begin
                    ContactRec.Reset();
                    ContactRec.SetRange("CRM Contact ID", Agreement_Rec."Licensee 8");
                    if ContactRec.FindFirst() then begin
                        LicenseCustomerList_Rec.Init();
                        LicenseCustomerList_Rec.sr_LicenseId := ContactRec."CRM Contact ID";
                        LicenseCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        LicenseCustomerList_Rec.sr_License_number := ContactRec."No.";
                        LicenseCustomerList_Rec.sr_Name := ContactRec.Name;
                        LicenseCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Licensee 9") <> '' then begin
                    ContactRec.Reset();
                    ContactRec.SetRange("CRM Contact ID", Agreement_Rec."Licensee 9");
                    if ContactRec.FindFirst() then begin
                        LicenseCustomerList_Rec.Init();
                        LicenseCustomerList_Rec.sr_LicenseId := ContactRec."CRM Contact ID";
                        LicenseCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        LicenseCustomerList_Rec.sr_License_number := ContactRec."No.";
                        LicenseCustomerList_Rec.sr_Name := ContactRec.Name;
                        LicenseCustomerList_Rec.Insert(True);
                    end;
                end;
                if Format(Agreement_Rec."Licensee 10") <> '' then begin
                    ContactRec.Reset();
                    ContactRec.SetRange("CRM Contact ID", Agreement_Rec."Licensee 10");
                    if ContactRec.FindFirst() then begin
                        LicenseCustomerList_Rec.Init();
                        LicenseCustomerList_Rec.sr_LicenseId := ContactRec."CRM Contact ID";
                        LicenseCustomerList_Rec.AgridID := Agreement_Rec."Agreement ID";
                        LicenseCustomerList_Rec.sr_License_number := ContactRec."No.";
                        LicenseCustomerList_Rec.sr_Name := ContactRec.Name;
                        LicenseCustomerList_Rec.Insert(True);
                    end;
                end;


            end;
            LicenseeList_Customer_Rec.Reset();
            LicenseeList_Customer_Rec.SetRange(AgridID, Rec."CRM Agreement ID");
            if LicenseeList_Customer_Rec.FindSet() then begin
                Clear(LicneseeShowList);
                LicneseeShowList.SetTableView(LicenseeList_Customer_Rec);
                LicneseeShowList.Run();
            end;
        end
        else begin
            LicenseeList_Customer_Rec.Reset();
            LicenseeList_Customer_Rec.SetRange(AgridID, Rec."CRM Agreement ID");
            if LicenseeList_Customer_Rec.FindSet() then begin
                Clear(LicneseeShowList);
                LicneseeShowList.SetTableView(LicenseeList_Customer_Rec);
                LicneseeShowList.Run();
            end;
        end;
    end;
}
