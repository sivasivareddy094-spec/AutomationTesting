//SRBC-298 - SY - 23042025 - Created enum for API reqauest log
enum 50012 PaymentType
{
    Extensible = true;

    value(0; " ") { }

    value(1; "Check Deposit")
    {
        Caption = 'Check Deposit';
    }
    value(2; "Studio Transfer")
    {
        Caption = 'Studio Transfer';
    }
    value(3; "Edit Charge")
    {
        Caption = 'Edit Charge';
    }
    value(4; "Delete Charge")
    {
        Caption = 'Delete Charge';
    }
    value(5; "Edit Payment")
    {
        Caption = 'Edit Payment';
    }
    value(6; "Delete Payment")
    {
        Caption = 'Delete Payment';
    }
    value(7; "Edit Discount")
    {
        Caption = 'Edit Discount';
    }
    value(8; "Delete Discount")
    {
        Caption = 'Delete Discount';
    }
}
