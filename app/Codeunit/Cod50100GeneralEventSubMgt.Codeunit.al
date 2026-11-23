//SRBC-182 - 20241210 - SP - Refund Process change in BC - CRM
//SRBC-466 - 20260119 - NU - Error in Re-Application of unapplied Transaction.
//                           Created procedure FindApplnEntriesDtldtLedgEntry_lFnc to fill index buffer table with related application entry nos.
//                           Commented code //SP--STARTS<<
codeunit 50100 "General EventSub. Mgt."
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CustEntry-Apply Posted Entries", OnBeforeUnApplyCustomer, '', false, false)]
    local procedure OnBeforeUnApplyCustomer(DtldCustLedgEntry: Record "Detailed Cust. Ledg. Entry"; var IsHandled: Boolean);
    var
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
        UnApplyPaymentBuffer2: Record "UnApply Payment Buffer";
        IndexBuffer: Record "Index Buffer";
    begin
        if SingleInstanceMgt.IsMultipleUnApplyValidation() then begin
            DtldCustLedgEntry2.Get(DtldCustLedgEntry."Entry No.");

            DtldCustLedgEntry.Reset();
            if DtldCustLedgEntry2."Transaction No." = 0 then begin
                DtldCustLedgEntry.SetCurrentKey("Application No.", "Customer No.", "Entry Type");
                DtldCustLedgEntry.SetRange("Application No.", DtldCustLedgEntry2."Application No.");
            end else begin
                DtldCustLedgEntry.SetCurrentKey("Transaction No.", "Customer No.", "Entry Type");
                DtldCustLedgEntry.SetRange("Transaction No.", DtldCustLedgEntry2."Transaction No.");
            end;
            DtldCustLedgEntry.SetRange("Customer No.", DtldCustLedgEntry2."Customer No.");
            if DtldCustLedgEntry.FindLast() then begin//SRBC-466
                SingleInstanceMgt.StoreAppliedEntryNo(DtldCustLedgEntry."Entry No.");//SRBC-466
                FindApplnEntriesDtldtLedgEntry_lFnc(DtldCustLedgEntry."Cust. Ledger Entry No."); //SRBC-466
            end else//SRBC-466
                SingleInstanceMgt.StoreAppliedEntryNo(0);

            //SRBC-466 - Commented old code 
            //SP--STARTS<<
            // UnApplyPaymentBuffer2.Reset();
            // if UnApplyPaymentBuffer2.IsEmpty() then
            //     if DtldCustLedgEntry.FindSet() then
            //         repeat
            //             IndexBuffer.Reset();
            //             IndexBuffer.SetRange("Cust. Ledger Entry No.", DtldCustLedgEntry."Cust. Ledger Entry No.");
            //             if IndexBuffer.IsEmpty() then begin

            //                 IndexBuffer.Init();
            //                 IndexBuffer.Index := FindNextIndex();
            //                 IndexBuffer."Cust. Ledger Entry No." := DtldCustLedgEntry."Cust. Ledger Entry No.";
            //                 IndexBuffer."Dtd. Cust. Led. Entry No." := DtldCustLedgEntry."Entry No.";
            //                 IndexBuffer.Insert();
            //             end;
            //         until DtldCustLedgEntry.Next() = 0;
            //SP--ENDS>>
            //SRBC-466 - Commented old code 
            IsHandled := true;
        end;
    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"CustEntry-Apply Posted Entries", OnBeforePostUnApplyCustomerCommit, '', false, false)]
    local procedure OnBeforePostUnApplyCustomerCommit(var HideProgressWindow: Boolean; PreviewMode: Boolean; DetailedCustLedgEntry2: Record "Detailed Cust. Ledg. Entry"; DocNo: Code[20]; PostingDate: Date; CommitChanges: Boolean; var IsHandled: Boolean);
    begin
        if SingleInstanceMgt.IsMultipleUnApplyValidation() then
            HideProgressWindow := true;
    end;

    procedure FindNextIndex(): Integer
    var
        IndexBuffer: Record "Index Buffer";
    begin
        IndexBuffer.Reset();
        if IndexBuffer.FindLast() then
            exit(IndexBuffer.Index + 1)
        else
            exit(1);
    end;

    //SRBC-466 - START
    //Created Procedure to find applied entries and fill those entry nos in buffer table
    local procedure FindApplnEntriesDtldtLedgEntry_lFnc(CLEEntryNo: Integer)
    var
        CLE: Record "Cust. Ledger Entry";
        DtldCustLedgEntry1: Record "Detailed Cust. Ledg. Entry";
        DtldCustLedgEntry2: Record "Detailed Cust. Ledg. Entry";
        UnApplyPaymentBuffer2: Record "UnApply Payment Buffer";
        IndexBuffer: Record "Index Buffer";
    begin
        if CLE.Get(CLEEntryNo) then begin
            DtldCustLedgEntry1.SetCurrentKey("Cust. Ledger Entry No.");
            DtldCustLedgEntry1.SetRange("Cust. Ledger Entry No.", CLE."Entry No.");
            DtldCustLedgEntry1.SetRange(Unapplied, false);
            if DtldCustLedgEntry1.Find('-') then
                repeat
                    if DtldCustLedgEntry1."Cust. Ledger Entry No." =
                       DtldCustLedgEntry1."Applied Cust. Ledger Entry No."
                    then begin
                        DtldCustLedgEntry2.Init();
                        DtldCustLedgEntry2.SetCurrentKey("Applied Cust. Ledger Entry No.", "Entry Type");
                        DtldCustLedgEntry2.SetRange(
                          "Applied Cust. Ledger Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                        DtldCustLedgEntry2.SetRange("Entry Type", DtldCustLedgEntry2."Entry Type"::Application);
                        DtldCustLedgEntry2.SetRange(Unapplied, false);
                        if DtldCustLedgEntry2.Find('-') then
                            repeat
                                if DtldCustLedgEntry2."Cust. Ledger Entry No." <>
                                   DtldCustLedgEntry2."Applied Cust. Ledger Entry No."
                                then begin
                                    CLE.SetCurrentKey("Entry No.");
                                    CLE.SetRange("Entry No.", DtldCustLedgEntry2."Cust. Ledger Entry No.");
                                    if CLE.Find('-') then begin
                                        //Fill Index Buffer 
                                        UnApplyPaymentBuffer2.Reset();
                                        if UnApplyPaymentBuffer2.IsEmpty() then begin
                                            IndexBuffer.Reset();
                                            IndexBuffer.SetRange("Cust. Ledger Entry No.", CLE."Entry No.");
                                            if IndexBuffer.IsEmpty() then begin
                                                IndexBuffer.Init();
                                                IndexBuffer.Index := FindNextIndex();
                                                IndexBuffer."Cust. Ledger Entry No." := CLE."Entry No.";
                                                IndexBuffer."Dtd. Cust. Led. Entry No." := DtldCustLedgEntry2."Entry No.";
                                                IndexBuffer.Insert();
                                            end;
                                        end;
                                    end;
                                end;
                            until DtldCustLedgEntry2.Next() = 0;
                    end else begin
                        CLE.SetCurrentKey("Entry No.");
                        CLE.SetRange("Entry No.", DtldCustLedgEntry1."Applied Cust. Ledger Entry No.");
                        if CLE.Find('-') then begin
                            //Fill Index Buffer 
                            UnApplyPaymentBuffer2.Reset();
                            if UnApplyPaymentBuffer2.IsEmpty() then begin
                                IndexBuffer.Reset();
                                IndexBuffer.SetRange("Cust. Ledger Entry No.", CLE."Entry No.");
                                if IndexBuffer.IsEmpty() then begin
                                    IndexBuffer.Init();
                                    IndexBuffer.Index := FindNextIndex();
                                    IndexBuffer."Cust. Ledger Entry No." := CLE."Entry No.";
                                    IndexBuffer."Dtd. Cust. Led. Entry No." := DtldCustLedgEntry1."Entry No.";
                                    IndexBuffer.Insert();
                                end;
                            end;
                        end;
                    end;
                until DtldCustLedgEntry1.Next() = 0;
        end;
    end;
    //SRBC-466 - END
    var
        SingleInstanceMgt: COdeunit "Single Instance Mgt.";
}