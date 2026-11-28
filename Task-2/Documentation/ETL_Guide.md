# Power Query ETL Guide (about 20 minutes)

All scripts are in `Power_Query/*.pq` and in the workbook sheet `PQ_Scripts`.

## 1. Prepare
1. Copy the `Raw_Data` folder to a fixed location, e.g. `C:\Enterprise-Sales-Analytics\Raw_Data\`.
2. Excel: **Data > Get Data > Launch Power Query Editor**.

## 2. Create the parameter
Home > Manage Parameters > New Parameter: Name `SourceFolder`, Type Text, Current Value = your path **ending with a backslash**.

## 3. Create the queries (in this order)
For each file: Home > New Source > Other Sources > **Blank Query** > Home > **Advanced Editor** > replace the text with the script > Done > rename the query to the file name (without `.pq`).

| Order | Query | What it demonstrates |
|---|---|---|
| 1 | `q_Branches` | Split Column (`B01 - New York` -> ID + City) |
| 2 | `q_Products` | Trim, Proper case, data types |
| 3 | `q_Customers` | Replace values, remove duplicates |
| 4 | `q_Sales_Raw` | **Importing multiple files** and **Append** (folder combine by column name). Single-file option: use `q_Sales_Raw_FromWorkbook` (reads the `Raw_Sales` table in the workbook) instead |
| 5 | `q_Sales` | Cleaning: trim, replace, text mapping, two date formats, **remove errors**, filter rows, de-duplicate |
| 6 | `q_SalesEnriched` | **Merge Queries**, **custom columns** |
| 7 | `q_Finance_Actuals` | **Unpivot** Jan-Dec columns |
| 8 | `q_Budget` | Unpivot |
| 9 | `q_Finance` | Group By, **Append**, Merge |
| 10 | `q_Inventory` | Types, remove nulls |

## 4. Load
- Set `q_Sales_Raw`, `q_Sales`, `q_Finance_Actuals`, `q_Budget` to **Only Create Connection**.
- Load `q_Branches`, `q_Products`, `q_Customers`, `q_SalesEnriched`, `q_Finance`, `q_Inventory` with **Close & Load To... > Only Create Connection + Add this data to the Data Model**.

## 5. Check
Row counts should match `ETL_Log`: `q_Sales` = **14,134** rows; `q_Finance` = **2,304**; `q_Inventory` = 2,880.

## 6. Refresh
Drop a new `Sales_YYYY-MM.csv` into `Raw_Data/Sales` and press **Data > Refresh All**. Everything downstream updates.

## Troubleshooting
- "Expression.Error: file not found" -> check `SourceFolder` ends with `\`.
- Date errors -> the script handles `yyyy-MM-dd` and `dd/MM/yyyy`; add another format with a further `otherwise try ...`.
