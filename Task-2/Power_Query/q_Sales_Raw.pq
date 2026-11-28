let
    Source = Folder.Files(SourceFolder & "Sales"),
    CsvOnly = Table.SelectRows(Source, each Text.StartsWith([Name], "Sales_") and [Extension] = ".csv"),
    Parsed = Table.AddColumn(CsvOnly, "Data", each Table.PromoteHeaders(Csv.Document([Content], [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]), [PromoteAllScalars=true])),
    Kept = Table.SelectColumns(Parsed, {"Name", "Data"}),
    Cols = {"OrderID", "OrderDate", "BranchID", "CustomerID", "ProductID", "Quantity", "Discount", "Channel"},
    Appended = Table.ExpandTableColumn(Kept, "Data", Cols),
    AllText = Table.TransformColumnTypes(Appended, List.Transform(Cols, each {_, type text}))
in
    AllText
