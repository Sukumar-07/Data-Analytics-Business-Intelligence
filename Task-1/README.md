# Retail Sales & Business Performance Dashboard (Excel)

**Summerix Global – Data Analytics & Business Intelligence Internship – Task 1**

An Excel Business Intelligence project that cleans a raw retail sales dataset, summarises it with formulas and PivotTables, and presents an interactive executive dashboard with insights and recommendations.

## 1. Dataset
- 500 synthetic sample orders for 2025 (practice data – not real company or customer data).
- Columns: Order ID, Order Date, Customer ID, Product, Category, Region, City, Quantity, Unit Price, Discount %, Sales Channel, Customer Segment, Unit Cost.
- Deliberate quality issues for cleaning practice: 1 duplicate Order ID, 1 zero quantity, 1 missing city, 1 product with extra spaces / wrong case, 1 region with extra space.

## 2. Workbook structure
| Sheet | Purpose |
|---|---|
| Start Here | Overview, workflow, deliverable checklist, steps to add slicers/timeline |
| Raw Data | Original 500 records + data-validation rules on every input column |
| Cleaned Data | 498 standardised records, formula-driven (`TRIM`, `PROPER`, `INDEX/MATCH`, `ROUND`, `TEXT`, `CONCAT`) |
| Excluded Records | Audit trail of every removed or standardised row |
| Cleaning Checks | 20 checks (issue detection, cleaned-data verification, totals tie-out) – all PASS |
| Sales Summary | Product, region, month, segment, category, channel tables + SUM / AVERAGE / MAX / MIN statistics |
| Customer Analysis | Customer directory, repeat rate, top-10 customers, monthly customer growth |
| PivotTables | 6 native PivotTables from `CleanedSalesTable` |
| Dashboard | 10 KPI cards, 6 charts, Region / Category / Month dropdown filters |
| Insights | Executive summary, 10 formula-driven insights, management recommendations |
| Data Dictionary | Field definitions and validation rules |
| Dashboard Data | Helper tables that feed the Dashboard |

## 3. Data-cleaning steps
1. Kept `Raw Data` untouched; built `Cleaned Data` with formulas linked to it.
2. Removed the later duplicate Order ID (ORD-0015 reused for a different transaction – to confirm with the data owner).
3. Excluded the zero-quantity order (ORD-0071).
4. Trimmed spaces and standardised capitalisation; mapped product text to the standard product list.
5. Replaced the blank city with "Unknown".
6. Added `Net Sales`, `Profit`, `Profit Margin`, `Order Month`, `Location` and `Month Key` columns.
7. Verified with 20 checks, including reconciliation of every summary table to the cleaned total.

## 4. Key results (current data)
- Net sales **₹13,970,330**, profit **₹2,378,820** (margin **17.0%**) from **498 orders** and **166 customers**.
- **Laptop** is the top product (54.1% of net sales, 11.3% margin). **South** leads on sales and profit.
- **April** is the strongest month (₹1.96M); **February** the weakest (₹0.42M).
- **Computers** make up about 73% of sales but earn the lowest margin (≈12.6%); accessories earn ≈37.8%.
- **Enterprise** is the largest customer segment; **80.1%** of customers are repeat buyers.

## 5. Recommendations
1. Protect the top product and region while testing price and cost improvements to lift margin.
2. Rebalance the category mix toward higher-margin accessories and storage using bundles.
3. Convert one-time customers into repeat buyers with a loyalty or re-order programme.
4. Time promotions and inventory builds to the monthly pattern; confirm with more than one year of data.
5. Keep the validated data-import process (drop-downs, duplicate and quantity checks).

## 6. How to use
Open the `.xlsx` in Microsoft Excel 2021 / Microsoft 365. Use the yellow dropdowns at the top of the **Dashboard** to filter all KPIs and charts. To add slicers and a timeline, follow the steps on the **Start Here** sheet.

## 7. Screenshots
![Dashboard](screenshots/01_dashboard.png)
![PivotTables](screenshots/02_pivottables.png)
![Insights](screenshots/03_insights.png)

## 8. Documentation visuals

### 8.1 Data Analytics Lifecycle
```mermaid
flowchart LR
A[Define question] --> B[Collect data] --> C[Clean & prepare] --> D[Analyse] --> E[Visualise] --> F[Share insights & act]
F -.feedback.-> A
```

### 8.2 Business Intelligence Architecture
```mermaid
flowchart LR
S[Data sources: sales, product, customer, region] --> E[Import / ETL: Excel + Power Query] --> W[Data model: CleanedSalesTable] --> A[Analysis: formulas + PivotTables] --> R[Reporting: dashboard + insights]
```

### 8.3 Excel Interface Overview
```mermaid
flowchart TB
X[Excel window] --> T[Ribbon: Home, Insert, Formulas, Data, View]
X --> F[Formula bar + Name box]
X --> G[Worksheet grid: Tables, formulas]
X --> S[Sheet tabs: Raw, Cleaned, Summary, Dashboard]
X --> P[Panes: PivotTable fields, Slicers]
```

### 8.4 Data Cleaning Workflow
```mermaid
flowchart LR
R[Raw Data] --> D[Remove duplicate IDs] --> Q[Exclude invalid quantities] --> T[Trim & standardise text] --> M[Fill missing values] --> C[Calculated columns] --> V[20 validation checks] --> K[Cleaned Data]
```

### 8.5 Pivot Table Structure
```mermaid
flowchart LR
SRC[CleanedSalesTable] --> F[PivotTable field list]
F --> RW[Rows: Month, Category, Product, Region, Segment]
F --> CL[Columns: Category, Sales Channel]
F --> VL[Values: Sum of Net Sales, Sum of Profit, Count of Orders]
F --> FL[Filters / Slicers / Timeline]
```

### 8.6 KPI Dashboard Layout
```mermaid
flowchart TB
H[Title + Region / Category / Month filters]
H --> K1[KPI row 1: Net Sales, Profit, Orders, Units, Margin]
K1 --> K2[KPI row 2: Avg order, Largest, Smallest, Discount, Share]
K2 --> C1[Charts: Product | Monthly trend]
C1 --> C2[Charts: Region | Category share]
C2 --> C3[Charts: Segment | Customer growth]
```

### 8.7 Business Reporting Workflow
```mermaid
flowchart LR
D[Data refresh] --> Ch[Cleaning checks] --> Su[Summary tables] --> Da[Dashboard] --> I[Insights & recommendations] --> M[Management review] --> D
```

### 8.8 Internship Roadmap (Tasks 1–6)
```mermaid
flowchart LR
T1[Task 1: Excel, data cleaning, pivots, dashboards] --> T2[Task 2: Advanced Excel, Power Query, forecasting] --> T3[Task 3: SQL fundamentals] --> T4[Task 4: Advanced SQL, views, reporting] --> T5[Task 5: Power BI / Tableau] --> T6[Task 6: Enterprise capstone]
```

## 9. Limitations
- Synthetic data; findings illustrate the method, not a real business.
- The dashboard is formula-driven with dropdown filters; native slicers and a timeline must be added in Excel (see Start Here).
