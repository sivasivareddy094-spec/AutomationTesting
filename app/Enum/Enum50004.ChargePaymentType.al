/// <summary>
/// Enum Charge Payment Type (ID 50004).
/// </summary>
enum 50004 "Charge Payment Type"
{
    Extensible = true;

    value(0; " ")
    {
        Caption = ' ';
    }
    value(1; Security)
    {
        Caption = 'Security Deposit';
    }
    value(2; "Late Fee")
    {
        Caption = 'Late Fee';
    }
    value(3; Check)
    {
        Caption = 'Check';
    }
    value(4; "License Fee")
    {
        Caption = 'License Fee';
    }
    value(5; Repairs)
    {
        Caption = 'Repairs';
    }
    value(6; "ACH Fee")
    {
        Caption = 'ACH Fee';
    }
    value(7; "E-Payment")
    {
        Caption = 'E-Payment';
    }
    value(8; "Returned Payment")
    {
        Caption = 'Returned Payment';
    }
    value(9; "Returned Fee;")
    {
        Caption = 'Returned Fee';
    }
}
