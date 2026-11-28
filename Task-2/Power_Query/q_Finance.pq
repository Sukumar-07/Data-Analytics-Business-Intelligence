let
    SalesByBranchMonth = Table.Group(q_SalesEnriched, {"MonthStart", "BranchID"}, {{"Revenue", each List.Sum([NetRevenue]), Currency.Type}, {"COGS", each List.Sum([COGS]), Currency.Type}}),
    Unpivoted = Table.UnpivotOtherColumns(SalesByBranchMonth, {"MonthStart", "BranchID"}, "Line", "Actual"),
    Renamed = Table.RenameColumns(Unpivoted, {{"MonthStart", "Month"}}),
    AppendOpex = Table.Combine({Renamed, q_Finance_Actuals}),
    MergeBudget = Table.NestedJoin(AppendOpex, {"Month", "BranchID", "Line"}, q_Budget, {"Month", "BranchID", "Line"}, "Bud", JoinKind.LeftOuter),
    Expanded = Table.ExpandTableColumn(MergeBudget, "Bud", {"Budget"}),
    Typed = Table.TransformColumnTypes(Expanded, {{"Actual", Currency.Type}, {"Budget", Currency.Type}})
in
    Typed
