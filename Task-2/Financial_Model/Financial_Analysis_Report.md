# Financial Analysis Report - FY2025 (all regions)

*Enterprise Sales Performance & Financial Analytics - Summerix Global Task 2. Synthetic sample data, USD. All figures come from `Enterprise_Sales_Analytics.xlsx` (Dashboard filters: Year 2025, Region All).*

## 1. Headline results
| Metric | FY2025 |
|---|---|
| Net revenue | $2,016,239 (budget $1,976,974, **+2.0%** vs budget) |
| Revenue growth vs FY2024 | **+10.7%** |
| Gross profit / margin | $790,744 / 39.2% |
| Operating expenses | $598,128 (29.7% of revenue) |
| EBIT / margin | **$192,616** / 9.6% (budget EBIT $177,245, +8.7%) |
| Orders / average order value | 7,424 / $271.58 |
| Discount rate | 5.7% |

## 2. Regional performance
| Region | Revenue | Budget | vs Budget | YoY growth | EBIT margin |
|---|---|---|---|---|---|
| Americas | $490,054 | $491,682 | -0.3% | +2.1% | 9.3% |
| Europe | $476,128 | $498,445 | -4.5% | +5.4% | 9.3% |
| Asia Pacific | $788,673 | $731,232 | +7.9% | +24.9% | 10.4% |
| Middle East & Africa | $261,383 | $255,615 | +2.3% | +0.8% | 7.9% |

## 3. Cost analysis (operating expenses, actual vs budget)
| Line | Actual | Budget | Variance (Bud - Act) | Variance % | % of revenue |
|---|---|---|---|---|---|
| Salaries | $254,881 | $249,087 | -$5,794 | -2.3% | 12.6% |
| Rent | $134,464 | $132,242 | -$2,223 | -1.7% | 6.7% |
| Marketing | $97,420 | $93,299 | -$4,120 | -4.4% | 4.8% |
| Logistics | $62,270 | $59,093 | -$3,178 | -5.4% | 3.1% |
| Utilities | $19,196 | $18,855 | -$341 | -1.8% | 1.0% |
| Other | $29,897 | $29,219 | -$678 | -2.3% | 1.5% |

Negative variance = overspend. Revenue and EBIT finished above budget, yet every expense line ran over budget (total overspend about 2.7% of budgeted OpEx), so expense control is the remaining lever.

## 4. Profit analysis by category
| Category | Revenue | Gross profit | Gross margin | Share of revenue |
|---|---|---|---|---|
| Electronics | $1,178,324 | $311,024 | 26.4% | 58.4% |
| Home & Kitchen | $259,063 | $113,448 | 43.8% | 12.8% |
| Fashion | $261,304 | $164,188 | 62.8% | 13.0% |
| Sports & Outdoors | $148,453 | $84,530 | 56.9% | 7.4% |
| Beauty & Care | $169,094 | $117,554 | 69.5% | 8.4% |

## 5. Top 10 products by gross profit
| Rank | Product | Gross profit | Revenue | Margin |
|---|---|---|---|---|
| 1 | Smartphone X | $95,106 | $363,906 | 26.1% |
| 2 | Laptop Pro 15 | $80,273 | $365,393 | 22.0% |
| 3 | Winter Jacket | $50,612 | $82,898 | 61.1% |
| 4 | Wireless Headphones | $48,210 | $111,510 | 43.2% |
| 5 | Skincare Set | $46,456 | $64,166 | 72.4% |
| 6 | Tablet Air | $45,292 | $200,722 | 22.6% |
| 7 | Polarized Sunglasses | $42,432 | $57,672 | 73.6% |
| 8 | Running Sneakers | $42,356 | $73,516 | 57.6% |
| 9 | Smartwatch S | $42,142 | $136,792 | 30.8% |
| 10 | Eau de Parfum | $37,512 | $51,042 | 73.5% |

## 6. Break-even analysis (all regions, FY2025)
Fixed costs $366,757; contribution margin 27.7%; **break-even revenue $1,321,963** vs actual $2,016,239; **margin of safety 34.4%**; break-even volume 8,050 units. Fixed/variable split assumptions are editable on the `Break_Even` sheet.

## 7. Forecast and validation
Method: seasonal index (within-year shape) -> deseasonalise -> linear trend -> re-seasonalise, with a 95% band from the hold-out RMSE.
- FY2026 forecast revenue: **$2,143,562** (+6.3% vs FY2025 $2,016,239); peak month December 2026 at $227,246.
- Hold-out test (train on Jan-2024..Jun-2025, test Jul-Dec 2025): trend x seasonal MAPE **3.9%**, 3-month moving average 5.7%, seasonal naive 10.7%. Best: *Trend x Seasonal (trained on t=1..18)*.
- In-sample MAPE 4.5% (optimistic - the hold-out figure is the honest accuracy).
- A first attempt (raw linear regression on revenue) over-forecast growth (+19%) because the within-year seasonal ramp was mistaken for trend; deseasonalising first fixed it.

## 8. What-if scenarios (FY2026 EBIT)
| Metric | Base | Best | Worst |
|---|---|---|---|
| Revenue | $2,143,562 | $2,340,341 | $1,932,635 |
| Gross Profit | $840,678 | $973,095 | $686,036 |
| OpEx | $622,053 | $609,612 | $653,156 |
| EBIT | $218,625 | $363,482 | $32,880 |
| EBIT Margin % | 10.2% | 15.5% | 1.7% |

Levers: price, volume, COGS inflation, OpEx change (editable). Goal-seek equivalent: required price change for the target EBIT margin is on `What_If!B50`.

## 9. Assumptions and limitations
Synthetic data; budgets are modelled; fixed/variable cost shares, KPI targets and scenario levers are management assumptions; forecasts use only 24 months of history.
