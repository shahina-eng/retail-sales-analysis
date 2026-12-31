# Retail Sales & Business Performance Analysis

**Author:** Shahina Muthukumar  
**Project type:** Independent portfolio project using a sample dataset  
**Tools:** CSV, SQL (SQLite), Power BI (Power Query, DAX and report visuals), HTML, CSS and JavaScript

## Live interactive preview

**Dashboard preview URL:** [https://shahina-eng.github.io/retail-sales-analysis/](https://shahina-eng.github.io/retail-sales-analysis/)

**Publishing status:** The interactive browser dashboard is published through GitHub Pages and available at the preview URL above.

The browser dashboard reads `Superstore_Sales.csv` from this repository and provides region and category filters, headline KPIs, category and region comparisons, monthly sales bars, and a list of loss-making sub-categories. It is a lightweight HTML/CSS/JavaScript preview, not a Power BI report.

The published page is a browser-based companion to the Power BI report. It is independently implemented and does not run Power BI visuals.

## Project overview

This project explores a sample retail transactions dataset to understand sales, profit, product mix, customer segments, regional performance and shipping modes. It translates transaction-level data into business questions and decision-support views.

The dataset is a practice/sample dataset; it is not confidential employer or client data. This is an independent portfolio exercise and is not presented as work completed for a previous employer.

## Dataset profile and validated findings

The figures below were calculated directly from the CSV currently stored in this repository. They are specific to this file; figures from other Superstore examples may differ.

| Metric | Result |
|---|---:|
| Transaction rows | 10,194 |
| Distinct orders | 5,111 |
| Distinct customers | 804 |
| Date range in source file | 3 Jan 2023 – 30 Dec 2026 |
| Units sold | 38,654 |
| Total sales | $2,326,534.35 |
| Total profit | $292,296.81 |
| Average row-level discount | 15.54% |
| Overall profit margin | 12.56% |

**Date note:** The source file includes records dated 30 December 2026, one day after the validation date of 29 December 2026. Treat this as a sample dataset date, not a statement about real-world current trading.

### Category performance

| Category | Sales | Profit | Profit margin |
|---|---:|---:|---:|
| Technology | $839,893.28 | $146,543.38 | 17.45% |
| Furniture | $754,747.76 | $19,730.00 | 2.61% |
| Office Supplies | $731,893.31 | $126,023.44 | 17.22% |

Technology has the highest sales and profit. Furniture has meaningful sales but a much lower profit margin than the other categories.

### Regional performance

| Region | Sales | Profit | Profit margin |
|---|---:|---:|---:|
| West | $739,813.61 | $110,798.82 | 14.98% |
| East | $691,828.17 | $94,883.26 | 13.71% |
| Central | $503,170.67 | $39,865.31 | 7.92% |
| South | $391,721.91 | $46,749.43 | 11.93% |

West leads on sales and profit. Central has the lowest regional profit margin and is a candidate for deeper product-mix and discount review.

### Sub-categories with negative profit

| Sub-category | Sales | Profit | Profit margin |
|---|---:|---:|---:|
| Tables | $208,020.18 | -$17,753.21 | -8.53% |
| Bookcases | $115,361.20 | -$3,632.07 | -3.15% |
| Supplies | $46,725.50 | -$1,171.39 | -2.51% |

Tables is the largest loss contributor among these sub-categories. Further analysis should investigate individual products, selling prices and discounts before recommending changes.

### Other observations

- Consumer is the largest customer segment by sales at $1,170,659.79.
- Standard Class contributes $1,378,840.55 in sales (approximately 59.27% of total sales).
- The average discount is the simple average across transaction lines; it is not weighted by sales.

These comparisons are descriptive. They do not establish that discount levels or shipping mode cause changes in profitability.

## Business questions

1. What are the overall sales, profit, order and customer totals?
2. Which categories and sub-categories contribute most to sales and profit?
3. Which sub-categories record negative profit?
4. How do sales and profit vary across regions and customer segments?
5. How do shipping modes compare by sales, profit and order count?
6. Which customers and products contribute the most sales?
7. How are discount levels associated with profitability?
8. Are key fields missing in the source data?

## Repository contents

```text
retail-sales-analysis/
├── .github/
│   └── workflows/
│       └── validate-sql.yml
├── documentation/
│   └── validated_findings.md
├── powerbi/
│   ├── Power_Query_M.pq
│   ├── measure_reference.md
│   ├── measures.dax
│   ├── report_build_guide.md
│   └── superstoresdashboard.pbix
├── scripts/
│   └── validate_sql.py
├── sql/
│   ├── 01_sales_analysis.sql
│   └── 02_monthly_trends.sql
├── README.md
├── Superstore_Sales.csv
└── index.html
```

## Run the SQL analysis on macOS

The SQL scripts use SQLite syntax and the actual column names in the CSV.

1. Install [DB Browser for SQLite](https://sqlitebrowser.org/).
2. Create a new database, for example `retail_sales.db`.
3. Choose **File → Import → Table from CSV file**.
4. Select `Superstore_Sales.csv`.
5. Name the table `superstore_sales` and ensure the first row is used as column names.
6. Open the **Execute SQL** tab and run `sql/01_sales_analysis.sql`.
7. Run `sql/02_monthly_trends.sql` for the monthly trend.

The source date format is day/month/two-digit-year (for example, `03/01/23`). The monthly query explicitly converts this format before grouping. Confirm that numeric fields are imported as numeric values.

## Interactive browser dashboard

[`index.html`](index.html) is an independently implemented browser dashboard. It loads the CSV in this repository and provides interactive region and category filters, KPI cards, category and regional comparisons, a monthly sales trend, and a loss-making sub-category table.

**Live dashboard:** [Open the interactive Retail Sales dashboard](https://shahina-eng.github.io/retail-sales-analysis/)

This browser dashboard is separate from the Power BI report. Both are portfolio outputs based on retail sales analysis, but their data versions should be reconciled before comparing their totals.

[`documentation/validated_findings.md`](documentation/validated_findings.md) contains the dataset-specific baseline findings. The SQL analysis is in [`sql/01_sales_analysis.sql`](sql/01_sales_analysis.sql) and the monthly trend query is in [`sql/02_monthly_trends.sql`](sql/02_monthly_trends.sql).

## Power BI report

The repository includes the Power BI report file [`superstoresdashboard.pbix`](powerbi/superstoresdashboard.pbix), together with the supporting Power Query, DAX and report-guide files. The PBIX has four report pages and includes a `SuperstoreData` table and a `Calendar` table.

- [Download the Power BI report (.pbix)](powerbi/superstoresdashboard.pbix)
- [Power Query transformations](powerbi/Power_Query_M.pq)
- [DAX measures](powerbi/measures.dax)
- [Measure reference](powerbi/measure_reference.md)
- [Report build guide](powerbi/report_build_guide.md)

**Data validation note:** The PBIX currently displays a date axis that appears to cover 2014–2017, and its visible KPI totals differ from the CSV baseline documented above. The report's source data and measures still need to be checked and aligned with `Superstore_Sales.csv`. Until that work is complete, do not treat the PBIX figures as validated results for the repository CSV. The PBIX in GitHub is a manually uploaded snapshot; it does not automatically synchronise with Power BI Service.

## Validation and project status

- [x] Sample CSV uploaded to GitHub
- [x] CSV parsed and baseline metrics independently calculated
- [x] SQL analysis scripts committed
- [x] Automated SQLite validation script and GitHub Actions workflow committed
- [x] GitHub Actions SQLite validation completed successfully
- [x] Findings documented from the current CSV
- [x] Interactive browser dashboard added
- [x] Dashboard linked from the personal portfolio website
- [x] Run both SQL scripts in GitHub Actions using SQLite and verify baseline figures
- [x] Enable GitHub Pages and publish the interactive browser dashboard
- [x] Upload the Power BI PBIX report and supporting Power Query/DAX files to GitHub
- [ ] Reconcile the PBIX data source with `Superstore_Sales.csv`
- [ ] Validate the PBIX measures and Calendar relationship against the CSV baseline
- [ ] Add genuine screenshots of the completed Power BI report

The CSV baseline values in this README and in `documentation/validated_findings.md` were computed from the uploaded file. Both SQL scripts have now been executed successfully by the repository's GitHub Actions validation workflow, using an in-memory SQLite database. The workflow also checked the row count, distinct orders, distinct customers, total sales and total profit against the documented baseline.

## Reference and attribution

The project's selection of business questions and dashboard structure was informed by reviewing [toniker10/superstore-powerbi-dashboard](https://github.com/toniker10/superstore-powerbi-dashboard). That repository belongs to its original author. This repository does not contain or claim the original author's PBIX file, screenshots or written analysis. The browser dashboard here is a separate implementation based on the CSV in this repository. Any future reuse of third-party code or assets will retain the applicable licence and attribution.

## Next steps

Verify that the PBIX uses the same `Superstore_Sales.csv` file as the SQL and browser analysis, validate its DAX measures and date relationship, then add report screenshots and a concise summary of Power BI insights.
