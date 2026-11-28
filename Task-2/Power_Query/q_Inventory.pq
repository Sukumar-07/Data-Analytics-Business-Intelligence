let
    Source = Csv.Document(File.Contents(SourceFolder & "Inventory_Snapshots.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Promoted = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    Typed = Table.TransformColumnTypes(Promoted, {{"SnapshotMonth", type date}, {"StockOnHand", Int64.Type}, {"ReorderLevel", Int64.Type}, {"BranchID", type text}, {"ProductID", type text}}),
    NoMissing = Table.SelectRows(Typed, each [StockOnHand] <> null and [ReorderLevel] <> null)
in
    NoMissing
