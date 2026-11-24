table 90000 "Discount Calculation"
{
    Caption = 'Discount Calculation';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "Entry No."; Integer)
        {
            Caption = 'Entry No.';
            AutoIncrement = true;
        }

        field(2; Description; Text[100])
        {
            Caption = 'Description';
        }

        field(3; "Original Amount"; Decimal)
        {
            Caption = 'Original Amount';
            DecimalPlaces = 2 : 2;

            trigger OnValidate()
            begin
                CalculateDiscount();
            end;
        }

        field(4; "Discount %"; Decimal)
        {
            Caption = 'Discount %';
            DecimalPlaces = 0 : 2;

            trigger OnValidate()
            begin
                if ("Discount %" < 0) or ("Discount %" > 100) then
                    Error('Discount percentage must be between 0 and 100.');

                CalculateDiscount();
            end;
        }

        field(5; "Discount Amount"; Decimal)
        {
            Caption = 'Discount Amount';
            Editable = false;
            DecimalPlaces = 2 : 2;
        }

        field(6; "Final Amount"; Decimal)
        {
            Caption = 'Final Amount';
            Editable = false;
            DecimalPlaces = 2 : 2;
        }
    }

    keys
    {
        key(PK; "Entry No.")
        {
            Clustered = true;
        }
    }

    procedure CalculateDiscount()
    begin
        if "Original Amount" < 0 then
            Error('Original amount cannot be negative.');

        if ("Discount %" < 0) or ("Discount %" > 100) then
            Error('Discount percentage must be between 0 and 100.');

        "Discount Amount" := Round("Original Amount" * "Discount %" / 100, 0.01);

        "Final Amount" := "Original Amount" - "Discount Amount";
    end;
}