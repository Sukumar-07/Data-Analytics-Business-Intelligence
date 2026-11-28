let
    Source = Csv.Document(File.Contents(SourceFolder & "Branches_Raw.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Promoted = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    SplitBranch = Table.SplitColumn(Promoted, "Branch", Splitter.SplitTextByDelimiter(" - ", QuoteStyle.Csv), {"BranchID", "City"}),
    Trimmed = Table.TransformColumns(SplitBranch, {{"BranchID", Text.Trim, type text}, {"City", Text.Trim, type text}}),
    Typed = Table.TransformColumnTypes(Trimmed, {{"Country", type text}, {"Region", type text}, {"Manager", type text}, {"OpenYear", Int64.Type}}),
    Reordered = Table.ReorderColumns(Typed, {"BranchID", "City", "Country", "Region", "Manager", "OpenYear"})
in
    Reordered
