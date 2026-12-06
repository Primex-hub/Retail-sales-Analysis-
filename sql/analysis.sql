-- Retail Sales Analysis - SQL queries
-- Dataset: data/raw/retail_sales.csv (80,000 synthetic orders; order_date spans 2022-05-17 to 2241-05-28).
-- Author: Primex-hub | License: MIT
--
-- How to run:
--   1) Create the database/table below.
--   2) Set LOAD DATA INFILE to the absolute path of data/raw/retail_sales.csv on your machine.
--      (MySQL requires secure_file_priv to permit the directory.)
--   3) Run the queries top to bottom.
--
-- NOTE: the data is synthetic (see data/README.md), so time-series results across
-- years are a property of the generated dates, not a real business trend.
create database if not exists retail_db;
use retail_db;
create table if not exists retail_sales
(
    order_id VARCHAR(20),
    customer_id VARCHAR(50),
    customer_name VARCHAR(100),
    customer_email VARCHAR(150),
    product_name VARCHAR(150),
    category VARCHAR(100),
    region VARCHAR(100),
    state VARCHAR(100),
    quantity INT,
    unit_price DECIMAL(12,2),
    discount_rate DECIMAL(5,2),
    net_revenue DECIMAL(12,2),
    payment_method VARCHAR(50),
    order_date DATE,
    delivery_days INT,
    returned VARCHAR(10),
    salesperson_id VARCHAR(50)
);
select * from retail_sales limit 5;
describe retail_sales;
SHOW VARIABLES LIKE 'secure_file_priv';
LOAD DATA INFILE '/absolute/path/to/data/raw/retail_sales.csv'
INTO TABLE retail_sales
FIELDS TERMINATED BY ','
IGNORE 1 ROWS;
-- Total Revenue by Region (Highest to Lowest)
SELECT
    region,
    SUM(net_revenue) AS total_revenue
FROM retail_sales
GROUP BY region
ORDER BY total_revenue DESC;
-- Top 5 customers by Total Spending
SELECT
    customer_name,
    SUM(net_revenue) AS total_spending
FROM retail_sales
GROUP BY customer_name
ORDER BY total_spending DESC
LIMIT 5;
-- Monthly Revenue Trend
SELECT
    YEAR(order_date) AS year,
    MONTH(order_date) AS month,
    SUM(net_revenue) AS total_revenue,
    COUNT(order_id) AS total_orders
FROM retail_sales
GROUP BY YEAR(order_date), MONTH(order_date)
ORDER BY year, month;
-- Return rate by category
-- Return rate = returned orders / total orders * 100, per category.
SELECT
    category,
    COUNT(*) AS total_orders,
    SUM(CASE WHEN returned = 'Yes' THEN 1 ELSE 0 END) AS returned_orders,
    ROUND(
        100.0 * SUM(CASE WHEN returned = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),
        2
    ) AS return_rate_pct
FROM retail_sales
GROUP BY category
ORDER BY return_rate_pct DESC;
-- Average Delivery Days by Payment Method
SELECT
    payment_method,
    ROUND(AVG(delivery_days),2) AS avg_delivery_days
FROM retail_sales
GROUP BY payment_method;
-- Revenue Contribution By Category
SELECT
    category,
    SUM(net_revenue) AS revenue,
    ROUND(
        SUM(net_revenue) * 100 /
        (SELECT SUM(net_revenue) FROM retail_sales),
        2
    ) AS revenue_pct
FROM retail_sales
GROUP BY category
ORDER BY revenue DESC;
-- Customers who placed more than % orders 
SELECT
    customer_name,
    COUNT(order_id) AS total_orders
FROM retail_sales
GROUP BY customer_name
HAVING COUNT(order_id) > 5
ORDER BY total_orders DESC;
-- Month-Over-month Revenue Growth Using lag
WITH monthly_revenue AS (
    SELECT
        YEAR(order_date) AS year,
        MONTH(order_date) AS month,
        SUM(net_revenue) AS revenue
    FROM retail_sales
    GROUP BY YEAR(order_date), MONTH(order_date)
)

SELECT
    year,
    month,
    revenue,
    LAG(revenue) OVER (ORDER BY year, month) AS previous_month,
    ROUND(
        (
            (revenue - LAG(revenue) OVER (ORDER BY year, month))
            /
            LAG(revenue) OVER (ORDER BY year, month)
        ) * 100,
        2
    ) AS growth_pct
FROM monthly_revenue;
-- Product With Above-Avarage Revenue per unit
SELECT
    product_name,
    SUM(net_revenue) / SUM(quantity) AS revenue_per_unit
FROM retail_sales
GROUP BY product_name
HAVING revenue_per_unit >
(
    SELECT AVG(revenue_per_unit)
    FROM
    (
        SELECT
            SUM(net_revenue) / SUM(quantity) AS revenue_per_unit
        FROM retail_sales
        GROUP BY product_name
    ) AS avg_table
)
ORDER BY revenue_per_unit DESC;
-- Rank salespersons Total Revenue Using Rank
SELECT
    salesperson_id,
    SUM(net_revenue) AS total_revenue,
    RANK() OVER (
        ORDER BY SUM(net_revenue) DESC
    ) AS revenue_rank
FROM retail_sales
GROUP BY salesperson_id;
SELECT COUNT(*) FROM retail_sales;
SELECT * FROM retail_sales LIMIT 5;
DESCRIBE retail_sales;