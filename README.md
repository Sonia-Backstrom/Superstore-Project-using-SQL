# Superstore Sales Analysis — SQL Project

## 📋 Project Overview

This project analyzes the **Superstore** dataset using PostgreSQL to uncover insights into sales performance, profitability, and the impact of discounts across regions, categories, and customer segments. The goal is to identify what drives profit, where the business is losing money, and which product lines deserve attention.

## 🗂️ Dataset

The `superstore` table contains transactional retail data with the following key fields:

| Column | Description |
|---|---|
| `row_id`, `order_id` | Row and order identifiers |
| `order_date`, `ship_date` | Order and shipping dates |
| `ship_mode` | Shipping method |
| `customer_id`, `customer_name`, `segment` | Customer details |
| `country`, `city`, `state`, `postal_code`, `region` | Location data |
| `product_id`, `category`, `sub_category`, `product_name` | Product details |
| `sales`, `quantity`, `discount`, `profit` | Transaction metrics |

## ⚙️ Setup & Data Preparation

1. **Create schema** — `SoniaChi_Project` is created and set as the active `search_path`.
2. **Create table** — `superstore` is defined with appropriate data types (e.g., `NUMERIC(12,2)` for sales, `NUMERIC(5,4)` for discount).
3. **Date conversion** — `order_date` and `ship_date` are converted from `VARCHAR` to `DATE` using `TO_DATE(..., 'YYYY-MM-DD')`.
4. **Data quality check** — Null counts are checked across key columns (`sales`, `profit`, `category`) to validate data completeness.

## 📊 Analysis Performed

### Overall Business Performance
- Total sales, profit, quantity sold, distinct orders, and distinct customers.

### Regional & Category Analysis
- **Sales and profit by region** — with profit margin percentage.
- **Performance by category** — comparing sales, profit, quantity, and margin.
- **Sub-category profitability** — identifying top and underperforming sub-categories.
- **Loss-making sub-categories** — sub-categories with negative total profit.
- **Most profitable region–category combinations** — ranking combinations by profit.
- **Loss-making region–category–sub-category combinations** — pinpointing where losses concentrate.

### Customer Segment Analysis
- **Sales and profit by segment** (Consumer, Corporate, Home Office) with margin.

### Discount Impact Analysis
- **Discount vs. profit** — profit and average profit grouped by discount level.
- **Average discount by category** — comparing discounting behavior across categories.

### Product-Level Analysis
- **Top 10 most profitable products**.
- **Top 10 loss-making products**.

### Ranking
- **Region–category profitability ranking** using the `RANK()` window function ordered by total profit.

## 🛠️ Tools & Techniques

- **PostgreSQL** — schema creation, `ALTER TABLE`, `UPDATE` with `TO_DATE`.
- **Aggregations** — `SUM`, `AVG`, `COUNT(DISTINCT ...)`.
- **Conditional aggregation** — `COUNT(*) FILTER (WHERE ...)`.
- **Safe division** — `NULLIF` to avoid divide-by-zero in margin calculations.
- **Window functions** — `RANK() OVER (...)` for profitability ranking.
- **Filtering & sorting** — `GROUP BY ... HAVING`, `ORDER BY`, `LIMIT`.

## 🔍 Key Questions Answered

1. What are the overall sales, profit, and customer metrics?
2. Which regions and categories generate the most (and least) profit?
3. Which sub-categories and products are losing money?
4. How does discounting affect profitability?
5. Which customer segments are most valuable?
6. How do region–category combinations rank by profitability?

## 🚀 How to Run

1. Open your PostgreSQL client (e.g., pgAdmin, DBeaver, or `psql`).
2. Run `Sonia_SQL_Project.sql` top to bottom — it creates the schema, table, and runs all analyses.
3. Ensure the `superstore` data is loaded after the table is created (e.g., via `COPY` or import tool) before running the analysis queries.
4. Execute individual `SELECT` blocks to view specific insights.

## 📈 Potential Next Steps

- Add time-series analysis (monthly/quarterly sales trends).
- Build a dashboard (Power BI / Tableau) on top of these queries.
- Segment customers using RFM analysis.
- Investigate the root causes of loss-making products (returns, heavy discounts, shipping costs).

---

**Author:** Sonia Chi  
**Schema:** `SoniaChi_Project`  
**Database:** PostgreSQL
