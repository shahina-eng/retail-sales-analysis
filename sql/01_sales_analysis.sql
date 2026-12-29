-- ============================================================
-- RETAIL SALES & BUSINESS PERFORMANCE ANALYSIS
-- Project: shahina-eng/retail-sales-analysis
-- Database: SQLite
--
-- Import Superstore_Sales.csv into SQLite as:
--     superstore_sales
-- Ensure "First row contains column names" is enabled.
--
-- These queries use the actual column headings in the uploaded CSV.
-- ============================================================

-- 1. Dataset overview: transaction rows, unique orders and customers.
SELECT
    COUNT(*) AS order_line_count,
    COUNT(DISTINCT "Order ID") AS unique_order_count,
    COUNT(DISTINCT "Customer ID") AS unique_customer_count
FROM superstore_sales;

-- 2. Executive KPIs: sales, profit, units, average discount and margin.
SELECT
    ROUND(SUM(CAST("Sales" AS REAL)), 2) AS total_sales,
    ROUND(SUM(CAST("Profit" AS REAL)), 2) AS total_profit,
    SUM(CAST("Quantity" AS INTEGER)) AS units_sold,
    ROUND(AVG(CAST("Discount" AS REAL)), 4) AS average_discount,
    ROUND(
        100.0 * SUM(CAST("Profit" AS REAL))
        / NULLIF(SUM(CAST("Sales" AS REAL)), 0),
        2
    ) AS profit_margin_pct
FROM superstore_sales;

-- 3. Sales and profitability by product category.
SELECT
    "Category",
    ROUND(SUM(CAST("Sales" AS REAL)), 2) AS total_sales,
    ROUND(SUM(CAST("Profit" AS REAL)), 2) AS total_profit,
    ROUND(
        100.0 * SUM(CAST("Profit" AS REAL))
        / NULLIF(SUM(CAST("Sales" AS REAL)), 0),
        2
    ) AS profit_margin_pct
FROM superstore_sales
GROUP BY "Category"
ORDER BY total_sales DESC;

-- 4. Product sub-categories with the highest sales.
SELECT
    "Category",
    "Sub-Category",
    ROUND(SUM(CAST("Sales" AS REAL)), 2) AS total_sales,
    ROUND(SUM(CAST("Profit" AS REAL)), 2) AS total_profit
FROM superstore_sales
GROUP BY "Category", "Sub-Category"
ORDER BY total_sales DESC;

-- 5. Loss-making sub-categories to investigate.
SELECT
    "Category",
    "Sub-Category",
    ROUND(SUM(CAST("Sales" AS REAL)), 2) AS total_sales,
    ROUND(SUM(CAST("Profit" AS REAL)), 2) AS total_profit
FROM superstore_sales
GROUP BY "Category", "Sub-Category"
HAVING SUM(CAST("Profit" AS REAL)) < 0
ORDER BY total_profit ASC;

-- 6. Sales and profit by region.
SELECT
    "Region",
    ROUND(SUM(CAST("Sales" AS REAL)), 2) AS total_sales,
    ROUND(SUM(CAST("Profit" AS REAL)), 2) AS total_profit
FROM superstore_sales
GROUP BY "Region"
ORDER BY total_sales DESC;

-- 7. Sales and profit by customer segment.
SELECT
    "Segment",
    ROUND(SUM(CAST("Sales" AS REAL)), 2) AS total_sales,
    ROUND(SUM(CAST("Profit" AS REAL)), 2) AS total_profit,
    COUNT(DISTINCT "Order ID") AS unique_orders
FROM superstore_sales
GROUP BY "Segment"
ORDER BY total_sales DESC;

-- 8. Shipping-mode performance.
SELECT
    "Ship Mode",
    COUNT(DISTINCT "Order ID") AS unique_orders,
    ROUND(SUM(CAST("Sales" AS REAL)), 2) AS total_sales,
    ROUND(SUM(CAST("Profit" AS REAL)), 2) AS total_profit
FROM superstore_sales
GROUP BY "Ship Mode"
ORDER BY total_sales DESC;

-- 9. Top 10 customers by sales value.
SELECT
    "Customer ID",
    "Customer Name",
    ROUND(SUM(CAST("Sales" AS REAL)), 2) AS total_sales,
    ROUND(SUM(CAST("Profit" AS REAL)), 2) AS total_profit
FROM superstore_sales
GROUP BY "Customer ID", "Customer Name"
ORDER BY total_sales DESC
LIMIT 10;

-- 10. Top 10 products by sales value.
SELECT
    "Product ID",
    "Product Name",
    ROUND(SUM(CAST("Sales" AS REAL)), 2) AS total_sales,
    ROUND(SUM(CAST("Profit" AS REAL)), 2) AS total_profit
FROM superstore_sales
GROUP BY "Product ID", "Product Name"
ORDER BY total_sales DESC
LIMIT 10;

-- 11. Discount levels and profitability.
-- This is descriptive analysis, not proof that discounts cause losses.
SELECT
    ROUND(CAST("Discount" AS REAL), 2) AS discount_rate,
    COUNT(*) AS order_lines,
    ROUND(SUM(CAST("Sales" AS REAL)), 2) AS total_sales,
    ROUND(SUM(CAST("Profit" AS REAL)), 2) AS total_profit
FROM superstore_sales
GROUP BY ROUND(CAST("Discount" AS REAL), 2)
ORDER BY discount_rate;

-- 12. Data-quality checks: missing values in key fields.
SELECT
    SUM(CASE WHEN "Order ID" IS NULL OR TRIM("Order ID") = '' THEN 1 ELSE 0 END)
        AS missing_order_id,
    SUM(CASE WHEN "Order Date" IS NULL OR TRIM("Order Date") = '' THEN 1 ELSE 0 END)
        AS missing_order_date,
    SUM(CASE WHEN "Product ID" IS NULL OR TRIM("Product ID") = '' THEN 1 ELSE 0 END)
        AS missing_product_id,
    SUM(CASE WHEN "Sales" IS NULL OR TRIM(CAST("Sales" AS TEXT)) = '' THEN 1 ELSE 0 END)
        AS missing_sales,
    SUM(CASE WHEN "Profit" IS NULL OR TRIM(CAST("Profit" AS TEXT)) = '' THEN 1 ELSE 0 END)
        AS missing_profit
FROM superstore_sales;
