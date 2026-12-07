table 52127 "E-Pump Price Change"
{
    Caption = 'E-Pump Price Change';
    DataClassification = CustomerContent;
    LookupPageId = "E-Pump Price Changes";
    DrillDownPageId = "E-Pump Price Changes";

    fields
    {
        field(1; "Change Id"; Text[50]) { }
        field(2; "Date"; DateTime) { }
        field(3; "Schedule Date"; DateTime) { }
        field(4; "Branch Id"; Text[50]) { }
        field(5; "Branch Name"; Text[250]) { }
        field(6; "State"; Text[250]) { }
        field(7; "Product"; Text[250]) { }
        field(8; "Old Price"; Decimal) { }
        field(9; "New Price"; Decimal) { }
        field(10; "Status"; Text[250]) { }
        field(11; "Changed By"; Text[250]) { }
    }

    keys
    {
        key(PK; "Change Id") { Clustered = true; }
    }
}
