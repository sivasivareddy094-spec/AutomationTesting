pageextension 50120 JQEntry extends "Job Queue Entries"
{
    layout
    {

    }
    actions
    {
        addafter(Restart)
        {
            action(SetStatusToError)
            {
                ApplicationArea = all;
                trigger OnAction()
                var
                    myInt: Integer;
                begin
                    Rec.SetError('Marked as error');
                end;
            }
        }
    }
}
