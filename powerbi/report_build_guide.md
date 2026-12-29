# Power BI Desktop report build guide

This guide describes the four-page Power BI report planned for the Superstore sample dataset. The Power Query script and DAX measure definitions are provided in this folder.

## Important platform note

Power BI Desktop is a Windows application. This Mac cannot run the native Desktop authoring app. Use a Windows PC, a Windows virtual machine on the Mac, or a connected Power BI authoring service to create and save the native report. The browser dashboard in the repository is a separate HTML/JavaScript implementation; it is not a PBIX report.

Microsoft's Power BI Project format (PBIP) can store a report as PBIR and the semantic model as TMDL source files. Desktop must still open and validate the project before it is described as a tested Power BI report.

## 1. Create the report

1. Open Power BI Desktop on Windows.
2. Choose **Get data → Blank query**.
3. Open **Advanced Editor**.
4. Replace the query with the contents of `powerbi/Power_Query_M.pq`.
5. Name the query `Superstore_Sales`.
6. Select **Close & Apply**.
7. Check that Sales, Profit and Discount are decimal numbers; Quantity and Row ID are whole numbers; Order Date and Ship Date are dates.
8. Create the DAX measures from `powerbi/measures.dax`.
9. Create the optional Calendar table and relationship described in that file.

## 2. Report pages and visual specification

### Page 1 — Executive Overview

- Four KPI cards: Total Sales, Total Profit, Total Orders and Profit Margin %.
- Line chart: Sales and Profit by Calendar[Year-Month].
- Clustered bar chart: Total Sales by Category.
- Clustered bar chart: Total Profit by Category.
- Slicers: Order Date, Region and Segment.

### Page 2 — Product Performance

- Bar chart: Total Sales by Sub-Category.
- Bar chart: Total Profit by Sub-Category.
- Matrix: Category and Sub-Category with Total Sales, Total Profit and Profit Margin %.
- Conditional formatting on negative profit.
- Slicers: Category and Region.

### Page 3 — Customer and Region

- Bar chart: Total Sales by Region.
- Bar chart: Total Profit by Region.
- Donut chart: Total Sales by Segment.
- Table: Top 10 customers by Total Sales, with Total Profit.
- Slicers: Region and Segment.

### Page 4 — Shipping and Discounts

- Clustered bar chart: Total Sales and Total Profit by Ship Mode.
- Scatter chart: Average Discount against Profit Margin % by Sub-Category.
- Table: Ship Mode, Total Orders, Total Sales, Total Profit and Profit Margin %.
- Slicer: Ship Mode.

Use a consistent theme, clear titles, currency formatting and accessible contrast. Add units and date context to chart titles. Avoid implying that discounts or shipping methods cause profit changes: these visuals show association, not causation.

## 3. Baseline validation targets

Use these figures as a data-integrity check after refresh:

| Metric | Expected |
|---|---:|
| Transaction lines | 10,194 |
| Distinct orders | 5,111 |
| Distinct customers | 804 |
| Total Sales | 2,326,534.35 |
| Total Profit | 292,296.81 |
| Units Sold | 38,654 |
| Profit Margin | 12.56% |

The CSV has a day/month/two-digit-year source date format. The Power Query script parses it as `d/M/yy` using `en-GB` culture. Confirm the min/max order dates and visuals after loading.

## 4. Save and publish the deliverable

1. Save the report as `Retail_Sales_Analysis.pbix`.
2. Save an editable PBIP copy as well if source control is desired.
3. Export screenshots of the four report pages to `powerbi/screenshots/`.
4. Add the PBIX file and screenshots to this GitHub repository, subject to GitHub file-size limits.
5. Update the README only after the Power BI report has been opened and validated in Desktop.

## Current state

The DAX, Power Query and page specifications are prepared. The native PBIX file, actual Power BI visuals, screenshots and Desktop validation are not yet complete.
