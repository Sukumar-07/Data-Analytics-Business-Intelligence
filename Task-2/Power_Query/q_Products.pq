let
    Source = Csv.Document(File.Contents(SourceFolder & "Products_Raw.csv"), [Delimiter=",", Encoding=65001, QuoteStyle=QuoteStyle.Csv]),
    Promoted = Table.PromoteHeaders(Source, [PromoteAllScalars=true]),
    CleanText = Table.TransformColumns(Promoted, {{"ProductName", Text.Trim, type text}, {"Category", each Text.Proper(Text.Trim(_)), type text}}),
    Typed = Table.TransformColumnTypes(CleanText, {{"UnitCost", Currency.Type}, {"ListPrice", Currency.Type}, {"ProductID", type text}, {"SubCategory", type text}, {"Supplier", type text}})
in
    Typed
