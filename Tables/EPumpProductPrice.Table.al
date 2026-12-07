// Current price of each product at each branch. Each fetch replaces the list.
table 52128 "E-Pump Product Price"
{
    Caption = 'E-Pump Product Price';
    DataClassification = CustomerContent;
    LookupPageId = "E-Pump Product Prices";
    DrillDownPageId = "E-Pump Product Prices";

    fields
    {
        field(1; "Entry No."; Integer) { AutoIncrement = true; }
        field(2; "Branch Id"; Text[50]) { }
        field(3; "Branch Name"; Text[250]) { }
        field(4; "Product Name"; Text[250]) { }
        field(5; "Price"; Decimal) { }
    }

    keys
    {
        key(PK; "Entry No.") { Clustered = true; }
    }
}
