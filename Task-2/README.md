# Enterprise Sales Performance & Financial Analytics Dashboard (Excel)

**Summerix Global - Data Analytics & Business Intelligence Internship - Task 2**
Advanced Excel, Power Query, Power Pivot, financial modelling, forecasting, what-if analysis and dashboard automation.

> **Status (read first).** The Excel workbook, datasets, financial model, forecast, what-if analysis, dashboard, scorecard, automated reports, insights and documentation are complete and verified against an independent Python calculation. **Power Query queries and the Power Pivot data model are delivered as ready-to-paste M scripts, DAX measures and step-by-step guides** - they must be created inside Excel (about 35 minutes; see `Documentation/ETL_Guide.md` and `Power_Pivot/Data_Model_Guide.md`) because they cannot be generated outside Excel. **Slicers and timelines** are added the same way (5 minutes). The workbook was verified with LibreOffice; open it in Microsoft Excel 365/2021 to see the dynamic-array demos in `Functions_Lab`.

## 1. Business problem
A multinational retailer (12 branches, 4 regions, 20 products) receives sales, finance, budget and inventory files every month. Reporting is manual and slow. This project builds an automated, repeatable Excel solution that imports multiple datasets, cleans and transforms them, models the data, analyses finances against budget, forecasts 2026 and produces executive dashboards and reports.

## 2. Folder structure
```
Enterprise-Sales-Analytics/
|-- Enterprise_Sales_Analytics.xlsx     main workbook (23 sheets)
|-- Raw_Data/                           24 monthly sales CSVs + branches, products, customers, finance, budget, inventory (deliberately messy)
|-- Cleaned_Data/                       output of the ETL (CSV)
|-- Power_Query/                        12 M scripts (*.pq) - parameter + 11 queries (one is a single-file alternative)
|-- Power_Pivot/                        Measures.dax + Data_Model_Guide.md
|-- Financial_Model/                    Financial_Analysis_Report.md
|-- Dashboard/                          Dashboard_Preview.png
|-- Reports/                            Executive_Summary.md
|-- Documentation/                      ETL_Guide.md
|-- Screenshots/                        10 workbook screenshots
|-- README.md
`-- Project_Notes.md                    assumptions, decisions, validation
```

## 3. Data and ETL
- 24 monthly sales files (Jan-2024 to Dec-2025): 14,303 raw rows -> **14,134 clean order lines** (171 blank CustomerIDs filled, 71 error-valued discounts fixed, 56 invalid quantities and 113 duplicates removed; two date formats, text variants and shuffled column orders handled).
- Wide-format finance and budget files are **unpivoted**; branch names are **split**; products and branches are **merged** into sales; revenue/COGS from sales and OpEx actuals are **appended** and merged with budget.
- The workbook's `ETL_Log` sheet reconciles every step; `PQ_Scripts` holds the M code.

## 4. What is in the workbook
| Part of the brief | Sheet(s) |
|---|---|
| A. Advanced functions (INDEX/MATCH, XLOOKUP, OFFSET, INDIRECT, SUMIFS, COUNTIFS, AVERAGEIFS, IFS, SWITCH, TEXTJOIN, UNIQUE, FILTER, SORT, SORTBY, SEQUENCE, RANDARRAY) | `Functions_Lab`, plus INDEX/MATCH and SUMIFS throughout |
| B. Power Query ETL | `PQ_Scripts`, `ETL_Log`, `Power_Query/*.pq` |
| C. Power Pivot | `Data_Model`, `Power_Pivot/Measures.dax`, star-schema tables `Fact_*` / `Dim_*` |
| D. Dashboard automation (named ranges, dynamic charts, filters, navigation) | `Dashboard`, `Lists`, `Calc_Dash` |
| E. Financial modelling (budget, revenue, profit, cost, break-even, variance) | `Financial_Model`, `Break_Even` |
| F. Forecasting and what-if (trend, moving average, Goal Seek, scenarios, sensitivity) | `Forecast`, `What_If` |
| G. Business reporting (KPI scorecard, monthly/quarterly/annual) | `KPI_Scorecard`, `Reports` |
| H. Insights | `Insights`, `Reports/Executive_Summary.md`, `Financial_Model/Financial_Analysis_Report.md` |

Use the yellow **Year** and **Region** drop-downs on the Dashboard: every KPI, chart, report, scorecard, forecast and model recalculates.

## 5. Key results (FY2025, all regions)
- Net revenue **$2,016,239** (+10.7% YoY, +2.0% vs budget); gross margin 39.2%; EBIT **$192,616** (9.6% margin, +8.7% vs budget).
- **Asia Pacific** grew fastest (+24.9%); Middle East & Africa was weakest (+0.8%); Europe is furthest behind budget (-4.5%).
- Highest-profit products: Smartphone X, Laptop Pro 15, Winter Jacket. Electronics is 58% of revenue at a 26% margin; beauty and fashion earn 63-70%.
- Risks: all six expense lines over budget; 26.7% of branch-SKU pairs below reorder level.
- **FY2026 forecast $2.14M (+6.3%)**, peaking in December; hold-out MAPE 3.9% vs 10.7% for a seasonal-naive benchmark.
- Break-even revenue $1.32M -> margin of safety 34%.
- What-if FY2026 EBIT: Base $219K, Best $363K, Worst $33K.

## 6. KPI scorecard (Dashboard filters: 2025 / All)
| KPI | Actual | Target | Status |
|---|---|---|---|
| Net Revenue vs Budget ($) | $2,016,239 | $1,976,974 | GREEN |
| Gross Margin % | 39.2% | 40.0% | AMBER |
| EBIT Margin % | 9.6% | 10.0% | AMBER |
| Revenue Growth YoY % | 10.7% | 12.0% | AMBER |
| Average Order Value ($) | $271.58 | $275.00 | AMBER |
| OpEx % of Revenue | 29.7% | 29.0% | AMBER |
| Discount Rate | 5.7% | 5.5% | AMBER |
| EBIT vs Budget % | 8.7% | 0.0% | GREEN |
| Stock Below Reorder % (Dec-2025) | 26.7% | 15.0% | RED |
| Orders per Branch per Month | 51.6 | 55.0 | AMBER |

## 7. Documentation visuals

### 7.1 Power Query ETL Workflow
```mermaid
flowchart LR
A[24 monthly sales CSVs] --> B[Folder.Files + append by column name]
B --> C[Trim, standardise IDs and channels]
C --> D[Parse dates, fix errors, fill blanks]
D --> E[Remove invalid qty and duplicates]
E --> F[Merge products + branches]
F --> G[Custom columns: revenue, COGS, profit]
H[Finance / Budget wide CSVs] --> I[Unpivot months] --> J[Append + merge actual and budget]
G --> K[(Data Model)]
J --> K
L[Branches / Products / Customers / Inventory] --> K
```

### 7.2 Excel Power Pivot Data Model
```mermaid
erDiagram
Dim_Date ||--o{ Fact_Sales : "OrderDate"
Dim_Branch ||--o{ Fact_Sales : BranchID
Dim_Product ||--o{ Fact_Sales : ProductID
Dim_Customer ||--o{ Fact_Sales : CustomerID
Dim_Date ||--o{ Fact_Finance : Month
Dim_Branch ||--o{ Fact_Finance : BranchID
Dim_Date ||--o{ Fact_Inventory : SnapshotMonth
Dim_Branch ||--o{ Fact_Inventory : BranchID
Dim_Product ||--o{ Fact_Inventory : ProductID
```
![Data model sheet](Screenshots/09_Data_Model_Design.png)

### 7.3 Advanced Excel Dashboard Layout
```mermaid
flowchart TB
T[Title + navigation links + Year / Region selectors]
T --> K1[KPI row 1: Revenue, Gross Profit, EBIT, EBIT margin, vs Budget]
K1 --> K2[KPI row 2: YoY, Orders, AOV, Discount, Stock below reorder]
K2 --> C1[Monthly revenue vs budget vs prior year | Regional performance]
C1 --> C2[Top 10 products by profit | Category mix]
C2 --> C3[OpEx budget analysis | Forecast with 95% band]
```
![Dashboard](Screenshots/01_Dashboard.png)

### 7.4 Financial Forecasting Report
Seasonal index -> deseasonalise -> linear trend -> re-seasonalise; validated on a hold-out (Jul-Dec 2025). Full write-up: `Financial_Model/Financial_Analysis_Report.md`.
![Forecast](Screenshots/06_Forecast.png)

### 7.5 Budget vs Actual Dashboard
![P&L actual vs budget](Screenshots/04_Financial_Model_PnL.png)
The Dashboard shows revenue vs budget by month and region and operating expenses vs budget by line.

### 7.6 KPI Scorecards
![KPI scorecard](Screenshots/02_KPI_Scorecard.png)

### 7.7 Automated Reporting Workflow
```mermaid
flowchart LR
N[Drop new monthly file in Raw_Data/Sales] --> R[Data > Refresh All: Power Query re-runs ETL]
R --> M[Data Model + workbook tables update]
M --> C[Calc sheets recalculate: SUMIFS engine]
C --> D[Dashboard, scorecard, forecast, scenarios]
C --> P[Reports sheet: choose Monthly / Quarterly / Annual]
P --> E[Auto-generated narrative -> PDF / email]
```
![Automated report](Screenshots/03_Automated_Report.png)

### 7.8 Updated Internship Roadmap (Tasks 1-6)
```mermaid
flowchart LR
T1[Task 1: Excel basics, cleaning, pivots, dashboards - done] --> T2[Task 2: Advanced Excel, Power Query, Power Pivot, financial modelling, forecasting - THIS PROJECT]
T2 --> T3[Task 3: SQL fundamentals] --> T4[Task 4: Advanced SQL, views, procedures] --> T5[Task 5: Power BI / Tableau] --> T6[Task 6: Enterprise capstone]
```

## 8. How to complete the Excel-only objects (about 40 minutes)
1. **Power Query** - follow `Documentation/ETL_Guide.md` (create the `SourceFolder` parameter, paste the queries, load to the Data Model).
2. **Power Pivot** - follow `Power_Pivot/Data_Model_Guide.md` (9 relationships, Date table, DAX measures).
3. **Slicers / timeline / PivotChart** - PivotTable from the Data Model; Insert Slicer (Region, Category, Year) and Timeline (Dim_Date); Report Connections.
4. **Goal Seek / Scenario Manager / Data Table / Forecast Sheet** - steps are on `Start_Here` (the workbook already contains formula-based equivalents).

## 9. Limitations
Synthetic data; budgets are modelled; targets, fixed/variable cost shares and scenario levers are assumptions; 24 months of history limits forecast reliability; the dynamic-array functions in `Functions_Lab` are Excel 365/2021 features; the Data Model, queries and slicers are built in Excel.
