# Retail Sales & Business Performance Analysis

**Author:** Shahina Muthukumar  
**Focus:** Business Intelligence, retail analytics and data-driven decision support  
**Tools:** SQL (SQLite), Excel and Power BI (planned)

## Project overview

This portfolio project analyses a sample retail transactions dataset to understand sales performance, profitability, product mix, customer segments, regional results and shipping-mode performance.

The aim is to turn order-line data into clear business questions and reproducible analysis. The dataset is a practice/sample dataset; it does not represent a real employer or client.

## Business questions

1. What are the overall sales, profit, order and customer totals?
2. Which product categories and sub-categories contribute most to sales and profit?
3. Which sub-categories generate negative profit and warrant further review?
4. How do sales and profit vary across regions and customer segments?
5. How do shipping modes compare by sales, profit and order count?
6. Which customers and products contribute the most sales?
7. How are discount levels associated with profitability?
8. Are key fields missing in the source data?

## Repository contents

```text
retail-sales-analysis/
├── README.md
├── Superstore_Sales.csv
└── sql/
    └── 01_sales_analysis.sql
```

## Dataset

The source file is `Superstore_Sales.csv`. The CSV headers used by the SQL script are:

- Order details: `Row ID`, `Order ID`, `Order Date`, `Ship Date`, `Ship Mode`
- Customer: `Customer ID`, `Customer Name`, `Segment`
- Geography: `Country/Region`, `City`, `State/Province`, `Postal Code`, `Region`
- Product: `Product ID`, `Category`, `Sub-Category`, `Product Name`
- Measures: `Sales`, `Quantity`, `Discount`, `Profit`

The file currently in this repository is the dataset used for this analysis. Results from other Superstore projects should not be assumed to apply to this file.

## Run the SQL analysis on macOS

The SQL script uses SQLite syntax and the actual column names in the CSV.

1. Install [DB Browser for SQLite](https://sqlitebrowser.org/).
2. Open DB Browser and create a new database, for example `retail_sales.db`.
3. Choose **File → Import → Table from CSV file**.
4. Select `Superstore_Sales.csv`.
5. Set the table name to `superstore_sales` and ensure the option to use the first row as column names is enabled.
6. Open the **Execute SQL** tab.
7. Open or paste the queries from `sql/01_sales_analysis.sql` and run them.

Check that numeric fields such as Sales, Quantity, Discount and Profit were imported as numeric values. If any field imported as text, correct its type or cast it during analysis.

## Analysis files

### SQL exploration and business analysis

[`sql/01_sales_analysis.sql`](sql/01_sales_analysis.sql) contains queries for:

- Dataset size, distinct orders and customers
- Executive sales and profit KPIs
- Category and sub-category performance
- Loss-making sub-categories
- Regional and segment performance
- Shipping-mode comparison
- Top customers and products
- Discount-level analysis
- Basic missing-value checks

## Current project status

- [x] Sample dataset uploaded
- [x] Initial SQLite analysis queries added
- [ ] Execute queries and validate outputs
- [ ] Document findings supported by the query results
- [ ] Build and validate a Power BI report
- [ ] Add screenshots of the completed report
- [ ] Add dashboard measures and modelling documentation

This repository is an in-progress portfolio project. The SQL file has been committed but its results have **not yet been validated**. No Power BI report is being presented as completed at this stage.

## Reference and attribution

The dashboard layout and business-question approach are informed by reviewing [toniker10/superstore-powerbi-dashboard](https://github.com/toniker10/superstore-powerbi-dashboard). That repository is the original author's work. This repository does not claim the original author's PBIX, screenshots, calculations or analysis as Shahina's work. Any future reuse of third-party files or assets will retain the relevant licence and attribution.

## Next steps

The next stage is to run the SQL queries against the uploaded CSV, interpret the actual outputs, and then develop an independently customised dashboard based on those validated findings.
