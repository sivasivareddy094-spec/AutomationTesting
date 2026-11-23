pageextension 50021 "GL Account Ext." extends "G/L Account List"
{
    layout { }

    actions
    {
        // Add changes to page actions here
    }

    var
        myInt: Integer;

    procedure GetSelectedFields_gFnc(var GLAccount_vTxt: Text[250])
    var
        GLAccount_lRec: Record "G/L Account";
    begin
        GLAccount_lRec.Reset();
        CurrPage.SetSelectionFilter(GLAccount_lRec);
        if GLAccount_lRec.FindSet() then
            repeat
                if GLAccount_vTxt <> '' then
                    GLAccount_vTxt += '|' + GLAccount_lRec."No."
                else
                    GLAccount_vTxt := GLAccount_lRec."No.";
            until GLAccount_lRec.Next() = 0;
    end;
}