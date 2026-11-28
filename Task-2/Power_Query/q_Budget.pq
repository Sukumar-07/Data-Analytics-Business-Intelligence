let
    Source = Csv.Document(File.Contents(SourceFolder & "Budget_Wide.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Promoted = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Unpivoted = Table.UnpivotOtherColumns(Promoted, {"BranchID", "Year", "Line"}, "MonthName", "Budget"),
    WithMonth = Table.AddColumn(Unpivoted, "Month", each #date(Number.From([Year]), List.PositionOf({"Jan","Feb","Mar","Apr","May","Jun","Jul","Aug","Sep","Oct","Nov","Dec"}, [MonthName]) + 1, 1), type date),
    Typed = Table.TransformColumnTypes(WithMonth, {{"Budget", Currency.Type}, {"BranchID", type text}, {"Line", type text}}),
    Result = Table.SelectColumns(Typed, {"Month", "BranchID", "Line", "Budget"})
in
    Result
