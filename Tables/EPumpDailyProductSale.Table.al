// Totals per product per day (or per period). No id from E-Pump, so each fetch replaces the rows of the same Source.
table 52126 "E-Pump Daily Product Sale"
{
    Caption = 'E-Pump Daily Product Sale';
    DataClassification = CustomerContent;
    LookupPageId = "E-Pump Daily Product Sales";
    DrillDownPageId = "E-Pump Daily Product Sales";

    fields
    {
        field(1; "Entry No."; Integer) { AutoIncrement = true; }
        field(2; "Source"; Text[250]) { }
        field(3; "Date"; DateTime) { }
        field(4; "Branch Id"; Text[50]) { }
        field(5; "Branch Name"; Text[250]) { }
        field(6; "State"; Text[250]) { }
        field(7; "Product Name"; Text[250]) { }
        field(8; "Tank Name"; Text[250]) { }
        field(9; "Price"; Decimal) { }
        field(10; "Volume Sold"; Decimal) { }
        field(11; "Amount Sold"; Decimal) { }
    }

    keys
    {
        key(PK; "Entry No.") { Clustered = true; }
        key(SourceKey; "Source") { }
    }
}
