let
    Source = Csv.Document(File.Contents(SourceFolder & "Customers_Raw.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Promoted = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    FillSegment = Table.ReplaceValue(Promoted, "", "Unassigned", Replacer.ReplaceValue, {"Segment"}),
    NoDuplicates = Table.Distinct(FillSegment, {"CustomerID"}),
    Typed = Table.TransformColumnTypes(NoDuplicates, {{"JoinDate", type date}, {"CustomerID", type text}, {"Segment", type text}})
in
    Typed
