CREATE SCHEMA SoniaChi_Project;

SET search_path TO SoniaChi_Project;

CREATE TABLE superstore (
    row_id INTEGER,
    order_id VARCHAR(20),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(50),
    customer_id VARCHAR(20),
    customer_name VARCHAR(100),
    segment VARCHAR(50),
    country VARCHAR(100),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code INTEGER,
    region VARCHAR(50),
    product_id VARCHAR(30),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name TEXT,
    sales NUMERIC(12,2),
    quantity INTEGER,
    discount NUMERIC(5,4),
    profit NUMERIC(12,4)
);

SELECT * 
FROM superstore;

ALTER TABLE superstore
ALTER COLUMN order_date TYPE VARCHAR(20),
ALTER COLUMN ship_date TYPE VARCHAR(20);

UPDATE superstore
SET order_date = TO_DATE(order_date, 'YYYY-MM-DD');

UPDATE superstore
SET ship_date = TO_DATE(ship_date, 'YYYY-MM-DD');

SELECT COUNT(*)
FROM superstore;

SELECT * 
FROM superstore;

SELECT
    COUNT(*) AS total_rows,
    COUNT(*) FILTER (WHERE sales IS NULL) missing_sales,
    COUNT(*) FILTER (WHERE profit IS NULL) missing_profit,
    COUNT(*) FILTER (WHERE category IS NULL) missing_category
FROM superstore;

 --OVERALL BUSINESS PERFORMANCE

SELECT
    ROUND(SUM(sales), 2) total_sales,
    ROUND(SUM(profit), 2) total_profit,
    SUM(quantity) total_quantity,
    COUNT(DISTINCT order_id) total_orders,
    COUNT(DISTINCT customer_id) total_customers
FROM superstore;


--Sales and Profit by Region
SELECT
    region,
    ROUND(SUM(sales), 2) total_sales,
    ROUND(SUM(profit), 2) total_profit,
    SUM(quantity) total_quantity,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) profit_margin_percent
FROM superstore
GROUP BY region
ORDER BY total_profit DESC;

--Performance by Category
SELECT
    category,
    ROUND(SUM(sales), 2) total_sales,
    ROUND(SUM(profit), 2) total_profit,
    SUM(quantity) total_quantity,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) profit_margin_percent
FROM superstore
GROUP BY category
ORDER BY total_profit DESC;

--Sub-Category Profitability
SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2) total_sales,
    ROUND(SUM(profit), 2) total_profit,
    SUM(quantity) total_quantity,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) profit_margin_percent
FROM superstore
GROUP BY category, sub_category
ORDER BY total_profit DESC;

--Loss-Making Sub-Categories
SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2) total_sales,
    ROUND(SUM(profit), 2) total_profit
FROM superstore
GROUP BY category, sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit;

--Most Profitable Region and Category Combinations
SELECT
    region,
    category,
    ROUND(SUM(sales), 2) total_sales,
    ROUND(SUM(profit), 2) total_profit,
    SUM(quantity) total_quantity,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) profit_margin_percent
FROM superstore
GROUP BY region, category
ORDER BY total_profit DESC;

--Sales and Profit by Customer Segment
SELECT
    segment,
    ROUND(SUM(sales), 2) total_sales,
    ROUND(SUM(profit), 2) total_profit,
    SUM(quantity) total_quantity,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) profit_margin_percent
FROM superstore
GROUP BY segment
ORDER BY total_profit DESC;

--Sales and Profit by Customer Segment
SELECT
    segment,
    ROUND(SUM(sales), 2) total_sales,
    ROUND(SUM(profit), 2) total_profit,
    SUM(quantity) total_quantity,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) profit_margin_percent
FROM superstore
GROUP BY segment
ORDER BY total_profit DESC;

--Impact of Discount on Profit
SELECT
    discount,
    ROUND(SUM(sales), 2) total_sales,
    ROUND(SUM(profit), 2) total_profit,
    ROUND(AVG(profit), 2) average_profit
FROM superstore
GROUP BY discount
ORDER BY discount;

--Discounts by Category
SELECT
    category,
    ROUND(AVG(discount) * 100, 2) avg_discount_percent,
    ROUND(SUM(profit), 2) total_profit
FROM superstore
GROUP BY category
ORDER BY avg_discount_percent DESC;

--Identify Loss-Making Regions and Categories
SELECT
    region,
    category,
    sub_category,
    ROUND(SUM(profit), 2) total_profit
FROM superstore
GROUP BY region, category, sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit;

--Top 10 Most Profitable Products
SELECT
    product_name,
    category,
    ROUND(SUM(sales), 2) total_sales,
    ROUND(SUM(profit), 2) total_profit
FROM superstore
GROUP BY product_name, category
ORDER BY total_profit DESC
LIMIT 10;

--Top 10 Loss-Making Products
SELECT
    product_name,
    category,
    ROUND(SUM(sales), 2) total_sales,
    ROUND(SUM(profit), 2) total_profit
FROM superstore
GROUP BY product_name, category
ORDER BY total_profit ASC
LIMIT 10;

--Rank Region and Category Combinations
SELECT
    region,
    category,
    ROUND(SUM(sales), 2) total_sales,
    ROUND(SUM(profit), 2) total_profit,
    RANK() OVER (
        ORDER BY SUM(profit) DESC
    ) AS profitability_rank
FROM superstore
GROUP BY region, category;
