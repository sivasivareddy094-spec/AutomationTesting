//AM - 30062025 - do changes in InsertIntoDocEntry procedure in plave of 0 I used DocType_Enum::Quote to resolve the warinings
page 70002 "Posting Date Navigate"
{
    ApplicationArea = All;
    Caption = 'Update Posting Dates';
    PageType = Worksheet;
    UsageCategory = Tasks;
    AdditionalSearchTerms = 'find,search,analyze,navigate';
    Permissions = TableData 17 = rm,
                  TableData 21 = rm,
                  TableData 25 = rm,
                  TableData 32 = rm,
                  TableData 110 = rm,
                  TableData 111 = rm,
                  TableData 112 = rm,
                  TableData 113 = rm,
                  TableData 114 = rm,
                  TableData 115 = rm,
                  TableData 120 = rm,
                  TableData 121 = rm,
                  TableData 122 = rm,
                  TableData 123 = rm,
                  TableData 254 = rm,
                  TableData 271 = rm,
                  TableData 272 = rm,
                  TableData 379 = rm,
                  TableData 380 = rm,
                  TableData 5802 = rm,
                  TableData 7312 = rm,
                  TableData 7323 = rm;
    SaveValues = true;
    SourceTable = "Document Entry";
    SourceTableTemporary = true;
    DeleteAllowed = false;
    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General';

                field(DocNoFilter; DocNoFilter)
                {
                    Caption = 'Document No.';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Document No. field.';
                    trigger OnValidate()
                    begin
                        SetDocNo(DocNoFilter);
                        ContactType := ContactType::" ";
                        ContactNo := '';
                        ExtDocNo := '';
                        ClearTrackingInfo;
                        DocNoFilterOnAfterValidate;
                    end;
                }
                field(PostingDateFilter; PostingDateFilter)
                {
                    Caption = 'Posting Date';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Posting Date field.';
                    trigger OnValidate()
                    begin
                        SetPostingDate(PostingDateFilter);
                        ContactType := ContactType::" ";
                        ContactNo := '';
                        ExtDocNo := '';
                        ClearTrackingInfo;
                        PostingDateFilterOnAfterValida;
                    end;
                }
                field(UpdateDate_gDate; UpdateDate_gDate)
                {
                    Caption = 'Update Date';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Update Date field.';
                }
            }
            group(Source)
            {
                Caption = 'Source';
                field(DocType; DocType)
                {
                    Caption = 'Document Type';
                    Editable = false;
                    Enabled = DocTypeEnable;
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Document Type field.';
                }
                field(SourceType; SourceType)
                {
                    Caption = 'Source Type';
                    Editable = false;
                    Enabled = SourceTypeEnable;
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Source Type field.';
                }
                field(SourceNo; SourceNo)
                {
                    Caption = 'Source No.';
                    Editable = false;
                    Enabled = SourceNoEnable;
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Source No. field.';
                }
                field(SourceName; SourceName)
                {
                    Caption = 'Source Name';
                    Editable = false;
                    Enabled = SourceNameEnable;
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Source Name field.';
                }

            }
            repeater(group)
            {
                Editable = false;
                field("Entry No."; Rec."Entry No.")
                {
                    Visible = false;
                    ToolTip = 'Specifies the number of the entry, as assigned from the specified number series when the entry was created.';
                }
                field("Table ID"; Rec."Table ID")
                {
                    Visible = false;
                    ToolTip = 'Specifies the table ID.';
                }
                field("Table Name"; Rec."Table Name")
                {
                    ToolTip = 'Specifies the name of the table.';
                }
                field("No. of Records"; Rec."No. of Records")
                {
                    DrillDown = true;
                    ToolTip = 'Specifies the number of records in the table for upgrade.';
                    trigger OnDrillDown()
                    begin
                        ShowRecords;
                    end;
                }
            }
            group(External)
            {
                Caption = 'External';
                field(ContactType; ContactType)
                {
                    Caption = 'Business Contact Type';
                    OptionCaption = ' ,Vendor,Customer';
                    ToolTip = 'Specifies the value of the Business Contact Type field.';
                    trigger OnValidate()
                    begin
                        SetDocNo('');
                        SetPostingDate('');
                        ClearTrackingInfo;
                        ContactTypeOnAfterValidate;
                    end;
                }
                field(ContactNo; ContactNo)
                {
                    Caption = 'Business Contact No.';
                    ApplicationArea = all;
                    ToolTip = 'Specifies the value of the Business Contact No. field.';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        Vend: Record "Vendor";
                        Cust: Record "Customer";
                    begin
                        CASE ContactType OF
                            ContactType::Vendor:
                                IF PAGE.RUNMODAL(0, Vend) = ACTION::LookupOK THEN BEGIN
                                    Text := Vend."No.";
                                    EXIT(TRUE);
                                END;
                            ContactType::Customer:
                                IF PAGE.RUNMODAL(0, Cust) = ACTION::LookupOK THEN BEGIN
                                    Text := Cust."No.";
                                    EXIT(TRUE);
                                END;
                        END;
                    end;

                    trigger OnValidate()
                    begin
                        SetDocNo('');
                        SetPostingDate('');
                        ClearTrackingInfo;
                        ContactNoOnAfterValidate;
                    end;
                }
                field(ExtDocNo; ExtDocNo)
                {
                    Caption = 'Document No.';
                    ToolTip = 'Specifies the value of the Document No. field.';
                    trigger OnValidate()
                    begin
                        SetDocNo('');
                        SetPostingDate('');
                        ClearTrackingInfo;
                        ExtDocNoOnAfterValidate;
                    end;
                }
            }
            group("Item Tracking")
            {
                Caption = 'Item Tracking';
                field(SerialNo; SerialNoFilter)
                {
                    Caption = 'Serial No.';
                    ToolTip = 'Specifies the value of the Serial No. field.';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        SerialNoList: Page "Serial No. Information List";
                    begin
                        CLEAR(SerialNoList);
                        IF SerialNoList.RUNMODAL = ACTION::LookupOK THEN BEGIN
                            Text := SerialNoList.GetSelectionFilter;
                            EXIT(TRUE);
                        END;
                    end;

                    trigger OnValidate()
                    begin
                        ClearInfo;
                        SerialNoFilterOnAfterValidate;
                    end;
                }
                field(LotNoFilter; LotNoFilter)
                {
                    Caption = 'Lot No.';
                    ToolTip = 'Specifies the value of the Lot No. field.';
                    trigger OnLookup(var Text: Text): Boolean
                    var
                        LotNoList: Page "Lot No. Information List";
                    begin
                        CLEAR(LotNoList);
                        IF LotNoList.RUNMODAL = ACTION::LookupOK THEN BEGIN
                            Text := LotNoList.GetSelectionFilter;
                            EXIT(TRUE);
                        END;
                    end;

                    trigger OnValidate()
                    begin
                        ClearInfo;
                        LotNoFilterOnAfterValidate;
                    end;
                }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(Find)
            {
                Caption = 'Fi&nd';
                Image = Find;
                ToolTip = 'Apply a filter to search on this Page.';
                // Promoted = true;
                // PromotedCategory = Process;
                // PromotedIsBig = true;

                trigger OnAction()
                begin
                    FindPush;
                end;
            }
            action(Show)
            {
                Caption = '&Show';
                Enabled = ShowEnable;
                Image = View;
                // Promoted = true;
                // PromotedCategory = Process;
                // PromotedIsBig = true;
                RunPageMode = View;
                ToolTip = 'View the related entries of the type that you have chosen';
                trigger OnAction()
                begin
                    ShowRecords;
                end;
            }
            action(Print)
            {
                Caption = '&Print';
                Ellipsis = true;
                Enabled = PrintEnable;
                Image = Print;
                ToolTip = 'Executes the &Print action.';
                // Promoted = true;
                // PromotedCategory = Process;
                // PromotedIsBig = true;

                // trigger OnAction()
                // var
                //     ItemTrackingNavigate: Report "6529";
                //     DocumentEntries: Report "35";
                // begin
                //     IF ItemTrackingSearch THEN BEGIN
                //         CLEAR(ItemTrackingNavigate);
                //         ItemTrackingNavigate.TransferDocEntries(Rec);
                //         ItemTrackingNavigate.TransferRecordBuffer(TempRecordBuffer);
                //         ItemTrackingNavigate.TransferFilters(SerialNoFilter, LotNoFilter, '', '');
                //         ItemTrackingNavigate.RUN;
                //     END ELSE BEGIN
                //         DocumentEntries.TransferDocEntries(Rec);
                //         DocumentEntries.TransferFilters(DocNoFilter, PostingDateFilter);
                //         DocumentEntries.RUN;
                //     END;
                // end;
            }
            action("Update Date")
            {
                Caption = 'Update';
                Ellipsis = true;
                Enabled = PrintEnable;
                Image = UpdateDescription;
                ToolTip = 'Update the Posting date.';

                trigger OnAction()
                begin
                    //UserSetup_gRec.GET(USERID);
                    //IF NOT UserSetup_gRec."Allow to change Posting Date" THEN
                    //ERROR(Text026);
                    UpdateDateRecords_gFnc(); //I-A010_A-63000037-01-N
                end;
            }

        }
    }

    trigger OnInit()
    begin
        SourceNameEnable := TRUE;
        SourceNoEnable := TRUE;
        SourceTypeEnable := TRUE;
        DocTypeEnable := TRUE;
        PrintEnable := TRUE;
        ShowEnable := TRUE;
    end;

    trigger OnOpenPage()
    begin
        UpdateForm := TRUE;
        FindRecordsOnOpen;
    end;

    var
        Text000: Label 'The business contact type was not specified.';
        Text001: Label 'There are no posted records with this external document number.';
        Text002: Label 'Counting records...';
        Text003: Label 'Posted Sales Invoice';
        Text004: Label 'Posted Sales Credit Memo';
        Text005: Label 'Posted Sales Shipment';
        Text006: Label 'Issued Reminder';
        Text007: Label 'Issued Finance Charge Memo';
        Text008: Label 'Posted Purchase Invoice';
        Text009: Label 'Posted Purchase Credit Memo';
        Text010: Label 'Posted Purchase Receipt';
        Text011: Label 'The document number has been used more than once.';
        Text012: Label 'This combination of document number and posting date has been used more than once.';
        Text013: Label 'There are no posted records with this document number.';
        Text014: Label 'There are no posted records with this combination of document number and posting date.';
        Text015: Label 'The search results in too many external documents. Please specify a business contact no.';
        Text016: Label 'The search results in too many external documents. Please use Navigate from the relevant ledger entries.';
        Text017: Label 'Posted Return Receipt';
        Text018: Label 'Posted Return Shipment';
        Text019: Label 'Posted Transfer Shipment';
        Text020: Label 'Posted Transfer Receipt';
        Text021: Label 'Sales Order';
        Text022: Label 'Sales Invoice';
        Text023: Label 'Sales Return Order';
        Text024: Label 'Sales Credit Memo';
        Text025: Label 'Posted Assembly Order';
        Text026: Label 'You do not have  Permission to change Date.';
        sText003: Label 'Posted Service Invoice';
        sText004: Label 'Posted Service Credit Memo';
        sText005: Label 'Posted Service Shipment';
        sText021: Label 'Service Order';
        sText022: Label 'Service Invoice';
        sText024: Label 'Service Credit Memo';
        Text99000000: Label 'Production Order';
        Cust: Record "Customer";
        Vend: Record "Vendor";
        SOSalesHeader: Record "Sales Header";
        SISalesHeader: Record "Sales Header";
        SROSalesHeader: Record "Sales Header";
        SCMSalesHeader: Record "Sales Header";
        SalesShptHeader: Record "Sales Shipment Header";
        SalesInvHeader: Record "Sales Invoice Header";
        ReturnRcptHeader: Record "Return Receipt Header";
        SalesCrMemoHeader: Record "Sales Cr.Memo Header";
        SOServHeader: Record "Service Header";
        SIServHeader: Record "Service Header";
        SCMServHeader: Record "Service Header";
        ServShptHeader: Record "Service Shipment Header";
        ServInvHeader: Record "Service Invoice Header";
        ServCrMemoHeader: Record "Service Cr.Memo Header";
        IssuedReminderHeader: Record "Issued Reminder Header";
        IssuedFinChrgMemoHeader: Record "Issued Fin. Charge Memo Header";
        PurchRcptHeader: Record "Purch. Rcpt. Header";
        PurchInvHeader: Record "Purch. Inv. Header";
        ReturnShptHeader: Record "Return Shipment Header";
        PurchCrMemoHeader: Record "Purch. Cr. Memo Hdr.";
        ProductionOrderHeader: Record "Production Order";
        PostedAssemblyHeader: Record "Posted Assembly Header";
        TransShptHeader: Record "Transfer Shipment Header";
        TransRcptHeader: Record "Transfer Receipt Header";
        PostedWhseRcptLine: Record "Posted Whse. Receipt Line";
        PostedWhseShptLine: Record "Posted Whse. Shipment Line";
        GLEntry: Record "G/L Entry";
        VATEntry: Record "VAT Entry";
        CustLedgEntry: Record "Cust. Ledger Entry";
        DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry";
        VendLedgEntry: Record "Vendor Ledger Entry";
        DtldVendLedgEntry: Record "Detailed Vendor Ledg. Entry";
        ItemLedgEntry: Record "Item Ledger Entry";
        PhysInvtLedgEntry: Record "Phys. Inventory Ledger Entry";
        ResLedgEntry: Record "Res. Ledger Entry";
        JobLedgEntry: Record "Job Ledger Entry";
        JobWIPEntry: Record "Job WIP Entry";
        JobWIPGLEntry: Record "Job WIP G/L Entry";
        ValueEntry: Record "Value Entry";
        BankAccLedgEntry: Record "Bank Account Ledger Entry";
        CheckLedgEntry: Record "Check Ledger Entry";
        ReminderEntry: Record "Reminder/Fin. Charge Entry";
        FALedgEntry: Record "FA Ledger Entry";
        MaintenanceLedgEntry: Record "Maintenance Ledger Entry";
        InsuranceCovLedgEntry: Record "Ins. Coverage Ledger Entry";
        CapacityLedgEntry: Record "Capacity Ledger Entry";
        ServLedgerEntry: Record "Service Ledger Entry";
        WarrantyLedgerEntry: Record "Warranty Ledger Entry";
        WhseEntry: Record "Warehouse Entry";
        TempRecordBuffer: Record "Record Buffer" temporary;
        CostEntry: Record "Cost Entry";
        FilterTokens: Codeunit "Filter Tokens";
        // ApplicationManagement: Codeunit "1";
        ItemTrackingNavigateMgt: Codeunit "Item Tracking Navigate Mgt.";
        Window: Dialog;
        DocNoFilter: Code[250];
        PostingDateFilter: Text[250];
        NewDocNo: Code[20];
        ContactNo: Code[250];
        ExtDocNo: Code[250];
        NewPostingDate: Date;
        DocType: Text[50];
        SourceType: Text[30];
        SourceNo: Code[20];
        SourceName: Text[50];
        ContactType: Option " ",Vendor,Customer;
        DocExists: Boolean;
        NewSerialNo: Code[20];
        NewLotNo: Code[20];
        SerialNoFilter: Code[1000];
        LotNoFilter: Code[1000];

        ShowEnable: Boolean;

        PrintEnable: Boolean;

        DocTypeEnable: Boolean;

        SourceTypeEnable: Boolean;

        SourceNoEnable: Boolean;

        SourceNameEnable: Boolean;
        UpdateForm: Boolean;
        UpdateDate_gDate: Date;
        PurchRcptLine_gRec: Record "Purch. Rcpt. Line";
        ItemLedgerEntry_gRec: Record "Item Ledger Entry";
        WarehouseEntry_gRec: Record "Warehouse Entry";
        SalesShipmentLine_gRec: Record "Sales Shipment Line";
        UserSetup_gRec: Record "User Setup";
        VATEntry_gRec: Record "VAT Entry";


    local procedure SetDoc(PostingDate: Date; DocNo: Code[20])
    begin
        NewDocNo := DocNo;
        NewPostingDate := PostingDate;
    end;

    local procedure FindExtRecords()
    var
        VendLedgEntry2: Record "Vendor Ledger Entry";
        FoundRecords: Boolean;
        DateFilter2: Code[250];
        DocNoFilter2: Code[250];
    begin
        FoundRecords := FALSE;
        CASE ContactType OF
            ContactType::Vendor:
                BEGIN
                    VendLedgEntry2.SETCURRENTKEY("External Document No.");
                    VendLedgEntry2.SETFILTER("External Document No.", ExtDocNo);
                    VendLedgEntry2.SETFILTER("Vendor No.", ContactNo);
                    IF VendLedgEntry2.FINDSET THEN BEGIN
                        REPEAT
                            MakeExtFilter(
                              DateFilter2,
                              VendLedgEntry2."Posting Date",
                              DocNoFilter2,
                              VendLedgEntry2."Document No.");
                        UNTIL VendLedgEntry2.NEXT = 0;
                        SetPostingDate(DateFilter2);
                        SetDocNo(DocNoFilter2);
                        FindRecords;
                        FoundRecords := TRUE;
                    END;
                END;
            ContactType::Customer:
                BEGIN
                    Rec.DELETEALL;
                    Rec."Entry No." := 0;
                    FindUnpostedSalesDocs(SOSalesHeader."Document Type"::Order, Text021, SOSalesHeader);
                    FindUnpostedSalesDocs(SISalesHeader."Document Type"::Invoice, Text022, SISalesHeader);
                    FindUnpostedSalesDocs(SROSalesHeader."Document Type"::"Return Order", Text023, SROSalesHeader);
                    FindUnpostedSalesDocs(SCMSalesHeader."Document Type"::"Credit Memo", Text024, SCMSalesHeader);
                    IF SalesShptHeader.READPERMISSION THEN BEGIN
                        SalesShptHeader.RESET;
                        SalesShptHeader.SETCURRENTKEY("Sell-to Customer No.", "External Document No.");
                        SalesShptHeader.SETFILTER("Sell-to Customer No.", ContactNo);
                        SalesShptHeader.SETFILTER("External Document No.", ExtDocNo);
                        InsertIntoDocEntry(
                          DATABASE::"Sales Shipment Header", DocType_Enum::Quote, Text005, SalesShptHeader.COUNT); //Am did changes to remove warnings
                    END;
                    IF SalesInvHeader.READPERMISSION THEN BEGIN
                        SalesInvHeader.RESET;
                        SalesInvHeader.SETCURRENTKEY("Sell-to Customer No.", "External Document No.");
                        SalesInvHeader.SETFILTER("Sell-to Customer No.", ContactNo);
                        SalesInvHeader.SETFILTER("External Document No.", ExtDocNo);
                        InsertIntoDocEntry(
                          DATABASE::"Sales Invoice Header", DocType_Enum::Quote, Text003, SalesInvHeader.COUNT);//Am did changes to remove warnings
                    END;
                    IF ReturnRcptHeader.READPERMISSION THEN BEGIN
                        ReturnRcptHeader.RESET;
                        ReturnRcptHeader.SETCURRENTKEY("Sell-to Customer No.", "External Document No.");
                        ReturnRcptHeader.SETFILTER("Sell-to Customer No.", ContactNo);
                        ReturnRcptHeader.SETFILTER("External Document No.", ExtDocNo);
                        InsertIntoDocEntry(
                          DATABASE::"Return Receipt Header", DocType_Enum::Quote, Text017, ReturnRcptHeader.COUNT);//Am did changes to remove warnings
                    END;
                    IF SalesCrMemoHeader.READPERMISSION THEN BEGIN
                        SalesCrMemoHeader.RESET;
                        SalesCrMemoHeader.SETCURRENTKEY("Sell-to Customer No.", "External Document No.");
                        SalesCrMemoHeader.SETFILTER("Sell-to Customer No.", ContactNo);
                        SalesCrMemoHeader.SETFILTER("External Document No.", ExtDocNo);
                        InsertIntoDocEntry(
                          DATABASE::"Sales Cr.Memo Header", DocType_Enum::Quote, Text004, SalesCrMemoHeader.COUNT);//Am did changes to remove warnings
                    END;
                    FindUnpostedServDocs(SOServHeader."Document Type"::Order, sText021, SOServHeader);
                    FindUnpostedServDocs(SIServHeader."Document Type"::Invoice, sText022, SIServHeader);
                    FindUnpostedServDocs(SCMServHeader."Document Type"::"Credit Memo", sText024, SCMServHeader);
                    IF ServShptHeader.READPERMISSION THEN BEGIN
                        IF ExtDocNo = '' THEN BEGIN
                            ServShptHeader.RESET;
                            ServShptHeader.SETCURRENTKEY("Customer No.");
                            ServShptHeader.SETFILTER("Customer No.", ContactNo);
                            InsertIntoDocEntry(
                              DATABASE::"Service Shipment Header", DocType_Enum::Quote, sText005, ServShptHeader.COUNT);//Am did changes to remove warnings
                        END;
                    END;
                    IF ServInvHeader.READPERMISSION THEN BEGIN
                        IF ExtDocNo = '' THEN BEGIN
                            ServInvHeader.RESET;
                            ServShptHeader.SETCURRENTKEY("Customer No.");
                            ServInvHeader.SETFILTER("Customer No.", ContactNo);
                            InsertIntoDocEntry(
                              DATABASE::"Service Invoice Header", DocType_Enum::Quote, sText003, ServInvHeader.COUNT);//Am did changes to remove warnings
                        END;
                    END;
                    IF ServCrMemoHeader.READPERMISSION THEN BEGIN
                        IF ExtDocNo = '' THEN BEGIN
                            ServCrMemoHeader.RESET;
                            ServShptHeader.SETCURRENTKEY("Customer No.");
                            ServCrMemoHeader.SETFILTER("Customer No.", ContactNo);
                            InsertIntoDocEntry(
                              DATABASE::"Service Cr.Memo Header", DocType_Enum::Quote, sText004, ServCrMemoHeader.COUNT);//Am did changes to remove warnings
                        END;
                    END;

                    DocExists := Rec.FINDFIRST;

                    UpdateFormAfterFindRecords;
                    FoundRecords := DocExists;
                END;
            ELSE
                ERROR(Text000);
        END;

        IF NOT FoundRecords THEN BEGIN
            SetSource(0D, '', '', 0, '');
            MESSAGE(Text001);
        END;
    end;

    local procedure FindRecords()
    begin
        Window.OPEN(Text002);
        Rec.RESET;
        Rec.DELETEALL;
        Rec."Entry No." := 0;
        IF SalesShptHeader.READPERMISSION THEN BEGIN
            SalesShptHeader.RESET;
            SalesShptHeader.SETFILTER("No.", DocNoFilter);
            SalesShptHeader.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Sales Shipment Header", DocType_Enum::Quote, Text005, SalesShptHeader.COUNT);//Am did changes to remove warnings
        END;
        IF SalesInvHeader.READPERMISSION THEN BEGIN
            SalesInvHeader.RESET;
            SalesInvHeader.SETFILTER("No.", DocNoFilter);
            SalesInvHeader.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Sales Invoice Header", DocType_Enum::Quote, Text003, SalesInvHeader.COUNT);//Am did changes to remove warnings
        END;
        IF ReturnRcptHeader.READPERMISSION THEN BEGIN
            ReturnRcptHeader.RESET;
            ReturnRcptHeader.SETFILTER("No.", DocNoFilter);
            ReturnRcptHeader.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Return Receipt Header", DocType_Enum::Quote, Text017, ReturnRcptHeader.COUNT);//Am did changes to remove warnings
        END;
        IF SalesCrMemoHeader.READPERMISSION THEN BEGIN
            SalesCrMemoHeader.RESET;
            SalesCrMemoHeader.SETFILTER("No.", DocNoFilter);
            SalesCrMemoHeader.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Sales Cr.Memo Header", DocType_Enum::Quote, Text004, SalesCrMemoHeader.COUNT);//Am did changes to remove warnings
        END;
        IF ServShptHeader.READPERMISSION THEN BEGIN
            ServShptHeader.RESET;
            ServShptHeader.SETFILTER("No.", DocNoFilter);
            ServShptHeader.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Service Shipment Header", DocType_Enum::Quote, sText005, ServShptHeader.COUNT);//Am did changes to remove warnings
        END;
        IF ServInvHeader.READPERMISSION THEN BEGIN
            ServInvHeader.RESET;
            ServInvHeader.SETFILTER("No.", DocNoFilter);
            ServInvHeader.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Service Invoice Header", DocType_Enum::Quote, sText003, ServInvHeader.COUNT);//Am did changes to remove warnings
        END;
        IF ServCrMemoHeader.READPERMISSION THEN BEGIN
            ServCrMemoHeader.RESET;
            ServCrMemoHeader.SETFILTER("No.", DocNoFilter);
            ServCrMemoHeader.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Service Cr.Memo Header", DocType_Enum::Quote, sText004, ServCrMemoHeader.COUNT);//Am did changes to remove warnings
        END;
        IF IssuedReminderHeader.READPERMISSION THEN BEGIN
            IssuedReminderHeader.RESET;
            IssuedReminderHeader.SETFILTER("No.", DocNoFilter);
            IssuedReminderHeader.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Issued Reminder Header", DocType_Enum::Quote, Text006, IssuedReminderHeader.COUNT);//Am did changes to remove warnings
        END;
        IF IssuedFinChrgMemoHeader.READPERMISSION THEN BEGIN
            IssuedFinChrgMemoHeader.RESET;
            IssuedFinChrgMemoHeader.SETFILTER("No.", DocNoFilter);
            IssuedFinChrgMemoHeader.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Issued Fin. Charge Memo Header", DocType_Enum::Quote, Text007,
              IssuedFinChrgMemoHeader.COUNT);//Am did changes to remove warnings
        END;
        IF PurchRcptHeader.READPERMISSION THEN BEGIN
            PurchRcptHeader.RESET;
            PurchRcptHeader.SETFILTER("No.", DocNoFilter);
            PurchRcptHeader.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Purch. Rcpt. Header", DocType_Enum::Quote, Text010, PurchRcptHeader.COUNT);//Am did changes to remove warnings
        END;
        IF PurchInvHeader.READPERMISSION THEN BEGIN
            PurchInvHeader.RESET;
            PurchInvHeader.SETFILTER("No.", DocNoFilter);
            PurchInvHeader.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Purch. Inv. Header", DocType_Enum::Quote, Text008, PurchInvHeader.COUNT);//Am did changes to remove warnings
        END;
        IF ReturnShptHeader.READPERMISSION THEN BEGIN
            ReturnShptHeader.RESET;
            ReturnShptHeader.SETFILTER("No.", DocNoFilter);
            ReturnShptHeader.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Return Shipment Header", DocType_Enum::Quote, Text018, ReturnShptHeader.COUNT);//Am did changes to remove warnings
        END;
        IF PurchCrMemoHeader.READPERMISSION THEN BEGIN
            PurchCrMemoHeader.RESET;
            PurchCrMemoHeader.SETFILTER("No.", DocNoFilter);
            PurchCrMemoHeader.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Purch. Cr. Memo Hdr.", DocType_Enum::Quote, Text009, PurchCrMemoHeader.COUNT);//Am did changes to remove warnings
        END;
        IF ProductionOrderHeader.READPERMISSION THEN BEGIN
            ProductionOrderHeader.RESET;
            ProductionOrderHeader.SETRANGE(
              Status,
              ProductionOrderHeader.Status::Released,
              ProductionOrderHeader.Status::Finished);
            ProductionOrderHeader.SETFILTER("No.", DocNoFilter);
            InsertIntoDocEntry(
              DATABASE::"Production Order", DocType_Enum::Quote, Text99000000, ProductionOrderHeader.COUNT);//Am did changes to remove warnings
        END;
        IF PostedAssemblyHeader.READPERMISSION THEN BEGIN
            PostedAssemblyHeader.RESET;
            PostedAssemblyHeader.SETFILTER("No.", DocNoFilter);
            InsertIntoDocEntry(
              DATABASE::"Posted Assembly Header", DocType_Enum::Quote, Text025, PostedAssemblyHeader.COUNT);//Am did changes to remove warnings
        END;
        IF TransShptHeader.READPERMISSION THEN BEGIN
            TransShptHeader.RESET;
            TransShptHeader.SETFILTER("No.", DocNoFilter);
            TransShptHeader.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Transfer Shipment Header", DocType_Enum::Quote, Text019, TransShptHeader.COUNT);//Am did changes to remove warnings
        END;
        IF TransRcptHeader.READPERMISSION THEN BEGIN
            TransRcptHeader.RESET;
            TransRcptHeader.SETFILTER("No.", DocNoFilter);
            TransRcptHeader.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Transfer Receipt Header", DocType_Enum::Quote, Text020, TransRcptHeader.COUNT);//Am did changes to remove warnings
        END;
        IF PostedWhseShptLine.READPERMISSION THEN BEGIN
            PostedWhseShptLine.RESET;
            PostedWhseShptLine.SETCURRENTKEY("Posted Source No.", "Posting Date");
            PostedWhseShptLine.SETFILTER("Posted Source No.", DocNoFilter);
            PostedWhseShptLine.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Posted Whse. Shipment Line", DocType_Enum::Quote,
              PostedWhseShptLine.TABLECAPTION, PostedWhseShptLine.COUNT);//Am did changes to remove warnings
        END;
        IF PostedWhseRcptLine.READPERMISSION THEN BEGIN
            PostedWhseRcptLine.RESET;
            PostedWhseRcptLine.SETCURRENTKEY("Posted Source No.", "Posting Date");
            PostedWhseRcptLine.SETFILTER("Posted Source No.", DocNoFilter);
            PostedWhseRcptLine.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Posted Whse. Receipt Line", DocType_Enum::Quote,
              PostedWhseRcptLine.TABLECAPTION, PostedWhseRcptLine.COUNT);//Am did changes to remove warnings
        END;
        IF GLEntry.READPERMISSION THEN BEGIN
            GLEntry.RESET;
            GLEntry.SETCURRENTKEY("Document No.", "Posting Date");
            GLEntry.SETFILTER("Document No.", DocNoFilter);
            GLEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"G/L Entry", DocType_Enum::Quote, GLEntry.TABLECAPTION, GLEntry.COUNT);//Am did changes to remove warnings
        END;
        IF VATEntry.READPERMISSION THEN BEGIN
            VATEntry.RESET;
            VATEntry.SETCURRENTKEY("Document No.", "Posting Date");
            VATEntry.SETFILTER("Document No.", DocNoFilter);
            VATEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"VAT Entry", DocType_Enum::Quote, VATEntry.TABLECAPTION, VATEntry.COUNT);//Am did changes to remove warnings
        END;
        IF CustLedgEntry.READPERMISSION THEN BEGIN
            CustLedgEntry.RESET;
            CustLedgEntry.SETCURRENTKEY("Document No.");
            CustLedgEntry.SETFILTER("Document No.", DocNoFilter);
            CustLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Cust. Ledger Entry", DocType_Enum::Quote, CustLedgEntry.TABLECAPTION, CustLedgEntry.COUNT);//Am did changes to remove warnings
        END;
        IF DtldCustLedgEntry.READPERMISSION THEN BEGIN
            DtldCustLedgEntry.RESET;
            DtldCustLedgEntry.SETCURRENTKEY("Document No.");
            DtldCustLedgEntry.SETFILTER("Document No.", DocNoFilter);
            DtldCustLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Detailed Cust. Ledg. Entry", DocType_Enum::Quote, DtldCustLedgEntry.TABLECAPTION, DtldCustLedgEntry.COUNT);//Am did changes to remove warnings
        END;
        IF ReminderEntry.READPERMISSION THEN BEGIN
            ReminderEntry.RESET;
            ReminderEntry.SETCURRENTKEY(Type, "No.");
            ReminderEntry.SETFILTER("No.", DocNoFilter);
            ReminderEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Reminder/Fin. Charge Entry", DocType_Enum::Quote, ReminderEntry.TABLECAPTION, ReminderEntry.COUNT);//Am did changes to remove warnings
        END;
        IF VendLedgEntry.READPERMISSION THEN BEGIN
            VendLedgEntry.RESET;
            VendLedgEntry.SETCURRENTKEY("Document No.");
            VendLedgEntry.SETFILTER("Document No.", DocNoFilter);
            VendLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Vendor Ledger Entry", DocType_Enum::Quote, VendLedgEntry.TABLECAPTION, VendLedgEntry.COUNT);//Am did changes to remove warnings
        END;
        IF DtldVendLedgEntry.READPERMISSION THEN BEGIN
            DtldVendLedgEntry.RESET;
            DtldVendLedgEntry.SETCURRENTKEY("Document No.");
            DtldVendLedgEntry.SETFILTER("Document No.", DocNoFilter);
            DtldVendLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Detailed Vendor Ledg. Entry", DocType_Enum::Quote, DtldVendLedgEntry.TABLECAPTION, DtldVendLedgEntry.COUNT);//Am did changes to remove warnings
        END;
        IF ItemLedgEntry.READPERMISSION THEN BEGIN
            ItemLedgEntry.RESET;
            ItemLedgEntry.SETCURRENTKEY("Document No.");
            ItemLedgEntry.SETFILTER("Document No.", DocNoFilter);
            ItemLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Item Ledger Entry", DocType_Enum::Quote, ItemLedgEntry.TABLECAPTION, ItemLedgEntry.COUNT);//Am did changes to remove warnings
        END;
        IF ValueEntry.READPERMISSION THEN BEGIN
            ValueEntry.RESET;
            ValueEntry.SETCURRENTKEY("Document No.");
            ValueEntry.SETFILTER("Document No.", DocNoFilter);
            ValueEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Value Entry", DocType_Enum::Quote, ValueEntry.TABLECAPTION, ValueEntry.COUNT);//Am did changes to remove warnings
        END;
        IF PhysInvtLedgEntry.READPERMISSION THEN BEGIN
            PhysInvtLedgEntry.RESET;
            PhysInvtLedgEntry.SETCURRENTKEY("Document No.", "Posting Date");
            PhysInvtLedgEntry.SETFILTER("Document No.", DocNoFilter);
            PhysInvtLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Phys. Inventory Ledger Entry", DocType_Enum::Quote, PhysInvtLedgEntry.TABLECAPTION, PhysInvtLedgEntry.COUNT);//Am did changes to remove warnings
        END;
        IF ResLedgEntry.READPERMISSION THEN BEGIN
            ResLedgEntry.RESET;
            ResLedgEntry.SETCURRENTKEY("Document No.", "Posting Date");
            ResLedgEntry.SETFILTER("Document No.", DocNoFilter);
            ResLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Res. Ledger Entry", DocType_Enum::Quote, ResLedgEntry.TABLECAPTION, ResLedgEntry.COUNT);//Am did changes to remove warnings
        END;
        FindJobRecords;
        IF BankAccLedgEntry.READPERMISSION THEN BEGIN
            BankAccLedgEntry.RESET;
            BankAccLedgEntry.SETCURRENTKEY("Document No.", "Posting Date");
            BankAccLedgEntry.SETFILTER("Document No.", DocNoFilter);
            BankAccLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Bank Account Ledger Entry", DocType_Enum::Quote, BankAccLedgEntry.TABLECAPTION, BankAccLedgEntry.COUNT);//Am did changes to remove warnings
        END;
        IF CheckLedgEntry.READPERMISSION THEN BEGIN
            CheckLedgEntry.RESET;
            CheckLedgEntry.SETCURRENTKEY("Document No.", "Posting Date");
            CheckLedgEntry.SETFILTER("Document No.", DocNoFilter);
            CheckLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Check Ledger Entry", DocType_Enum::Quote, CheckLedgEntry.TABLECAPTION, CheckLedgEntry.COUNT);//Am did changes to remove warnings
        END;
        IF FALedgEntry.READPERMISSION THEN BEGIN
            FALedgEntry.RESET;
            FALedgEntry.SETCURRENTKEY("Document No.", "Posting Date");
            FALedgEntry.SETFILTER("Document No.", DocNoFilter);
            FALedgEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"FA Ledger Entry", DocType_Enum::Quote, FALedgEntry.TABLECAPTION, FALedgEntry.COUNT);//Am did changes to remove warnings
        END;
        IF MaintenanceLedgEntry.READPERMISSION THEN BEGIN
            MaintenanceLedgEntry.RESET;
            MaintenanceLedgEntry.SETCURRENTKEY("Document No.", "Posting Date");
            MaintenanceLedgEntry.SETFILTER("Document No.", DocNoFilter);
            MaintenanceLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Maintenance Ledger Entry", DocType_Enum::Quote, MaintenanceLedgEntry.TABLECAPTION, MaintenanceLedgEntry.COUNT);//Am did changes to remove warnings
        END;
        IF InsuranceCovLedgEntry.READPERMISSION THEN BEGIN
            InsuranceCovLedgEntry.RESET;
            InsuranceCovLedgEntry.SETCURRENTKEY("Document No.", "Posting Date");
            InsuranceCovLedgEntry.SETFILTER("Document No.", DocNoFilter);
            InsuranceCovLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Ins. Coverage Ledger Entry", DocType_Enum::Quote, InsuranceCovLedgEntry.TABLECAPTION, InsuranceCovLedgEntry.COUNT);//Am did changes to remove warnings
        END;
        IF CapacityLedgEntry.READPERMISSION THEN BEGIN
            CapacityLedgEntry.RESET;
            CapacityLedgEntry.SETCURRENTKEY("Document No.", "Posting Date");
            CapacityLedgEntry.SETFILTER("Document No.", DocNoFilter);
            CapacityLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Capacity Ledger Entry", DocType_Enum::Quote, CapacityLedgEntry.TABLECAPTION, CapacityLedgEntry.COUNT);//Am did changes to remove warnings
        END;
        IF WhseEntry.READPERMISSION THEN BEGIN
            WhseEntry.RESET;
            WhseEntry.SETCURRENTKEY("Reference No.", "Registering Date");
            WhseEntry.SETFILTER("Reference No.", DocNoFilter);
            WhseEntry.SETFILTER("Registering Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Warehouse Entry", DocType_Enum::Quote, WhseEntry.TABLECAPTION, WhseEntry.COUNT);//Am did changes to remove warnings
        END;

        IF ServLedgerEntry.READPERMISSION THEN BEGIN
            ServLedgerEntry.RESET;
            ServLedgerEntry.SETCURRENTKEY("Document No.", "Posting Date");
            ServLedgerEntry.SETFILTER("Document No.", DocNoFilter);
            ServLedgerEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Service Ledger Entry", DocType_Enum::Quote, ServLedgerEntry.TABLECAPTION, ServLedgerEntry.COUNT);//Am did changes to remove warnings
        END;
        IF WarrantyLedgerEntry.READPERMISSION THEN BEGIN
            WarrantyLedgerEntry.RESET;
            WarrantyLedgerEntry.SETCURRENTKEY("Document No.", "Posting Date");
            WarrantyLedgerEntry.SETFILTER("Document No.", DocNoFilter);
            WarrantyLedgerEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Warranty Ledger Entry", DocType_Enum::Quote, WarrantyLedgerEntry.TABLECAPTION, WarrantyLedgerEntry.COUNT);//Am did changes to remove warnings
        END;

        IF CostEntry.READPERMISSION THEN BEGIN
            CostEntry.RESET;
            CostEntry.SETCURRENTKEY("Document No.", "Posting Date");
            CostEntry.SETFILTER("Document No.", DocNoFilter);
            CostEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Cost Entry", DocType_Enum::Quote, CostEntry.TABLECAPTION, CostEntry.COUNT);//Am did changes to remove warnings
        END;

        DocExists := Rec.FINDFIRST;

        SetSource(0D, '', '', 0, '');
        IF DocExists THEN BEGIN
            IF (NoOfRecords(DATABASE::"Cust. Ledger Entry") + NoOfRecords(DATABASE::"Vendor Ledger Entry") <= 1) AND
               (NoOfRecords(DATABASE::"Sales Invoice Header") + NoOfRecords(DATABASE::"Sales Cr.Memo Header") +
                NoOfRecords(DATABASE::"Sales Shipment Header") + NoOfRecords(DATABASE::"Issued Reminder Header") +
                NoOfRecords(DATABASE::"Issued Fin. Charge Memo Header") + NoOfRecords(DATABASE::"Purch. Inv. Header") +
                NoOfRecords(DATABASE::"Return Shipment Header") + NoOfRecords(DATABASE::"Return Receipt Header") +
                NoOfRecords(DATABASE::"Purch. Cr. Memo Hdr.") + NoOfRecords(DATABASE::"Purch. Rcpt. Header") +
                NoOfRecords(DATABASE::"Service Invoice Header") + NoOfRecords(DATABASE::"Service Cr.Memo Header") +
                NoOfRecords(DATABASE::"Service Shipment Header") +
                NoOfRecords(DATABASE::"Transfer Shipment Header") + NoOfRecords(DATABASE::"Transfer Receipt Header") <= 1)
            THEN BEGIN
                // Service Management
                IF NoOfRecords(DATABASE::"Service Ledger Entry") = 1 THEN BEGIN
                    ServLedgerEntry.FINDFIRST;
                    IF ServLedgerEntry.Type = ServLedgerEntry.Type::"Service Contract" THEN
                        SetSource(
                          ServLedgerEntry."Posting Date", FORMAT(ServLedgerEntry."Document Type"), ServLedgerEntry."Document No.",
                          2, ServLedgerEntry."Service Contract No.")
                    ELSE
                        SetSource(
                          ServLedgerEntry."Posting Date", FORMAT(ServLedgerEntry."Document Type"), ServLedgerEntry."Document No.",
                          2, ServLedgerEntry."Service Order No.")
                END;
                IF NoOfRecords(DATABASE::"Warranty Ledger Entry") = 1 THEN BEGIN
                    WarrantyLedgerEntry.FINDFIRST;
                    SetSource(
                      WarrantyLedgerEntry."Posting Date", '', WarrantyLedgerEntry."Document No.",
                      2, WarrantyLedgerEntry."Service Order No.")
                END;

                // Sales
                IF NoOfRecords(DATABASE::"Cust. Ledger Entry") = 1 THEN BEGIN
                    CustLedgEntry.FINDFIRST;
                    SetSource(
                      CustLedgEntry."Posting Date", FORMAT(CustLedgEntry."Document Type"), CustLedgEntry."Document No.",
                      1, CustLedgEntry."Customer No.");
                END;
                IF NoOfRecords(DATABASE::"Detailed Cust. Ledg. Entry") = 1 THEN BEGIN
                    DtldCustLedgEntry.FINDFIRST;
                    SetSource(
                      DtldCustLedgEntry."Posting Date", FORMAT(DtldCustLedgEntry."Document Type"), DtldCustLedgEntry."Document No.",
                      1, DtldCustLedgEntry."Customer No.");
                END;
                IF NoOfRecords(DATABASE::"Sales Invoice Header") = 1 THEN BEGIN
                    SalesInvHeader.FINDFIRST;
                    SetSource(
                      SalesInvHeader."Posting Date", FORMAT(Rec."Table Name"), SalesInvHeader."No.",
                      1, SalesInvHeader."Bill-to Customer No.");
                END;
                IF NoOfRecords(DATABASE::"Sales Cr.Memo Header") = 1 THEN BEGIN
                    SalesCrMemoHeader.FINDFIRST;
                    SetSource(
                      SalesCrMemoHeader."Posting Date", FORMAT(Rec."Table Name"), SalesCrMemoHeader."No.",
                      1, SalesCrMemoHeader."Bill-to Customer No.");
                END;
                IF NoOfRecords(DATABASE::"Return Receipt Header") = 1 THEN BEGIN
                    ReturnRcptHeader.FINDFIRST;
                    SetSource(
                      ReturnRcptHeader."Posting Date", FORMAT(Rec."Table Name"), ReturnRcptHeader."No.",
                      1, ReturnRcptHeader."Sell-to Customer No.");
                END;
                IF NoOfRecords(DATABASE::"Sales Shipment Header") = 1 THEN BEGIN
                    SalesShptHeader.FINDFIRST;
                    SetSource(
                      SalesShptHeader."Posting Date", FORMAT(Rec."Table Name"), SalesShptHeader."No.",
                      1, SalesShptHeader."Sell-to Customer No.");
                END;
                IF NoOfRecords(DATABASE::"Posted Whse. Shipment Line") = 1 THEN BEGIN
                    PostedWhseShptLine.FINDFIRST;
                    SetSource(
                      PostedWhseShptLine."Posting Date", FORMAT(Rec."Table Name"), PostedWhseShptLine."No.",
                      1, PostedWhseShptLine."Destination No.");
                END;
                IF NoOfRecords(DATABASE::"Issued Reminder Header") = 1 THEN BEGIN
                    IssuedReminderHeader.FINDFIRST;
                    SetSource(
                      IssuedReminderHeader."Posting Date", FORMAT(Rec."Table Name"), IssuedReminderHeader."No.",
                      1, IssuedReminderHeader."Customer No.");
                END;
                IF NoOfRecords(DATABASE::"Issued Fin. Charge Memo Header") = 1 THEN BEGIN
                    IssuedFinChrgMemoHeader.FINDFIRST;
                    SetSource(
                      IssuedFinChrgMemoHeader."Posting Date", FORMAT(Rec."Table Name"), IssuedFinChrgMemoHeader."No.",
                      1, IssuedFinChrgMemoHeader."Customer No.");
                END;

                IF NoOfRecords(DATABASE::"Service Invoice Header") = 1 THEN BEGIN
                    ServInvHeader.FINDFIRST;
                    SetSource(
                      ServInvHeader."Posting Date", FORMAT(Rec."Table Name"), ServInvHeader."No.",
                      1, ServInvHeader."Bill-to Customer No.");
                END;
                IF NoOfRecords(DATABASE::"Service Cr.Memo Header") = 1 THEN BEGIN
                    ServCrMemoHeader.FINDFIRST;
                    SetSource(
                      ServCrMemoHeader."Posting Date", FORMAT(Rec."Table Name"), ServCrMemoHeader."No.",
                      1, ServCrMemoHeader."Bill-to Customer No.");
                END;
                IF NoOfRecords(DATABASE::"Service Shipment Header") = 1 THEN BEGIN
                    ServShptHeader.FINDFIRST;
                    SetSource(
                      ServShptHeader."Posting Date", FORMAT(Rec."Table Name"), ServShptHeader."No.",
                      1, ServShptHeader."Customer No.");
                END;

                // Purchase
                IF NoOfRecords(DATABASE::"Vendor Ledger Entry") = 1 THEN BEGIN
                    VendLedgEntry.FINDFIRST;
                    SetSource(
                      VendLedgEntry."Posting Date", FORMAT(VendLedgEntry."Document Type"), VendLedgEntry."Document No.",
                      2, VendLedgEntry."Vendor No.");
                END;
                IF NoOfRecords(DATABASE::"Detailed Vendor Ledg. Entry") = 1 THEN BEGIN
                    DtldVendLedgEntry.FINDFIRST;
                    SetSource(
                      DtldVendLedgEntry."Posting Date", FORMAT(DtldVendLedgEntry."Document Type"), DtldVendLedgEntry."Document No.",
                      2, DtldVendLedgEntry."Vendor No.");
                END;
                IF NoOfRecords(DATABASE::"Purch. Inv. Header") = 1 THEN BEGIN
                    PurchInvHeader.FINDFIRST;
                    SetSource(
                      PurchInvHeader."Posting Date", FORMAT(Rec."Table Name"), PurchInvHeader."No.",
                      2, PurchInvHeader."Pay-to Vendor No.");
                END;
                IF NoOfRecords(DATABASE::"Purch. Cr. Memo Hdr.") = 1 THEN BEGIN
                    PurchCrMemoHeader.FINDFIRST;
                    SetSource(
                      PurchCrMemoHeader."Posting Date", FORMAT(Rec."Table Name"), PurchCrMemoHeader."No.",
                      2, PurchCrMemoHeader."Pay-to Vendor No.");
                END;
                IF NoOfRecords(DATABASE::"Return Shipment Header") = 1 THEN BEGIN
                    ReturnShptHeader.FINDFIRST;
                    SetSource(
                      ReturnShptHeader."Posting Date", FORMAT(Rec."Table Name"), ReturnShptHeader."No.",
                      2, ReturnShptHeader."Buy-from Vendor No.");
                END;
                IF NoOfRecords(DATABASE::"Purch. Rcpt. Header") = 1 THEN BEGIN
                    PurchRcptHeader.FINDFIRST;
                    SetSource(
                      PurchRcptHeader."Posting Date", FORMAT(Rec."Table Name"), PurchRcptHeader."No.",
                      2, PurchRcptHeader."Buy-from Vendor No.");
                END;
                IF NoOfRecords(DATABASE::"Posted Whse. Receipt Line") = 1 THEN BEGIN
                    PostedWhseRcptLine.FINDFIRST;
                    SetSource(
                      PostedWhseRcptLine."Posting Date", FORMAT(Rec."Table Name"), PostedWhseRcptLine."No.",
                      2, '');
                END;
            END ELSE BEGIN
                IF DocNoFilter <> '' THEN
                    IF PostingDateFilter = '' THEN
                        MESSAGE(Text011)
                    ELSE
                        MESSAGE(Text012);
            END;
        END ELSE
            IF PostingDateFilter = '' THEN
                MESSAGE(Text013)
            ELSE
                MESSAGE(Text014);

        IF UpdateForm THEN
            UpdateFormAfterFindRecords;
        Window.CLOSE;
    end;

    local procedure FindJobRecords()
    begin
        IF JobLedgEntry.READPERMISSION THEN BEGIN
            JobLedgEntry.RESET;
            JobLedgEntry.SETCURRENTKEY("Document No.", "Posting Date");
            JobLedgEntry.SETFILTER("Document No.", DocNoFilter);
            JobLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Job Ledger Entry", DocType_Enum::Quote, JobLedgEntry.TABLECAPTION, JobLedgEntry.COUNT);//Am did changes to remove warnings
        END;
        IF JobWIPEntry.READPERMISSION THEN BEGIN
            JobWIPEntry.RESET;
            JobWIPEntry.SETFILTER("Document No.", DocNoFilter);
            JobWIPEntry.SETFILTER("WIP Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Job WIP Entry", DocType_Enum::Quote, JobWIPEntry.TABLECAPTION, JobWIPEntry.COUNT);//Am did changes to remove warnings
        END;
        IF JobWIPGLEntry.READPERMISSION THEN BEGIN
            JobWIPGLEntry.RESET;
            JobWIPGLEntry.SETCURRENTKEY("Document No.", "Posting Date");
            JobWIPGLEntry.SETFILTER("Document No.", DocNoFilter);
            JobWIPGLEntry.SETFILTER("Posting Date", PostingDateFilter);
            InsertIntoDocEntry(
              DATABASE::"Job WIP G/L Entry", DocType_Enum::Quote, JobWIPGLEntry.TABLECAPTION, JobWIPGLEntry.COUNT);//Am did changes to remove warnings
        END;
    end;

    local procedure UpdateFormAfterFindRecords()
    begin
        ShowEnable := DocExists;
        PrintEnable := DocExists;
        CurrPage.UPDATE(FALSE);
        DocExists := Rec.FINDFIRST;
        IF DocExists THEN;
    end;

    local procedure InsertIntoDocEntry(DocTableID: Integer; DocType: Enum "Sales Document Type"; DocTableName: Text[1024]; DocNoOfRecords: Integer)
    begin
        IF DocNoOfRecords = 0 THEN
            EXIT;
        Rec.INIT;
        Rec."Entry No." := Rec."Entry No." + 1;
        Rec."Table ID" := DocTableID;
        Rec."Document Type" := DocType;
        Rec."Table Name" := COPYSTR(DocTableName, 1, MAXSTRLEN(Rec."Table Name"));
        Rec."No. of Records" := DocNoOfRecords;
        Rec.INSERT;
    end;

    local procedure NoOfRecords(TableID: Integer): Integer
    begin
        Rec.SETRANGE("Table ID", TableID);
        IF NOT Rec.FINDFIRST THEN
            Rec.INIT;
        Rec.SETRANGE("Table ID");
        EXIT(Rec."No. of Records");
    end;

    local procedure SetSource(PostingDate: Date; DocType2: Text[50]; DocNo: Text[50]; SourceType2: Integer; SourceNo2: Code[20])
    begin
        IF SourceType2 = 0 THEN BEGIN
            DocType := '';
            SourceType := '';
            SourceNo := '';
            SourceName := '';
        END ELSE BEGIN
            DocType := DocType2;
            SourceNo := SourceNo2;
            Rec.SETRANGE("Document No.", DocNo);
            Rec.SETRANGE("Posting Date", PostingDate);
            DocNoFilter := Rec.GETFILTER("Document No.");
            PostingDateFilter := Rec.GETFILTER("Posting Date");
            CASE SourceType2 OF
                1:
                    BEGIN
                        SourceType := Cust.TABLECAPTION;
                        IF NOT Cust.GET(SourceNo) THEN
                            Cust.INIT;
                        SourceName := Cust.Name;
                    END;
                2:
                    BEGIN
                        SourceType := Vend.TABLECAPTION;
                        IF NOT Vend.GET(SourceNo) THEN
                            Vend.INIT;
                        SourceName := Vend.Name;
                    END;
            END;
        END;
        DocTypeEnable := SourceType2 <> 0;
        SourceTypeEnable := SourceType2 <> 0;
        SourceNoEnable := SourceType2 <> 0;
        SourceNameEnable := SourceType2 <> 0;
    end;

    local procedure ShowRecords()
    begin
        IF ItemTrackingSearch THEN
            ItemTrackingNavigateMgt.Show(Rec."Table ID")
        ELSE
            CASE Rec."Table ID" OF
                DATABASE::"Sales Header":
                    ShowSalesHeaderRecords;
                DATABASE::"Sales Invoice Header":
                    IF Rec."No. of Records" = 1 THEN
                        PAGE.RUN(PAGE::"Posted Sales Invoice", SalesInvHeader)
                    ELSE
                        PAGE.RUN(0, SalesInvHeader);
                DATABASE::"Sales Cr.Memo Header":
                    IF Rec."No. of Records" = 1 THEN
                        PAGE.RUN(PAGE::"Posted Sales Credit Memo", SalesCrMemoHeader)
                    ELSE
                        PAGE.RUN(0, SalesCrMemoHeader);
                DATABASE::"Return Receipt Header":
                    IF Rec."No. of Records" = 1 THEN
                        PAGE.RUN(PAGE::"Posted Return Receipt", ReturnRcptHeader)
                    ELSE
                        PAGE.RUN(0, ReturnRcptHeader);
                DATABASE::"Sales Shipment Header":
                    IF Rec."No. of Records" = 1 THEN
                        PAGE.RUN(PAGE::"Posted Sales Shipment", SalesShptHeader)
                    ELSE
                        PAGE.RUN(0, SalesShptHeader);
                DATABASE::"Issued Reminder Header":
                    IF Rec."No. of Records" = 1 THEN
                        PAGE.RUN(PAGE::"Issued Reminder", IssuedReminderHeader)
                    ELSE
                        PAGE.RUN(0, IssuedReminderHeader);
                DATABASE::"Issued Fin. Charge Memo Header":
                    IF Rec."No. of Records" = 1 THEN
                        PAGE.RUN(PAGE::"Issued Finance Charge Memo", IssuedFinChrgMemoHeader)
                    ELSE
                        PAGE.RUN(0, IssuedFinChrgMemoHeader);
                DATABASE::"Purch. Inv. Header":
                    IF Rec."No. of Records" = 1 THEN
                        PAGE.RUN(PAGE::"Posted Purchase Invoice", PurchInvHeader)
                    ELSE
                        PAGE.RUN(0, PurchInvHeader);
                DATABASE::"Purch. Cr. Memo Hdr.":
                    IF Rec."No. of Records" = 1 THEN
                        PAGE.RUN(PAGE::"Posted Purchase Credit Memo", PurchCrMemoHeader)
                    ELSE
                        PAGE.RUN(0, PurchCrMemoHeader);
                DATABASE::"Return Shipment Header":
                    IF Rec."No. of Records" = 1 THEN
                        PAGE.RUN(PAGE::"Posted Return Shipment", ReturnShptHeader)
                    ELSE
                        PAGE.RUN(0, ReturnShptHeader);
                DATABASE::"Purch. Rcpt. Header":
                    IF Rec."No. of Records" = 1 THEN
                        PAGE.RUN(PAGE::"Posted Purchase Receipt", PurchRcptHeader)
                    ELSE
                        PAGE.RUN(0, PurchRcptHeader);
                DATABASE::"Production Order":
                    PAGE.RUN(0, ProductionOrderHeader);
                DATABASE::"Posted Assembly Header":
                    IF Rec."No. of Records" = 1 THEN
                        PAGE.RUN(PAGE::"Posted Assembly Order", PostedAssemblyHeader)
                    ELSE
                        PAGE.RUN(0, PostedAssemblyHeader);
                DATABASE::"Transfer Shipment Header":
                    IF Rec."No. of Records" = 1 THEN
                        PAGE.RUN(PAGE::"Posted Transfer Shipment", TransShptHeader)
                    ELSE
                        PAGE.RUN(0, TransShptHeader);
                DATABASE::"Transfer Receipt Header":
                    IF Rec."No. of Records" = 1 THEN
                        PAGE.RUN(PAGE::"Posted Transfer Receipt", TransRcptHeader)
                    ELSE
                        PAGE.RUN(0, TransRcptHeader);
                DATABASE::"Posted Whse. Shipment Line":
                    PAGE.RUN(0, PostedWhseShptLine);
                DATABASE::"Posted Whse. Receipt Line":
                    PAGE.RUN(0, PostedWhseRcptLine);
                DATABASE::"G/L Entry":
                    PAGE.RUN(0, GLEntry);
                DATABASE::"VAT Entry":
                    PAGE.RUN(0, VATEntry);
                DATABASE::"Detailed Cust. Ledg. Entry":
                    PAGE.RUN(0, DtldCustLedgEntry);
                DATABASE::"Cust. Ledger Entry":
                    PAGE.RUN(0, CustLedgEntry);
                DATABASE::"Reminder/Fin. Charge Entry":
                    PAGE.RUN(0, ReminderEntry);
                DATABASE::"Vendor Ledger Entry":
                    PAGE.RUN(0, VendLedgEntry);
                DATABASE::"Detailed Vendor Ledg. Entry":
                    PAGE.RUN(0, DtldVendLedgEntry);
                DATABASE::"Item Ledger Entry":
                    PAGE.RUN(0, ItemLedgEntry);
                DATABASE::"Value Entry":
                    PAGE.RUN(0, ValueEntry);
                DATABASE::"Phys. Inventory Ledger Entry":
                    PAGE.RUN(0, PhysInvtLedgEntry);
                DATABASE::"Res. Ledger Entry":
                    PAGE.RUN(0, ResLedgEntry);
                DATABASE::"Job Ledger Entry":
                    PAGE.RUN(0, JobLedgEntry);
                DATABASE::"Job WIP Entry":
                    PAGE.RUN(0, JobWIPEntry);
                DATABASE::"Job WIP G/L Entry":
                    PAGE.RUN(0, JobWIPGLEntry);
                DATABASE::"Bank Account Ledger Entry":
                    PAGE.RUN(0, BankAccLedgEntry);
                DATABASE::"Check Ledger Entry":
                    PAGE.RUN(0, CheckLedgEntry);
                DATABASE::"FA Ledger Entry":
                    PAGE.RUN(0, FALedgEntry);
                DATABASE::"Maintenance Ledger Entry":
                    PAGE.RUN(0, MaintenanceLedgEntry);
                DATABASE::"Ins. Coverage Ledger Entry":
                    PAGE.RUN(0, InsuranceCovLedgEntry);
                DATABASE::"Capacity Ledger Entry":
                    PAGE.RUN(0, CapacityLedgEntry);
                DATABASE::"Warehouse Entry":
                    PAGE.RUN(0, WhseEntry);
                DATABASE::"Service Header":
                    ShowServiceHeaderRecords;
                DATABASE::"Service Invoice Header":
                    IF Rec."No. of Records" = 1 THEN
                        PAGE.RUN(PAGE::"Posted Service Invoice", ServInvHeader)
                    ELSE
                        PAGE.RUN(0, ServInvHeader);
                DATABASE::"Service Cr.Memo Header":
                    IF Rec."No. of Records" = 1 THEN
                        PAGE.RUN(PAGE::"Posted Service Credit Memo", ServCrMemoHeader)
                    ELSE
                        PAGE.RUN(0, ServCrMemoHeader);
                DATABASE::"Service Shipment Header":
                    IF Rec."No. of Records" = 1 THEN
                        PAGE.RUN(PAGE::"Posted Service Shipment", ServShptHeader)
                    ELSE
                        PAGE.RUN(0, ServShptHeader);
                DATABASE::"Service Ledger Entry":
                    PAGE.RUN(0, ServLedgerEntry);
                DATABASE::"Warranty Ledger Entry":
                    PAGE.RUN(0, WarrantyLedgerEntry);
                DATABASE::"Cost Entry":
                    PAGE.RUN(0, CostEntry);
            END;
    end;

    local procedure ShowSalesHeaderRecords()
    begin
        Rec.TESTFIELD("Table ID", DATABASE::"Sales Header");

        CASE Rec."Document Type" OF
            Rec."Document Type"::Order:
                IF Rec."No. of Records" = 1 THEN
                    PAGE.RUN(PAGE::"Sales Order", SOSalesHeader)
                ELSE
                    PAGE.RUN(0, SOSalesHeader);
            Rec."Document Type"::Invoice:
                IF Rec."No. of Records" = 1 THEN
                    PAGE.RUN(PAGE::"Sales Invoice", SISalesHeader)
                ELSE
                    PAGE.RUN(0, SISalesHeader);
            Rec."Document Type"::"Return Order":
                IF Rec."No. of Records" = 1 THEN
                    PAGE.RUN(PAGE::"Sales Return Order", SROSalesHeader)
                ELSE
                    PAGE.RUN(0, SROSalesHeader);
            Rec."Document Type"::"Credit Memo":
                IF Rec."No. of Records" = 1 THEN
                    PAGE.RUN(PAGE::"Sales Credit Memo", SCMSalesHeader)
                ELSE
                    PAGE.RUN(0, SCMSalesHeader);
        END;
    end;

    local procedure ShowServiceHeaderRecords()
    begin
        Rec.TESTFIELD("Table ID", DATABASE::"Service Header");

        CASE Rec."Document Type" OF
            Rec."Document Type"::Order:
                IF Rec."No. of Records" = 1 THEN
                    PAGE.RUN(PAGE::"Service Order", SOServHeader)
                ELSE
                    PAGE.RUN(0, SOServHeader);
            Rec."Document Type"::Invoice:
                IF Rec."No. of Records" = 1 THEN
                    PAGE.RUN(PAGE::"Service Invoice", SIServHeader)
                ELSE
                    PAGE.RUN(0, SIServHeader);
            Rec."Document Type"::"Credit Memo":
                IF Rec."No. of Records" = 1 THEN
                    PAGE.RUN(PAGE::"Service Credit Memo", SCMServHeader)
                ELSE
                    PAGE.RUN(0, SCMServHeader);
        END;
    end;

    local procedure SetPostingDate(PostingDate: Text[250])
    begin
        //IF ApplicationManagement.MakeDateFilter(PostingDate) = 0 THEN;
        //IF FilterTokens.MakeDateFilter(PostingDate) = 0 THEN;
        Rec.SETFILTER("Posting Date", PostingDate);
        PostingDateFilter := Rec.GETFILTER("Posting Date");
    end;

    local procedure SetDocNo(DocNo: Text[250])
    begin
        Rec.SETFILTER("Document No.", DocNo);
        DocNoFilter := Rec.GETFILTER("Document No.");
        PostingDateFilter := Rec.GETFILTER("Posting Date");
    end;

    local procedure ClearSourceInfo()
    begin
        IF DocExists THEN BEGIN
            DocExists := FALSE;
            Rec.DELETEALL;
            ShowEnable := FALSE;
            SetSource(0D, '', '', 0, '');
            CurrPage.UPDATE(FALSE);
        END;
    end;

    local procedure MakeExtFilter(var DateFilter: Code[250]; AddDate: Date; var DocNoFilter: Code[250]; AddDocNo: Code[20])
    begin
        IF DateFilter = '' THEN
            DateFilter := FORMAT(AddDate)
        ELSE
            IF STRPOS(DateFilter, FORMAT(AddDate)) = 0 THEN
                IF MAXSTRLEN(DateFilter) >= STRLEN(DateFilter + '|' + FORMAT(AddDate)) THEN
                    DateFilter := DateFilter + '|' + FORMAT(AddDate)
                ELSE
                    TooLongFilter;

        IF DocNoFilter = '' THEN
            DocNoFilter := AddDocNo
        ELSE
            IF STRPOS(DocNoFilter, AddDocNo) = 0 THEN
                IF MAXSTRLEN(DocNoFilter) >= STRLEN(DocNoFilter + '|' + AddDocNo) THEN
                    DocNoFilter := DocNoFilter + '|' + AddDocNo
                ELSE
                    TooLongFilter;
    end;

    local procedure FindPush()
    begin
        IF (DocNoFilter = '') AND (PostingDateFilter = '') AND
           (NOT ItemTrackingSearch) AND
           ((ContactType <> 0) OR (ContactNo <> '') OR (ExtDocNo <> ''))
        THEN
            FindExtRecords
        ELSE
            IF ItemTrackingSearch AND
               (DocNoFilter = '') AND (PostingDateFilter = '') AND
               (ContactType = 0) AND (ContactNo = '') AND (ExtDocNo = '')
            THEN
                FindTrackingRecords
            ELSE
                FindRecords;
    end;

    local procedure TooLongFilter()
    begin
        IF ContactNo = '' THEN
            ERROR(Text015);

        ERROR(Text016);
    end;

    local procedure FindUnpostedSalesDocs(DocType: Enum "Sales Document Type"; DocTableName: Text[100]; var SalesHeader: Record "Sales Header")
    begin
        IF SalesHeader.READPERMISSION THEN BEGIN
            SalesHeader.RESET;
            SalesHeader.SETCURRENTKEY("Sell-to Customer No.", "External Document No.");
            SalesHeader.SETFILTER("Sell-to Customer No.", ContactNo);
            SalesHeader.SETFILTER("External Document No.", ExtDocNo);
            SalesHeader.SETRANGE("Document Type", DocType);
            InsertIntoDocEntry(DATABASE::"Sales Header", DocType, DocTableName, SalesHeader.COUNT);//Am did changes to remove warnings
        END;
    end;

    // local procedure FindUnpostedServDocs(DocType: Option; DocTableName: Text[100]; var ServHeader: Record "Service Header")
    local procedure FindUnpostedServDocs(DocType: Enum "Sales Document Type"; DocTableName: Text[100]; var ServHeader: Record "Service Header") //Am did changes to remove warnings
    begin
        IF ServHeader.READPERMISSION THEN BEGIN
            IF ExtDocNo = '' THEN BEGIN
                ServHeader.RESET;
                ServHeader.SETCURRENTKEY("Customer No.");
                ServHeader.SETFILTER("Customer No.", ContactNo);
                ServHeader.SETRANGE("Document Type", DocType);
                InsertIntoDocEntry(DATABASE::"Service Header", DocType, DocTableName, ServHeader.COUNT);
            END;
        END;
    end;

    local procedure FindTrackingRecords()
    var
        DocNoOfRecords: Integer;
    begin
        Window.OPEN(Text002);
        Rec.DELETEALL;
        Rec."Entry No." := 0;

        CLEAR(ItemTrackingNavigateMgt);
        // ItemTrackingNavigateMgt.FindTrackingRecords(SerialNoFilter, LotNoFilter, '', '');
        ItemTrackingNavigateMgt.FindTrackingRecords(SerialNoFilter, LotNoFilter, '', '', ''); //Am did changes to remove warnings

        ItemTrackingNavigateMgt.Collect(TempRecordBuffer);
        TempRecordBuffer.SETCURRENTKEY("Table No.", "Search Record ID");
        IF TempRecordBuffer.FIND('-') THEN
            REPEAT
                TempRecordBuffer.SETRANGE("Table No.", TempRecordBuffer."Table No.");

                DocNoOfRecords := 0;
                IF TempRecordBuffer.FIND('-') THEN
                    REPEAT
                        TempRecordBuffer.SETRANGE("Search Record ID", TempRecordBuffer."Search Record ID");
                        TempRecordBuffer.FIND('+');
                        TempRecordBuffer.SETRANGE("Search Record ID");
                        DocNoOfRecords += 1;
                    UNTIL TempRecordBuffer.NEXT = 0;

                InsertIntoDocEntry(
                  TempRecordBuffer."Table No.", DocType_Enum::Quote, TempRecordBuffer."Table Name", DocNoOfRecords); //Am did changes to remove warnings

                TempRecordBuffer.SETRANGE("Table No.");
            UNTIL TempRecordBuffer.NEXT = 0;

        DocExists := Rec.FIND('-');

        UpdateFormAfterFindRecords;
        Window.CLOSE;
    end;


    local procedure SetTracking(SerialNo: Code[20]; LotNo: Code[20])
    begin
        NewSerialNo := SerialNo;
        NewLotNo := LotNo;
    end;


    local procedure ItemTrackingSearch(): Boolean
    begin
        EXIT((SerialNoFilter <> '') OR (LotNoFilter <> ''));
    end;


    local procedure ClearTrackingInfo()
    begin
        SerialNoFilter := '';
        LotNoFilter := '';
    end;


    local procedure ClearInfo()
    begin
        SetDocNo('');
        SetPostingDate('');
        ContactType := ContactType::" ";
        ContactNo := '';
        ExtDocNo := '';
    end;

    local procedure DocNoFilterOnAfterValidate()
    begin
        ClearSourceInfo;
    end;

    local procedure PostingDateFilterOnAfterValida()
    begin
        ClearSourceInfo;
    end;

    local procedure ExtDocNoOnAfterValidate()
    begin
        ClearSourceInfo;
    end;

    local procedure ContactTypeOnAfterValidate()
    begin
        ClearSourceInfo;
    end;

    local procedure ContactNoOnAfterValidate()
    begin
        ClearSourceInfo;
    end;

    local procedure SerialNoFilterOnAfterValidate()
    begin
        ClearSourceInfo;
    end;

    local procedure LotNoFilterOnAfterValidate()
    begin
        ClearSourceInfo;
    end;


    Local procedure FindRecordsOnOpen()
    begin
        IF (NewDocNo = '') AND (NewPostingDate = 0D) AND (NewSerialNo = '') AND (NewLotNo = '') THEN BEGIN
            Rec.DELETEALL;
            ShowEnable := FALSE;
            PrintEnable := FALSE;
            SetSource(0D, '', '', 0, '');
        END ELSE
            IF (NewSerialNo <> '') OR (NewLotNo <> '') THEN BEGIN
                SetSource(0D, '', '', 0, '');
                Rec.SETRANGE("Serial No. Filter", NewSerialNo);
                Rec.SETRANGE("Lot No. Filter", NewLotNo);
                SerialNoFilter := Rec.GETFILTER("Serial No. Filter");
                LotNoFilter := Rec.GETFILTER("Lot No. Filter");
                ClearInfo;
                FindTrackingRecords;
            END ELSE BEGIN
                Rec.SETRANGE("Document No.", NewDocNo);
                Rec.SETRANGE("Posting Date", NewPostingDate);
                DocNoFilter := Rec.GETFILTER("Document No.");
                PostingDateFilter := Rec.GETFILTER("Posting Date");
                ContactType := ContactType::" ";
                ContactNo := '';
                ExtDocNo := '';
                ClearTrackingInfo;
                FindRecords;
            END;
    end;

    local procedure UpdateNavigateForm(UpdateFormFrom: Boolean)
    begin
        UpdateForm := UpdateFormFrom;
    end;

    local procedure ReturnDocumentEntry(var TempDocumentEntry: Record "Document Entry" temporary)
    begin
        Rec.SETRANGE("Table ID");  // Clear filter.
        Rec.FINDSET;
        REPEAT
            TempDocumentEntry.INIT;
            TempDocumentEntry := Rec;
            TempDocumentEntry.INSERT;
        UNTIL Rec.NEXT = 0;
    end;

    local procedure UpdateDateRecords_gFnc()
    var
        PurchInvLine_gRec: Record "Purch. Inv. Line";
        SalesInvLine_gRec: Record "Sales Invoice Line";
        Text50000_lCtx: Label 'Please select New Posting Date.';
        SalesCrMemoLine_lRec: Record "Sales Cr.Memo Line";
    begin
        IF UpdateDate_gDate = 0D THEN
            ERROR(Text50000_lCtx);
        Rec.FINDSET;
        REPEAT
            CASE Rec."Table ID" OF

                114:
                    BEGIN
                        IF SalesCrMemoHeader.READPERMISSION THEN BEGIN
                            SalesCrMemoHeader.RESET;
                            SalesCrMemoHeader.SETFILTER("No.", DocNoFilter);
                            SalesCrMemoHeader.SETFILTER("Posting Date", PostingDateFilter);
                            IF SalesCrMemoHeader.FINDFIRST THEN BEGIN
                                SalesCrMemoHeader."Posting Date" := UpdateDate_gDate;
                                SalesCrMemoLine_lRec.SETRANGE("Document No.", SalesCrMemoHeader."No.");
                                IF SalesCrMemoLine_lRec.FINDFIRST THEN BEGIN
                                    REPEAT
                                        IF SalesCrMemoLine_lRec."Posting Date" <> 0D THEN
                                            SalesCrMemoLine_lRec."Posting Date" := UpdateDate_gDate;
                                        SalesCrMemoLine_lRec.MODIFY;
                                    UNTIL SalesCrMemoLine_lRec.NEXT = 0;
                                    SalesCrMemoHeader."Posting Date" := UpdateDate_gDate;
                                    SalesCrMemoHeader.MODIFY;
                                END;
                            END;
                        END;
                    END;

                122:
                    BEGIN
                        IF PurchInvHeader.READPERMISSION THEN BEGIN
                            PurchInvHeader.RESET;
                            PurchInvHeader.SETFILTER("No.", DocNoFilter);
                            PurchInvHeader.SETFILTER("Posting Date", PostingDateFilter);
                            IF PurchInvHeader.FINDFIRST THEN BEGIN
                                PurchInvHeader."Posting Date" := UpdateDate_gDate;
                                PurchInvLine_gRec.SETRANGE("Document No.", PurchInvHeader."No.");
                                IF PurchInvLine_gRec.FINDFIRST THEN BEGIN
                                    REPEAT
                                        IF PurchInvLine_gRec."Posting Date" <> 0D THEN
                                            PurchInvLine_gRec."Posting Date" := UpdateDate_gDate;
                                        PurchInvLine_gRec.MODIFY;
                                    UNTIL PurchInvLine_gRec.NEXT = 0;
                                    PurchInvHeader."Posting Date" := UpdateDate_gDate;
                                    PurchInvHeader.MODIFY;
                                END;
                            END;
                        END;
                    END;

                120:
                    BEGIN
                        IF PurchRcptHeader.READPERMISSION THEN BEGIN
                            PurchRcptHeader.RESET;
                            PurchRcptHeader.SETFILTER("No.", DocNoFilter);
                            PurchRcptHeader.SETFILTER("Posting Date", PostingDateFilter);
                            IF PurchRcptHeader.FINDFIRST THEN BEGIN
                                PurchRcptHeader."Posting Date" := UpdateDate_gDate;
                                PurchRcptLine_gRec.SETRANGE("Document No.", PurchRcptHeader."No.");
                                IF PurchRcptLine_gRec.FINDFIRST THEN BEGIN
                                    REPEAT
                                        IF PurchRcptLine_gRec."Posting Date" <> 0D THEN
                                            PurchRcptLine_gRec."Posting Date" := UpdateDate_gDate;
                                        PurchRcptLine_gRec.MODIFY;
                                    UNTIL PurchRcptLine_gRec.NEXT = 0;
                                    PurchRcptHeader."Posting Date" := UpdateDate_gDate;
                                    PurchRcptHeader.MODIFY;
                                END;
                            END;
                        END;
                    END;

                110:
                    BEGIN
                        IF SalesShptHeader.READPERMISSION THEN BEGIN
                            SalesShptHeader.RESET;
                            SalesShptHeader.SETFILTER("No.", DocNoFilter);
                            SalesShptHeader.SETFILTER("Posting Date", PostingDateFilter);
                            IF SalesShptHeader.FINDFIRST THEN BEGIN
                                SalesShptHeader."Posting Date" := UpdateDate_gDate;
                                SalesShipmentLine_gRec.SETRANGE("Document No.", SalesShptHeader."No.");
                                IF SalesShipmentLine_gRec.FINDFIRST THEN BEGIN
                                    REPEAT
                                        IF SalesShipmentLine_gRec."Posting Date" <> 0D THEN
                                            SalesShipmentLine_gRec."Posting Date" := UpdateDate_gDate;
                                        SalesShipmentLine_gRec.MODIFY;
                                    UNTIL SalesShipmentLine_gRec.NEXT = 0;
                                    SalesShptHeader."Posting Date" := UpdateDate_gDate;
                                    SalesShptHeader.MODIFY;
                                END;
                            END;
                        END;
                    END;

                32:
                    BEGIN
                        IF ItemLedgerEntry_gRec.READPERMISSION THEN BEGIN
                            ItemLedgerEntry_gRec.RESET;
                            ItemLedgerEntry_gRec.SETFILTER("Document No.", DocNoFilter);
                            ItemLedgerEntry_gRec.SETFILTER("Posting Date", PostingDateFilter);
                            IF ItemLedgerEntry_gRec.FINDSET THEN BEGIN
                                REPEAT
                                    ItemLedgerEntry_gRec."Posting Date" := UpdateDate_gDate;
                                    ItemLedgerEntry_gRec.MODIFY;
                                UNTIL ItemLedgerEntry_gRec.NEXT = 0;
                            END;
                        END;
                    END;

                254:
                    BEGIN
                        IF VATEntry_gRec.READPERMISSION THEN BEGIN
                            VATEntry_gRec.RESET;
                            VATEntry_gRec.SETFILTER("Document No.", DocNoFilter);
                            VATEntry_gRec.SETFILTER("Posting Date", PostingDateFilter);
                            IF VATEntry_gRec.FINDSET THEN BEGIN
                                REPEAT
                                    VATEntry_gRec."Posting Date" := UpdateDate_gDate;
                                    VATEntry_gRec.MODIFY;
                                UNTIL VATEntry_gRec.NEXT = 0;
                            END;
                        END;
                    END;

                7312:
                    BEGIN
                        IF WarehouseEntry_gRec.READPERMISSION THEN BEGIN
                            WarehouseEntry_gRec.RESET;
                            WarehouseEntry_gRec.SETFILTER("Reference No.", DocNoFilter);
                            WarehouseEntry_gRec.SETFILTER("Registering Date", PostingDateFilter);
                            IF WarehouseEntry_gRec.FINDSET THEN BEGIN
                                REPEAT
                                    WarehouseEntry_gRec."Registering Date" := UpdateDate_gDate;
                                    WarehouseEntry_gRec.MODIFY;
                                UNTIL WarehouseEntry_gRec.NEXT = 0;
                            END;
                        END;
                    END;

                112:
                    BEGIN
                        IF SalesInvHeader.READPERMISSION THEN BEGIN
                            SalesInvHeader.RESET;
                            SalesInvHeader.SETFILTER("No.", DocNoFilter);
                            SalesInvHeader.SETFILTER("Posting Date", PostingDateFilter);
                            IF SalesInvHeader.FINDFIRST THEN BEGIN
                                SalesInvHeader."Posting Date" := UpdateDate_gDate;
                                SalesInvLine_gRec.SETRANGE("Document No.", SalesInvHeader."No.");
                                IF SalesInvLine_gRec.FINDFIRST THEN BEGIN
                                    REPEAT
                                        IF SalesInvLine_gRec."Posting Date" <> 0D THEN
                                            SalesInvLine_gRec."Posting Date" := UpdateDate_gDate;
                                        SalesInvLine_gRec.MODIFY;
                                    UNTIL SalesInvLine_gRec.NEXT = 0;
                                    SalesInvHeader."Posting Date" := UpdateDate_gDate;
                                    SalesInvHeader.MODIFY;
                                END;
                            END;
                        END;
                    END;

                17:
                    BEGIN
                        IF GLEntry.READPERMISSION THEN BEGIN
                            GLEntry.RESET;
                            GLEntry.SETFILTER("Document No.", DocNoFilter);
                            GLEntry.SETFILTER("Posting Date", PostingDateFilter);
                            IF GLEntry.FINDFIRST THEN BEGIN
                                REPEAT
                                    GLEntry."Posting Date" := UpdateDate_gDate;
                                    GLEntry.MODIFY;
                                UNTIL GLEntry.NEXT = 0;
                            END;
                        END;
                    END;

                25:
                    BEGIN
                        IF VendLedgEntry.READPERMISSION THEN BEGIN
                            VendLedgEntry.RESET;
                            VendLedgEntry.SETFILTER("Document No.", DocNoFilter);
                            VendLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
                            IF VendLedgEntry.FINDFIRST THEN BEGIN
                                REPEAT
                                    VendLedgEntry."Posting Date" := UpdateDate_gDate;
                                    VendLedgEntry.MODIFY;
                                UNTIL VendLedgEntry.NEXT = 0;
                            END;
                        END;
                    END;

                380:
                    BEGIN
                        IF DtldVendLedgEntry.READPERMISSION THEN BEGIN
                            DtldVendLedgEntry.RESET;
                            DtldVendLedgEntry.SETFILTER("Document No.", DocNoFilter);
                            DtldVendLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
                            IF DtldVendLedgEntry.FINDFIRST THEN BEGIN
                                REPEAT
                                    DtldVendLedgEntry."Posting Date" := UpdateDate_gDate;
                                    DtldVendLedgEntry.MODIFY;
                                UNTIL DtldVendLedgEntry.NEXT = 0;
                            END;
                        END;
                    END;

                21:
                    BEGIN
                        IF CustLedgEntry.READPERMISSION THEN BEGIN
                            CustLedgEntry.RESET;
                            CustLedgEntry.SETFILTER("Document No.", DocNoFilter);
                            CustLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
                            IF CustLedgEntry.FINDFIRST THEN BEGIN
                                REPEAT
                                    CustLedgEntry."Posting Date" := UpdateDate_gDate;
                                    CustLedgEntry.MODIFY;
                                UNTIL CustLedgEntry.NEXT = 0;
                            END;
                        END;
                    END;

                379:
                    BEGIN
                        IF DtldCustLedgEntry.READPERMISSION THEN BEGIN
                            DtldCustLedgEntry.RESET;
                            DtldCustLedgEntry.SETFILTER("Document No.", DocNoFilter);
                            DtldCustLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
                            IF DtldCustLedgEntry.FINDFIRST THEN BEGIN
                                REPEAT
                                    DtldCustLedgEntry."Posting Date" := UpdateDate_gDate;
                                    DtldCustLedgEntry.MODIFY;
                                UNTIL DtldCustLedgEntry.NEXT = 0;
                            END;
                        END;
                    END;

                5802:
                    BEGIN
                        IF ValueEntry.READPERMISSION THEN BEGIN
                            ValueEntry.RESET;
                            ValueEntry.SETCURRENTKEY("Document No.");
                            ValueEntry.SETFILTER("Document No.", DocNoFilter);
                            ValueEntry.SETFILTER("Posting Date", PostingDateFilter);
                            IF ValueEntry.FINDFIRST THEN BEGIN
                                REPEAT
                                    ValueEntry."Posting Date" := UpdateDate_gDate;
                                    ValueEntry.MODIFY;
                                UNTIL ValueEntry.NEXT = 0;
                            END;
                        END;
                    END;

                271:
                    BEGIN
                        IF BankAccLedgEntry.READPERMISSION THEN BEGIN
                            BankAccLedgEntry.RESET;
                            BankAccLedgEntry.SETCURRENTKEY("Document No.", "Posting Date");
                            BankAccLedgEntry.SETFILTER("Document No.", DocNoFilter);
                            BankAccLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
                            IF BankAccLedgEntry.FINDFIRST THEN BEGIN
                                REPEAT
                                    BankAccLedgEntry."Posting Date" := UpdateDate_gDate;
                                    BankAccLedgEntry.MODIFY;
                                UNTIL BankAccLedgEntry.NEXT = 0;
                            END;
                        END;
                    END;

                272:
                    BEGIN
                        IF CheckLedgEntry.READPERMISSION THEN BEGIN
                            CheckLedgEntry.RESET;
                            CheckLedgEntry.SETCURRENTKEY("Document No.", "Posting Date");
                            CheckLedgEntry.SETFILTER("Document No.", DocNoFilter);
                            CheckLedgEntry.SETFILTER("Posting Date", PostingDateFilter);
                            IF CheckLedgEntry.FINDFIRST THEN BEGIN
                                REPEAT
                                    CheckLedgEntry."Posting Date" := UpdateDate_gDate;
                                    CheckLedgEntry.MODIFY;
                                UNTIL CheckLedgEntry.NEXT = 0;
                            END;
                        END;
                    END;

                7323:
                    BEGIN
                        IF PostedWhseShptLine.READPERMISSION THEN BEGIN
                            PostedWhseShptLine.RESET;
                            PostedWhseShptLine.SETFILTER("Posted Source No.", DocNoFilter);
                            IF PostedWhseShptLine.FINDFIRST THEN BEGIN
                                REPEAT
                                    PostedWhseShptLine."Posting Date" := UpdateDate_gDate;
                                    PostedWhseShptLine.MODIFY;
                                UNTIL PostedWhseShptLine.NEXT = 0;
                            END;
                        END;
                    END;
                ELSE
                    ERROR('Case is not defined for Table No %1', Rec."Table ID");
            END;
        UNTIL Rec.NEXT = 0;
    end;

    var
        DocType_Enum: Enum "Sales Document Type";

}