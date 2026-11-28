# Project Notes - Task 2

## Scope and decisions
- **Synthetic data** (seed 2026): 12 branches, 4 regions, 20 products, 400 customers, 24 months. Seasonality (Nov-Dec peak), regional growth differences and budget misses are built in so the analysis has something to find.
- **Why INDEX/MATCH and SUMIFS in the model:** fast, non-volatile and compatible everywhere. XLOOKUP, FILTER, UNIQUE, SORT, SORTBY, SEQUENCE and RANDARRAY are demonstrated in `Functions_Lab` (they need Excel 365/2021). OFFSET, INDIRECT and RANDARRAY are volatile and appear only in the lab.
- **Calculation engine:** `Calc_Monthly` (branch x month, SUMIFS) -> `Calc_Dash` (filter-driven tables) -> every sheet. Named ranges (`sales_Net`, `cm_Rev`, `fin_Actual`, ...) make formulas readable.
- **Filters:** one Year and one Region selector (Dashboard B4, E4) drive the whole workbook through `selYear`, `selRegion` and `critRegion` (wildcard "*" = All).

## Assumptions (editable, blue cells)
- Fixed share of each OpEx line (Break_Even): Salaries 70%, Rent 100%, Marketing 20%, Logistics 10%, Utilities 100%, Other 30%; COGS fully variable.
- KPI targets and amber tolerances (KPI_Scorecard); scenario levers and OpEx growth 4% (What_If); target EBIT margin 12% for the goal-seek solution.
- Duplicate rule: keep the first occurrence of an OrderID. Invalid rule: quantity <= 0 removed. Blank CustomerID -> "UNKNOWN" (shows as blank member in the model).

## Validation performed
- Calc_Monthly, Calc_Dash, KPI, Reports (Q4-2025) and forecast totals reproduced independently in Python (pandas / numpy) - exact match.
- ETL_Log reconciliations: rows loaded = Fact_Sales rows; rows in - invalid - duplicates = rows loaded; Fact_Finance revenue = Calc_Monthly revenue (within $5 rounding).
- Filter test: Year/Region changes flow to every sheet (checked via recalculation).
- Forecast: hold-out test Jul-Dec 2025 (MAPE 3.9% vs 5.7% moving average vs 10.7% seasonal naive).

## Issues found and fixed during the build
- First forecast used a raw linear trend and over-stated 2026 growth (+19%) because seasonality was mistaken for trend; replaced with deseasonalise -> trend -> re-seasonalise (+6.3%).
- Insights executive summary referenced the wrong cell (fixed); formula text displayed in the lab sheet was being parsed as a formula (fixed).

## Known gaps (honest)
- Power Query queries, the Power Pivot model, slicers and timelines are not embedded in the .xlsx; scripts, DAX and guides are provided.
- Excel Goal Seek, Scenario Manager and Data Table dialogs are not embedded; formula-based equivalents and instructions are provided.
- Dynamic-array results in `Functions_Lab` calculate when opened in Excel 365/2021; they are sized to the current data (resize if the data changes).
- Not opened in Microsoft Excel by the author; verified with LibreOffice and Python.
