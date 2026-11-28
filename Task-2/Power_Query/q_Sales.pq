let
    Source = q_Sales_Raw,
    TrimText = Table.TransformColumns(Source, {{"BranchID", each Text.Upper(Text.Trim(_)), type text}, {"ProductID", each Text.Upper(Text.Trim(_)), type text}, {"CustomerID", each Text.Trim(_), type text}}),
    FillCustomer = Table.ReplaceValue(TrimText, "", "UNKNOWN", Replacer.ReplaceValue, {"CustomerID"}),
    Channel = Table.TransformColumns(FillCustomer, {{"Channel", each let k = Text.Lower(Text.Remove(_, {" ", "-"})) in if k = "online" then "Online" else if k = "instore" then "In-Store" else if k = "marketplace" then "Marketplace" else null, type text}}),
    Dates = Table.TransformColumns(Channel, {{"OrderDate", each try Date.FromText(_, [Format="yyyy-MM-dd"]) otherwise Date.FromText(_, [Format="dd/MM/yyyy"]), type date}}),
    Qty = Table.TransformColumns(Dates, {{"Quantity", each Number.From(_), Int64.Type}}),
    Disc = Table.TransformColumns(Qty, {{"Discount", each try Number.From(_) otherwise 0, type number}}),
    NoErrors = Table.RemoveRowsWithErrors(Disc),
    ValidQty = Table.SelectRows(NoErrors, each [Quantity] > 0),
    NoDuplicates = Table.Distinct(ValidQty, {"OrderID"}),
    Result = Table.RemoveColumns(NoDuplicates, {"Name", "SourceFile"}, MissingField.Ignore)
in
    Result
