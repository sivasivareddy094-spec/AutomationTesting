pageextension 50007 ContactListExt extends "Contact List"
{
    layout
    {
        addafter("Coupled to Dataverse")
        {
            field("CRM Contact ID"; Rec."CRM Contact ID")
            {
                ApplicationArea = all;
                ToolTip = 'Specifies the value of the CRM Contact ID field.';
            }

        }
    }
}
