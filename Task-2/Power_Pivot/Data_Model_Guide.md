# Power Pivot Data Model Guide (about 15 minutes)

## 1. Tables in the model
Fact_Sales (= `q_SalesEnriched`), Fact_Finance (= `q_Finance`), Fact_Inventory (= `q_Inventory`), Dim_Branch (= `q_Branches`), Dim_Product (= `q_Products`), Dim_Customer (= `q_Customers`) and **Dim_Date**.

Add Dim_Date: Power Query > Blank Query > `= List.Dates(#date(2024,1,1), 731, #duration(1,0,0,0))` > To Table > rename column `Date`, type Date; or load the `Dim_Date` sheet from this workbook as a table.

## 2. Relationships (Data > Manage Data Model > Diagram View; all many-to-one, single direction)
| From (many) | To (one) |
|---|---|
| Fact_Sales[OrderDate] | Dim_Date[Date] |
| Fact_Sales[BranchID] | Dim_Branch[BranchID] |
| Fact_Sales[ProductID] | Dim_Product[ProductID] |
| Fact_Sales[CustomerID] | Dim_Customer[CustomerID] |
| Fact_Finance[Month] | Dim_Date[Date] |
| Fact_Finance[BranchID] | Dim_Branch[BranchID] |
| Fact_Inventory[SnapshotMonth] | Dim_Date[Date] |
| Fact_Inventory[BranchID] | Dim_Branch[BranchID] |
| Fact_Inventory[ProductID] | Dim_Product[ProductID] |

Mark **Dim_Date** as the Date table (Design > Mark as Date Table). Orders with CustomerID "UNKNOWN" appear as a (Blank) customer - expected.

## 3. Measures
Paste each line of `Measures.dax` (or the `Data_Model` sheet) with **Power Pivot > Calculation Area** or **Excel > Measures > New Measure**: Total Revenue, Gross Profit, Gross Margin %, Orders, AOV, Revenue PY, YoY %, YTD, Revenue Budget, vs Budget %, OpEx Actual/Budget, EBIT, EBIT Margin %, Items Below Reorder, ...

## 4. Slicers, timeline and PivotChart
Insert > PivotTable > **Use this workbook's Data Model**. Rows: Dim_Branch[Region]; Values: [Total Revenue], [Gross Profit], [EBIT]. PivotTable Analyze > **Insert Slicer** (Dim_Branch[Region], Dim_Product[Category]) and **Insert Timeline** (Dim_Date[Date]). Insert > PivotChart. Right-click each slicer > **Report Connections** to link all PivotTables.

## 5. Optimisation checklist
Remove unused columns, use measures instead of calculated columns, keep keys as integers/dates, hide key columns, one-direction relationships, avoid volatile worksheet functions in reports.
