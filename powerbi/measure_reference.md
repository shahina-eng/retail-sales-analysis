# Power BI Measures and Report Plan

Import the validated CSV into Power BI and name the table `Superstore_Sales`. Confirm that Sales, Profit, Quantity and Discount are numeric and Order Date / Ship Date are dates before creating measures.

## Suggested DAX measures

```DAX
Total Sales =
SUM ( 'Superstore_Sales'[Sales] )

Total Profit =
SUM ( 'Superstore_Sales'[Profit] )

Total Orders =
DISTINCTCOUNT ( 'Superstore_Sales'[Order ID] )

Total Customers =
DISTINCTCOUNT ( 'Superstore_Sales'[Customer ID] )

Units Sold =
SUM ( 'Superstore_Sales'[Quantity] )

Profit Margin % =
DIVIDE ( [Total Profit], [Total Sales], 0 )

Average Order Value =
DIVIDE ( [Total Sales], [Total Orders], 0 )

Average Discount =
AVERAGE ( 'Superstore_Sales'[Discount] )
```

## Proposed report pages

1. **Executive Overview:** Total Sales, Total Profit, Total Orders, Profit Margin %, monthly sales and profit trend.
2. **Product Performance:** Category and sub-category sales, profit and margin; identify loss-making sub-categories.
3. **Customer and Region:** Sales and profit by segment and region; top customers.
4. **Shipping and Discounts:** Sales and profit by Ship Mode; descriptive comparison of discount levels and profitability.

These are proposed measures and a report specification. They are not evidence that a Power BI report has already been built or tested.
