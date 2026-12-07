// Price changes made in E-Pump.
page 52147 "E-Pump Price Changes"
{
    Caption = 'E-Pump Price Changes';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "E-Pump Price Change";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Rows)
            {
                field("Change Id"; Rec."Change Id") { }
                field("Date"; Rec."Date") { }
                field("Schedule Date"; Rec."Schedule Date") { }
                field("Branch Id"; Rec."Branch Id") { }
                field("Branch Name"; Rec."Branch Name") { }
                field("State"; Rec."State") { }
                field("Product"; Rec."Product") { }
                field("Old Price"; Rec."Old Price") { }
                field("New Price"; Rec."New Price") { }
                field("Status"; Rec."Status") { }
                field("Changed By"; Rec."Changed By") { }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(FetchPriceChanges)
            {
                Caption = 'Price Changes';
                Image = Refresh;

                trigger OnAction()
                var
                    Options: Page "E-Pump Fetch Options";
                    Fetch: Codeunit "E-Pump Fetch";
                begin
                    Options.Show('Company,Branch,State,Start Date,End Date');
                    if Options.RunModal() <> Action::OK then
                        exit;
                    Message('%1 rows fetched.', Fetch.PriceChanges(Options.CompanyId(), Options.OptionalBranchId(), Options.State(), Options.StartDate(), Options.EndDate()));
                end;
            }
        }
    }
}
