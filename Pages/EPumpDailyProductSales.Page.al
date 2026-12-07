// Totals per product per day. For viewing only: these rows are totals, not single sales, so they are not converted to sales documents.
page 52146 "E-Pump Daily Product Sales"
{
    Caption = 'E-Pump Daily Product Sales';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "E-Pump Daily Product Sale";
    Editable = false;

    layout
    {
        area(Content)
        {
            repeater(Rows)
            {
                field("Source"; Rec."Source") { }
                field("Date"; Rec."Date") { }
                field("Branch Id"; Rec."Branch Id") { }
                field("Branch Name"; Rec."Branch Name") { }
                field("State"; Rec."State") { }
                field("Product Name"; Rec."Product Name") { }
                field("Tank Name"; Rec."Tank Name") { }
                field("Price"; Rec."Price") { }
                field("Volume Sold"; Rec."Volume Sold") { }
                field("Amount Sold"; Rec."Amount Sold") { }
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(FetchDaySale)
            {
                Caption = 'Day Sales for a Branch';
                Image = Refresh;

                trigger OnAction()
                var
                    Options: Page "E-Pump Fetch Options";
                    Fetch: Codeunit "E-Pump Fetch";
                begin
                    Options.Show('Branch,Start Date,End Date');
                    if Options.RunModal() <> Action::OK then
                        exit;
                    Message('%1 rows fetched.', Fetch.DaySale(Options.BranchId(), Options.StartDate(), Options.EndDate()));
                end;
            }
            action(FetchCompanyBranchSales)
            {
                Caption = 'Company Branch Sales';
                Image = Refresh;

                trigger OnAction()
                var
                    Options: Page "E-Pump Fetch Options";
                    Fetch: Codeunit "E-Pump Fetch";
                begin
                    Options.Show('Company,Start Date,End Date');
                    if Options.RunModal() <> Action::OK then
                        exit;
                    Message('%1 rows fetched.', Fetch.CompanyBranchSales(Options.CompanyId(), Options.StartDate(), Options.EndDate()));
                end;
            }
            action(FetchCompanySalesSummary)
            {
                Caption = 'Sales Summary for a Company';
                Image = Refresh;

                trigger OnAction()
                var
                    Options: Page "E-Pump Fetch Options";
                    Fetch: Codeunit "E-Pump Fetch";
                begin
                    Options.Show('Company,Start Date,End Date');
                    if Options.RunModal() <> Action::OK then
                        exit;
                    Message('%1 rows fetched.', Fetch.CompanySalesSummary(Options.CompanyId(), Options.StartDate(), Options.EndDate()));
                end;
            }
        }
    }
}
