# FreshCart – Data Cleaning and Business Analysis

## Project Overview

FreshCart is a fictional online grocery business. This project focuses on cleaning raw order data and analysing sales performance, profitability, cancellations, product categories, cities, and payment methods.

The objective was to transform raw business data into meaningful insights using Python, Excel, and SQL.

## Tools and Technologies

- **Python:** Pandas, NumPy
- **Data Visualisation:** Matplotlib
- **Spreadsheet Analysis:** Microsoft Excel
- **Database:** MySQL Workbench
- **Environment:** Jupyter Notebook

## Project Workflow

### 1. Data Cleaning Using Python

The original orders dataset contained 2,657 rows.

The following cleaning operations were performed:

- Identified and removed 57 duplicate rows.
- Removed 23 rows with missing quantity values.
- Standardised different date formats.
- Standardised city, category, and payment-mode names.
- Converted price, quantity, and discount columns into numeric formats.
- Replaced blank discount values with 0.
- Combined the orders dataset with the product master to obtain product cost prices.
- Checked for unmatched products; no missing product costs remained.

**Final cleaned dataset: 2,577 rows.**

### 2. Data Preparation and Calculations

An analysis-ready dataset was prepared with additional calculated columns:

- Cost Price
- Revenue
- Profit
- Profit Margin
- Month

Revenue and profit were calculated for delivered orders. Cancelled and returned orders were assigned zero revenue and profit.

### 3. Excel Analysis

An Excel workbook was created with six worksheets:

1. Analysis Ready
2. Cleaned Data
3. KPI Summary
4. Monthly Summary
5. Category Summary
6. City Cancellation Summary

PivotTables and formulas were used to summarise business performance.

### 4. SQL Analysis

MySQL Workbench was used to create the database, import the cleaned datasets, and perform six business queries:

1. Total orders by delivery status.
2. Monthly delivered revenue and profit.
3. Revenue and profit by product category.
4. Cancellation rate by city.
5. Top 10 products by delivered revenue.
6. Payment-mode distribution.

### 5. Data Visualisation

Three charts were created using Matplotlib to understand different aspects of FreshCart's business performance.

#### Chart 1: Monthly Delivered Revenue and Profit

![Monthly Delivered Revenue and Profit](01_monthly_revenue_profit.png)

#### Chart 2: Profit Margin by Product Category

![Profit Margin by Product Category](02_margin_by_category.png)

#### Chart 3: Cancellation Rate by City

![Cancellation Rate by City](03_cancellation_by_city.png)

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Orders | 2,577 |
| Delivered Orders | 2,260 |
| Cancelled Orders | 239 |
| Returned Orders | 78 |
| Total Delivered Revenue | ₹809,220.15 |
| Total Delivered Profit | ₹103,087.15 |
| Overall Profit Margin | 12.74% |

## Key Findings

### Monthly Performance

- November recorded the highest delivered revenue at ₹90,820.20.
- August recorded the highest delivered profit at ₹12,416.00.
- April recorded the lowest delivered revenue at ₹42,583.45.

### Category Performance

- Bakery recorded the highest profit margin at approximately 24.9%.
- Staples recorded the lowest profit margin at approximately 3.9%.
- Staples generated the highest revenue, but its profit margin was comparatively low.

### City Performance

- Kolkata had the highest cancellation rate at 21.05%.
- Hyderabad had the lowest cancellation rate at 7.72%.

## Business Recommendations

1. Investigate the reasons behind the higher cancellation rate in Kolkata.
2. Review the pricing and cost structure of the Staples category to understand its low profit margin.
3. Study monthly sales and profit trends to identify opportunities to improve profitability.

## Project Files

| File | Description |
|---|---|
| `p1_starter.ipynb` | Python notebook containing data cleaning and analysis |
| `freshcart_cleaned_orders.csv` | Cleaned orders dataset |
| `freshcart_analysis_ready.csv` | Analysis-ready dataset with calculated columns |
| `FreshCart_Analysis.xlsx` | Excel workbook containing six worksheets |
| `FreshCart_Analysis_Queries.sql` | Six SQL business analysis queries |
| `p1_schema.sql` | SQL table structure |
| `01_monthly_revenue_profit.png` | Monthly revenue and profit chart |
| `02_margin_by_category.png` | Category profit margin chart |
| `03_cancellation_by_city.png` | City cancellation rate chart |
| `FRESHCART Report.pdf` | Project process report |
| `p1_freshcart_orders_raw.csv` | Original raw orders dataset |
| `p1_products.csv` | Original product master dataset |

## Conclusion

This project provided practical experience in data cleaning, data validation, data transformation, Excel reporting, SQL querying, and data visualisation. It demonstrated how raw business data can be transformed into useful information to support business decision-making.

**Note:** FreshCart is a fictional business used for this analytics project. All findings are based on the supplied project datasets.
