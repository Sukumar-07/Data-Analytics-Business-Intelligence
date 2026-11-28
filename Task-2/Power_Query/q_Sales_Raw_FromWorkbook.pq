let
    // Single-file alternative to q_Sales_Raw: reads the Raw_Sales table inside this workbook
    Source = Excel.CurrentWorkbook(){[Name="tblRawSales"]}[Content],
    AllText = Table.TransformColumnTypes(Source, List.Transform(Table.ColumnNames(Source), each {_, type text}))
in
    AllText
