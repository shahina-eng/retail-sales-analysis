# Validated Dataset Findings

**Dataset:** `Superstore_Sales.csv`  
**Validation date:** 29 December 2026  
**Validation method:** The CSV was parsed and independently aggregated to establish baseline figures. The SQL queries in `sql/01_sales_analysis.sql` are provided to reproduce these results in SQLite; they have not yet been executed in a local SQL engine.

## Dataset profile

| Metric | Result |
|---|---:|
| Transaction rows | 10,194 |
| Distinct orders | 5,111 |
| Distinct customers | 804 |
| Date range | 3 January 2023 – 30 December 2026 |
| Units sold | 38,654 |
| Total sales | $2,326,534.35 |
| Total profit | $292,296.81 |
| Average line-level discount | 15.54% |
| Overall profit margin | 12.56% |

Profit margin is calculated as total profit divided by total sales. Average discount is the arithmetic mean of the Discount field across transaction rows.

## Category performance

| Category | Sales | Profit | Profit margin |
|---|---:|---:|---:|
| Technology | $839,893.28 | $146,543.38 | 17.45% |
| Furniture | $754,747.76 | $19,730.00 | 2.61% |
| Office Supplies | $731,893.31 | $126,023.44 | 17.22% |

**Finding:** Technology leads both sales and profit. Furniture has substantial sales but a much lower profit margin than the other two categories. This makes Furniture a priority for deeper product-level and discount analysis.

## Regional performance

| Region | Sales | Profit | Profit margin |
|---|---:|---:|---:|
| West | $739,813.61 | $110,798.82 | 14.98% |
| East | $691,828.17 | $94,883.26 | 13.71% |
| Central | $503,170.67 | $39,865.31 | 7.92% |
| South | $391,721.91 | $46,749.43 | 11.93% |

**Finding:** West has the highest sales and profit. Central has the lowest regional profit margin and merits investigation into its product mix, discounting and operating costs.

## Product sub-category risks

| Sub-category | Sales | Profit | Profit margin |
|---|---:|---:|---:|
| Tables | $208,020.18 | -$17,753.21 | -8.53% |
| Bookcases | $115,361.20 | -$3,632.07 | -3.15% |
| Supplies | $46,725.50 | -$1,171.39 | -2.51% |

**Finding:** These three sub-categories recorded negative total profit. Tables is the largest loss contributor among them. A follow-up analysis should examine discount levels and individual products before suggesting pricing or assortment changes.

## Customer segment and shipping observations

- Consumer is the largest segment by sales at $1,170,659.79.
- Standard Class contributes $1,378,840.55 in sales, approximately 59.27% of total sales.
- Standard Class profit is $168,161.21, with a 12.20% profit margin.

These are descriptive comparisons. They do not demonstrate that shipping mode or discounting causes a change in profitability.

## Data-quality checks

The validation pass found:

- No blank values in the checked key fields: Order ID, Order Date, Product ID, Sales, Profit, Category and Region.
- No non-numeric values in the checked numeric fields: Sales, Profit, Quantity and Discount.
- No duplicate Row ID values.

These checks do not replace a complete data-quality assessment. Date parsing used the day/month/two-digit-year format visible in the source CSV.

## Suggested business actions

1. Investigate Furniture profitability, starting with Tables and Bookcases.
2. Review Central region product mix and discount patterns.
3. Compare the performance of high-sales products with their profit contribution.
4. Monitor sales and profit together; revenue growth alone is not sufficient to assess performance.

## Limitations and next validation steps

- The source is a sample/practice dataset, not confidential employer data.
- These findings describe the uploaded file and should not be mixed with figures from other Superstore datasets or third-party dashboards.
- Run `sql/01_sales_analysis.sql` and compare the SQLite outputs with the figures above.
- Review date parsing and data types after importing the CSV into SQLite.
- Build the Power BI report only after reproducing and validating the key measures.
