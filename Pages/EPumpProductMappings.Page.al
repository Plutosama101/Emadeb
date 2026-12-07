// Fill this in once: "PMS = ITM0001, AGO = ITM0002".
// Pumps without an Item No. then get their item from here.
page 52145 "E-Pump Product Mappings"
{
    Caption = 'E-Pump Product Mappings';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "E-Pump Product Mapping";

    layout
    {
        area(Content)
        {
            repeater(Rows)
            {
                field("Product Name"; Rec."Product Name") { ToolTip = 'The product name exactly as E-Pump sends it, e.g. PMS.'; }
                field("Item No."; Rec."Item No.") { }
                field("Item Description"; Rec."Item Description") { }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(AddFromPumps)
            {
                Caption = 'Add Product Names';
                Image = Add;
                ToolTip = 'Adds every product name found on the Branch Pumps, Transactions and Pump Sales pages, so you only have to choose the items.';

                trigger OnAction()
                var
                    Pump: Record "E-Pump Branch Pump";
                    Trans: Record "E-Pump Transaction";
                    Sale: Record "E-Pump Pump Sale";
                    Added: Integer;
                begin
                    // Pumps may be empty: /Branch/Pumps is not allowed for every E-Pump account
                    if Pump.FindSet() then
                        repeat
                            Added += AddName(Pump."Product Name");
                        until Pump.Next() = 0;
                    if Trans.FindSet() then
                        repeat
                            Added += AddName(Trans."Product Name");
                        until Trans.Next() = 0;
                    if Sale.FindSet() then
                        repeat
                            Added += AddName(Sale."Product Name");
                        until Sale.Next() = 0;
                    Message('%1 product name(s) added.', Added);
                end;
            }
            action(ApplyToPumps)
            {
                Caption = 'Apply to Pumps';
                Image = Apply;
                ToolTip = 'Fills in the Item No. on every pump that does not have one yet. Items you set by hand are never changed.';

                trigger OnAction()
                var
                    Pump: Record "E-Pump Branch Pump";
                    Mapping: Record "E-Pump Product Mapping";
                    Updated: Integer;
                begin
                    if Pump.FindSet(true) then
                        repeat
                            if (Pump."Item No." = '') and (Mapping.ItemFor(Pump."Product Name") <> '') then begin
                                Pump."Item No." := Mapping.ItemFor(Pump."Product Name");
                                Pump.Modify();
                                Updated += 1;
                            end;
                        until Pump.Next() = 0;
                    Message('%1 pump(s) updated.', Updated);
                end;
            }
        }
    }

    // Adds the product name if it is not there yet. Gives back 1 when added, 0 when not.
    local procedure AddName(ProductName: Text): Integer
    var
        Mapping: Record "E-Pump Product Mapping";
    begin
        if (ProductName = '') or Mapping.Get(ProductName) then
            exit(0);
        Mapping.Init();
        Mapping."Product Name" := CopyStr(ProductName, 1, MaxStrLen(Mapping."Product Name"));
        Mapping.Insert();
        exit(1);
    end;
}
