# Retail Sales Analysis

Exploratory analysis of an 80,000-order retail sales dataset using Python, SQL,
Excel and Power BI: revenue, product categories, regions, customers,
delivery performance and product returns.

> **Data provenance (important):** the dataset is **synthetic**. Customer emails
> use reserved `example.com/org/net` domains and `order_date` spans
> **2022-05-17 to 2241-05-28** (about 365 rows per year for ~220 years). Time
> series across years therefore reflect the generated dates, not a real
> business trend. See [`data/README.md`](data/README.md).

## Overview

The goal is to practise a full analytics workflow - clean the data, answer
business questions with SQL and Python, and communicate results with an Excel
summary and a Power BI dashboard.

## Problem statement

Retail teams need to understand where revenue comes from, which categories are
returned most, and whether delivery speed relates to returns.

## Objectives

- Measure revenue by region, category and month.
- Quantify the return rate overall and by category.
- Check whether delivery time is associated with returns.
- Summarise customer and payment behaviour.
- Present findings honestly given the data is synthetic.

## Business questions

1. Which regions and categories generate the most revenue?
2. What is the overall return rate, and does it differ by category?
3. Is delivery time associated with returns?
4. How is revenue distributed across payment methods and customers?

## Dataset

- `data/raw/retail_sales.csv` - 80,000 rows (one row per order; `order_id` is unique).
- Columns: order and customer identifiers, product/category, region/state,
  quantity, unit price, discount, net revenue, payment method, order date,
  delivery days, returned flag, salesperson id.
- 18,716 distinct customers; 8 categories; 6 payment methods.
- No missing values in the key analytical columns.

## Tools and technologies

Python (pandas, NumPy, Matplotlib, Seaborn, Jupyter), SQL (MySQL 8), Excel, Power BI.

## Data cleaning

- Parsed `order_date` as a date and derived year/month/quarter/day-of-week.
- Mapped `returned` (`Yes`/`No`) to a numeric flag only for correlation analysis.
- No rows were dropped: there are no nulls in the key fields.
- **Caveat:** the date range is unrealistic (up to year 2241); this is a property
  of the synthetic data and is documented rather than silently "fixed".

## Methodology

- SQL (`sql/analysis.sql`) for aggregations: revenue by region/category, monthly
  revenue and growth, return rate by category, top customers, rankings.
- Python notebook (`notebooks/analysis.ipynb`) for cleaning, descriptive
  statistics, category/region charts and correlation analysis.
- Power BI dashboard (`dashboards/retail_sales_dashboard.pbix`, exported to PDF)
  for the visual summary.

## Key findings (computed from the data)

- **Total net revenue:** 15,987,954,070 across 80,000 orders
  (average order value 199,849.43).
- **Overall return rate:** **8.06%** (6,450 of 80,000 orders).
- **Return rate by category:** 7.38% (Home & Kitchen) to 8.52% (Clothing) - the
  spread is small (~1.1 percentage points), so no category stands out.
  - Clothing 8.52%, Electronics 8.24%, Books 8.23%, Sports 8.13%,
    Food & Beverage 8.11%, Toys 8.00%, Health & Beauty 7.89%, Home & Kitchen 7.38%.
- **Delivery vs returns:** correlation between `delivery_days` and the return
  flag is **r = 0.000855**, i.e. essentially **no linear relationship**.
  (The original notebook incorrectly described this as a "positive relationship".)
- **Regional revenue:** regions are close, ranging roughly 1.96B-2.07B;
  Lagos is the highest (2,071,824,925) in the sample pass.
- **Payment methods** are almost evenly used (~13.2k-13.6k orders each) - another
  sign the data is synthetic.

See [`reports/findings.md`](reports/findings.md) for the detailed write-up.

## Visualizations

- Power BI report: [`dashboards/retail_sales_dashboard.pbix`](dashboards/retail_sales_dashboard.pbix)
- Static export: [`dashboards/retail_sales_dashboard.pdf`](dashboards/retail_sales_dashboard.pdf)
- Notebook charts: revenue by category/region, monthly revenue, delivery vs return.

## Recommendations

Because the data is synthetic, these are analytical practice recommendations, not
claims about a real retailer:

- Track return rate per category going forward; the metric is easy to compute
  and now correct in `sql/analysis.sql`.
- Do not use delivery speed alone to explain returns here - the correlation is
  effectively zero.
- Treat year-over-year/monthly trends as non-actionable on this dataset; use a
  real dated dataset for seasonal decisions.

## Limitations

- Synthetic data; results do not describe a real business.
- The 220-year date range makes cross-year trend analysis meaningless.
- Correlations are near zero; no causal inference is possible.
- Dashboard figures should be re-checked against the SQL output after any change.

## Reproducing the analysis

```bash
# Python
python -m venv .venv && source .venv/bin/activate   # Windows: .venv\Scripts\activate
pip install -r requirements.txt
jupyter notebook notebooks/analysis.ipynb

# SQL (MySQL 8)
#   create the table, point LOAD DATA at data/raw/retail_sales.csv,
#   then run the statements in sql/analysis.sql
```

The notebook reads `../data/raw/retail_sales.csv` (run it from the `notebooks/` folder).

## Structure

```
Retail-sales-Analysis-/
  data/raw/retail_sales.csv + data/README.md
  notebooks/analysis.ipynb
  sql/analysis.sql
  dashboards/retail_sales_dashboard.pbix + .pdf
  reports/findings.md
  README.md, requirements.txt, LICENSE
```

## Author and license

Author: Primex-hub. License: MIT (see [`LICENSE`](LICENSE)).