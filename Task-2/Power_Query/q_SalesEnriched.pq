let
    Sales = q_Sales,
    MergeProduct = Table.NestedJoin(Sales, {"ProductID"}, q_Products, {"ProductID"}, "Prod", JoinKind.LeftOuter),
    ExpandProduct = Table.ExpandTableColumn(MergeProduct, "Prod", {"Category", "UnitCost", "ListPrice"}),
    MergeBranch = Table.NestedJoin(ExpandProduct, {"BranchID"}, q_Branches, {"BranchID"}, "Br", JoinKind.LeftOuter),
    ExpandBranch = Table.ExpandTableColumn(MergeBranch, "Br", {"Region"}),
    Gross = Table.AddColumn(ExpandBranch, "GrossRevenue", each [Quantity] * [ListPrice], Currency.Type),
    Net = Table.AddColumn(Gross, "NetRevenue", each [GrossRevenue] * (1 - [Discount]), Currency.Type),
    Cogs = Table.AddColumn(Net, "COGS", each [Quantity] * [UnitCost], Currency.Type),
    Profit = Table.AddColumn(Cogs, "GrossProfit", each [NetRevenue] - [COGS], Currency.Type),
    MonthStart = Table.AddColumn(Profit, "MonthStart", each Date.StartOfMonth([OrderDate]), type date)
in
    MonthStart
