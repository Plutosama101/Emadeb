// The current price of each product at each branch.
page 52148 "E-Pump Product Prices"
{
    Caption = 'E-Pump Product Prices';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "E-Pump Product Price";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Rows)
            {
                field("Branch Id"; Rec."Branch Id") { }
                field("Branch Name"; Rec."Branch Name") { }
                field("Product Name"; Rec."Product Name") { }
                field("Price"; Rec."Price") { }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(FetchProductPrices)
            {
                Caption = 'Product Prices';
                Image = Refresh;

                trigger OnAction()
                var
                    Options: Page "E-Pump Fetch Options";
                    Fetch: Codeunit "E-Pump Fetch";
                begin
                    Options.Show('Company,Branch,State');
                    if Options.RunModal() <> Action::OK then
                        exit;
                    Message('%1 rows fetched.', Fetch.ProductPrices(Options.CompanyId(), Options.OptionalBranchId(), Options.State()));
                end;
            }
        }
    }
}
