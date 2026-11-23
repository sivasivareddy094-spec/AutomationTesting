codeunit 50009 "Journals Posting Error Handlin"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Gen. Jnl.-Check Line", OnBeforeCheckZeroAmount, '', false, false)]
    local procedure MyProcedure(GenJnlLine: Record "Gen. Journal Line"; IsBatchMode: Boolean; var IsHandled: Boolean)
    begin
        // if not MyTryMethod(GenJnlLine) then begin
        //     GenJnlLine."Error Message" := GetLastErrorText();
        //     IsHandled := true;
        //     //ErrorInfo.Create()
        // end;

        //Message('Something is wrong');
    end;

    //     [try function]
    [TryFunction]
    local procedure MyTryMethod(Var GJLine: Record "Gen. Journal Line")
    begin
        // IF GJLine.Amount = 0 then
        //     GJLine.FieldError(Amount, 'Amount is missing');

    end;

}


