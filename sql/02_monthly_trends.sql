-- MONTHLY SALES AND PROFIT TREND (SQLite)
-- Source date format in this CSV: DD/MM/YY (e.g. 03/01/23).
-- Import Superstore_Sales.csv as table: superstore_sales.

WITH normalized AS (
    SELECT
        date(
            printf(
                '%04d-%02d-%02d',
                2000 + CAST(substr("Order Date", 7, 2) AS INTEGER),
                CAST(substr("Order Date", 4, 2) AS INTEGER),
                CAST(substr("Order Date", 1, 2) AS INTEGER)
            )
        ) AS order_date,
        CAST("Sales" AS REAL) AS sales,
        CAST("Profit" AS REAL) AS profit,
        "Order ID" AS order_id
    FROM superstore_sales
)
SELECT
    strftime('%Y-%m', order_date) AS order_month,
    COUNT(DISTINCT order_id) AS unique_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        100.0 * SUM(profit) / NULLIF(SUM(sales), 0),
        2
    ) AS profit_margin_pct
FROM normalized
WHERE order_date IS NOT NULL
GROUP BY strftime('%Y-%m', order_date)
ORDER BY order_month;
