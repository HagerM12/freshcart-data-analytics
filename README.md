# FreshCart — Grocery Sales & Profitability Analysis

**Project 1 | Data Analytics Portfolio**  
**Author:** Hajer Mohammed Babiker  
**Tools:** Microsoft Excel, SQL/MySQL, Python, pandas, NumPy, Matplotlib, Jupyter/Google Colab

## Business Problem

FreshCart is a fictional online grocery retailer. The project investigates how orders are performing, which products and categories generate the strongest financial results, and where delivery cancellations may be hurting operations.

The analysis answers:

- How many orders were delivered, cancelled, or returned?
- How much revenue and profit did the business generate?
- Which month and category performed best?
- Which products produced the highest delivered revenue?
- Which city has the highest cancellation rate and the largest cancellation volume?
- How are customers distributed across payment methods?

## Executive Summary

| KPI | Result |
|---|---:|
| Original order records | 2,657 |
| Final cleaned order records | 2,577 |
| Delivered orders | 2,260 |
| Cancelled orders | 239 |
| Returned orders | 78 |
| Delivery rate | 87.70% |
| Cancellation rate | 9.27% |
| Delivered revenue | INR 809,220.15 |
| Delivered profit | INR 103,087.15 |
| Overall margin | 12.74% |
| Average delivered order value | INR 358.06 |

Revenue and profit are recognized only for delivered orders.

### Key Findings

- **November generated the highest revenue** (INR 90,820.20), but August generated the highest profit (INR 12,416.00).
- **Staples produced approximately 41.4% of revenue** but had the lowest category margin at 3.92%.
- **Fruits & Vegetables generated the highest total profit** despite not having the highest margin.
- **Kolkata had the highest cancellation rate at 21.05%**, more than twice the overall rate.
- **Bengaluru had the largest cancellation volume with 57 cancelled orders**.
- **UPI was the most common payment method**, representing 61.51% of cleaned orders.
- **Basmati rice 5 kg** was the highest-revenue product, followed by **Atta 10 kg**.

## Skills Demonstrated

- Data cleaning and data quality validation
- Data transformation and feature calculation
- Excel Power Query, formulas, and PivotTables
- SQL table design, joins, aggregations, filtering, and `CASE WHEN`
- Python with pandas and NumPy
- Data visualization with Matplotlib
- KPI definition and business reporting
- Cross-tool validation of analytical results
- Translation of findings into operational recommendations

## Repository Guide

### 1. Raw data and project inputs

Location: [`01_Raw_Data_And_Files`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/01_Raw_Data_And_Files)

| File | Purpose |
|---|---|
| [`p1_freshcart_orders_raw.csv`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/01_Raw_Data_And_Files/p1_freshcart_orders_raw.csv) | Source dataset containing 2,657 grocery orders and 12 original fields. |
| [`p1_products.csv`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/01_Raw_Data_And_Files/p1_products.csv) | Product master containing 36 products, categories, and unit costs. |
| [`p1_schema.sql`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/01_Raw_Data_And_Files/p1_schema.sql) | Creates the MySQL/SQLite-compatible `orders` and `products` tables. |
| [`p1_starter.ipynb`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/01_Raw_Data_And_Files/p1_starter.ipynb) | Starter Python notebook used to guide the cleaning and analysis process. |
| [`LogicByte_Batch011_Project1_FreshCart_Instructions.pdf`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/01_Raw_Data_And_Files/LogicByte_Batch011_Project1_FreshCart_Instructions.pdf) | Original project brief and task requirements. |

### 2. Cleaned and analysis-ready data

Location: [`02_Cleaned_Data`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/02_Cleaned_Data)

| File | Purpose |
|---|---|
| [`p1_freshcart_orders_cleaned.csv`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/02_Cleaned_Data/p1_freshcart_orders_cleaned.csv) | 2,577 cleaned order records with standardized fields and no duplicate order IDs. |
| [`p1_freshcart_orders_analysis.csv`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/02_Cleaned_Data/p1_freshcart_orders_analysis.csv) | Cleaned orders plus cost price, revenue, profit, margin percentage, and month. |
| [`FreshCart_Working.xlsx`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/02_Cleaned_Data/FreshCart_Working.xlsx) | Excel audit, cleaning, formulas, PivotTables, and KPI analysis. |

### 3. Python analysis

Location: [`03_Python_Analysis`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/03_Python_Analysis)

| File | Purpose |
|---|---|
| [`FreshCart_Python.ipynb`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/03_Python_Analysis/FreshCart_Python.ipynb) | Main Python notebook for cleaning, validation, calculations, aggregation, and visualization. |
| [`01_monthly_trend.png`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/03_Python_Analysis/Python_Analysis_Results/01_monthly_trend.png) | Line chart comparing monthly revenue and profit. |
| [`02_category_margin.png`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/03_Python_Analysis/Python_Analysis_Results/02_category_margin.png) | Horizontal bar chart comparing category profit margins. |
| [`03_city_cancellation.png`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/03_Python_Analysis/Python_Analysis_Results/03_city_cancellation.png) | Horizontal bar chart comparing cancellation rates by city. |
| [`freshcart_orders_clean.csv`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/03_Python_Analysis/Python_Analysis_Results/freshcart_orders_clean.csv) | Python-exported cleaned order dataset. |
| [`freshcart_orders_analysis.csv`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/03_Python_Analysis/Python_Analysis_Results/freshcart_orders_analysis.csv) | Python-exported analysis dataset with calculated metrics. |

### 4. SQL analysis

Location: [`04_SQL_Analysis`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/04_SQL_Analysis)

| File | Purpose |
|---|---|
| [`FreshCart_Database_Setup.sql`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/04_SQL_Analysis/FreshCart_Database_Setup.sql) | Creates and selects the `freshcart` MySQL database. |
| [`FreshCart_SQL_Analysis.sql`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/04_SQL_Analysis/FreshCart_SQL_Analysis.sql) | Contains the six business analysis queries. |

The SQL output folder contains:

- `Q01_Order_Status.csv` — delivered, cancelled, and returned order counts
- `Q02_Monthly_Performance.csv` — revenue and profit by month
- `Q03_Category_Performance.csv` — revenue and profit by category
- `Q04_City_Cancellation.csv` — cancelled order counts and cancellation rates by city
- `Q05_Top10_Products.csv` — ten products with the highest revenue
- `Q06_Payment_Distribution.csv` — order counts and percentages for each payment mode

### 5. Final report

[`FreshCart_Report.docx`](FreshCart/Batch011_HajerMohammedBabiker_Project01_FreshCart/FreshCart_Report.docx) presents the project methodology, cleaning decisions, findings, limitations, recommendations, and validation results.

## Analysis Method

### 1. Audit the source data

The raw 2,657-order dataset was checked for duplicate rows, duplicate order IDs, missing quantities and discounts, inconsistent date formats, and inconsistent city, category, and payment labels.

### 2. Clean and standardize

- Removed 57 exact duplicate rows
- Removed 23 records with missing quantities
- Treated missing discounts as zero
- Standardized three date formats
- Normalized city, category, and payment-mode labels
- Removed currency symbols and formatting from unit prices
- Converted quantity and discount fields to numeric types
- Left joined product cost data using product name
- Validated that no duplicate order IDs or unmatched product costs remained

### 3. Calculate business metrics

| Metric | Calculation |
|---|---|
| Revenue | `quantity × unit_price × (1 − discount_pct / 100)` |
| Profit | `revenue − quantity × cost_price` |
| Profit margin | `total_profit / total_revenue × 100` |
| Cancellation rate | `cancelled_orders / total_orders × 100` |
| Average order value | `delivered_revenue / delivered_orders` |

Only delivered orders contribute to revenue and profit. Cancelled and returned orders are assigned zero revenue and profit.

### 4. Analyze and visualize

Excel, SQL, and Python were used independently to produce comparable KPIs. This cross-tool validation confirmed that order counts, revenue, and profit totals agree.

## How to Reproduce the Analysis

### SQL

1. Use MySQL 8 or a compatible SQL environment.
2. Run `FreshCart_Database_Setup.sql`.
3. Run `p1_schema.sql` to create `orders` and `products`.
4. Import `p1_products.csv` into `freshcart.products`.
5. Import `p1_freshcart_orders_cleaned.csv` into `freshcart.orders`.
6. Run `FreshCart_SQL_Analysis.sql`.

### Python

Recommended environment:

- Python 3
- pandas
- NumPy
- Matplotlib
- Jupyter Notebook or Google Colab

```bash
pip install pandas numpy matplotlib jupyter
jupyter notebook
```

Open `03_Python_Analysis/FreshCart_Python.ipynb`, run the cells from top to bottom, and upload the raw CSV if running in Google Colab.

### Excel

Open `02_Cleaned_Data/FreshCart_Working.xlsx` to review the source audit, cleaned data, formulas, PivotTables, and summary dashboard.

## Business Recommendations

- **Review Staples pricing and supplier costs:** Staples contributes substantial revenue but has the lowest margin.
- **Investigate Kolkata cancellations:** Collect cancellation reasons and review inventory availability and fulfillment processes.
- **Monitor Bengaluru cancellation volume:** Its 57 cancelled orders are the highest in the dataset even though its rate is not the highest.
- **Evaluate promotions using margin, not only sales:** November's high revenue did not convert to the highest profit.
- **Improve upstream data quality:** Use required quantity fields, unique order IDs, controlled labels, and consistent date formats.

## Limitations

- The dataset represents a fictional business and covers one year.
- Missing discounts were assumed to be zero.
- The analysis does not include cancellation reasons, inventory availability, or delivery delays.
- Profit is a gross product-profit estimate and excludes salaries, transport, storage, marketing, and other operating expenses.

## Portfolio Value

This project demonstrates an end-to-end analytical workflow: from inconsistent source data to validated datasets, SQL and Python analysis, Excel reporting, visualizations, and actionable business recommendations. It shows the ability to compare tools, verify results, communicate findings clearly, and distinguish profitable sales from operational risk.
