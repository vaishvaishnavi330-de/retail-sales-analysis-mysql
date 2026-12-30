Purpose: Answer business questions using SQL.

-- Project: Retail Sales Analysis Using MySQL
-- File: 03_retail_sales_analysis.sql
-- Purpose: Analyse sales performance and answer business questions.

USE case3;


-- 1. Overall Sales Performance
SELECT
    SUM(qty) AS total_quantity_sold,
    COUNT(DISTINCT txn_id) AS total_transactions,
    ROUND(SUM(price * qty), 2) AS gross_revenue,
    ROUND(SUM(price * qty * discount / 100), 2) AS total_discount,
    ROUND(SUM(price * qty * (1 - discount / 100)), 2) AS net_revenue
FROM sales;


-- 2. Monthly Sales Trend
SELECT
    DATE_FORMAT(start_txn_time, '%Y-%m') AS sales_month,
    ROUND(SUM(price * qty), 2) AS total_revenue,
    SUM(qty) AS total_quantity
FROM sales
GROUP BY sales_month
ORDER BY sales_month;


-- 3. Member vs Non-Member Analysis
SELECT
    member,
    COUNT(DISTINCT txn_id) AS total_transactions,
    ROUND(SUM(price * qty), 2) AS total_revenue,
    SUM(qty) AS total_quantity
FROM sales
GROUP BY member;


-- 4. Category-wise Sales Performance
SELECT
    pd.category_name,
    SUM(s.qty) AS total_quantity,
    ROUND(SUM(s.price * s.qty), 2) AS total_revenue
FROM sales s
JOIN product_details pd
    ON s.prod_id = pd.product_id
GROUP BY pd.category_name
ORDER BY total_revenue DESC;


-- 5. Segment-wise Sales Performance
SELECT
    pd.segment_name,
    SUM(s.qty) AS total_quantity,
    ROUND(SUM(s.price * s.qty), 2) AS total_revenue,
    ROUND(SUM(s.price * s.qty * s.discount / 100), 2) AS total_discount
FROM sales s
JOIN product_details pd
    ON s.prod_id = pd.product_id
GROUP BY pd.segment_name
ORDER BY total_revenue DESC;


-- 6. Top 5 Products by Revenue
SELECT
    pd.product_name,
    SUM(s.qty) AS total_quantity,
    ROUND(SUM(s.price * s.qty), 2) AS total_revenue
FROM sales s
JOIN product_details pd
    ON s.prod_id = pd.product_id
GROUP BY pd.product_id, pd.product_name
ORDER BY total_revenue DESC
LIMIT 5;


-- 7. Best-Selling Product in Each Segment
WITH product_sales AS (
    SELECT
        pd.segment_name,
        pd.product_name,
        SUM(s.qty) AS total_quantity,
        RANK() OVER (
            PARTITION BY pd.segment_name
            ORDER BY SUM(s.qty) DESC
        ) AS product_rank
    FROM sales s
    JOIN product_details pd
        ON s.prod_id = pd.product_id
    GROUP BY
        pd.segment_name,
        pd.product_id,
        pd.product_name
)
SELECT
    segment_name,
    product_name,
    total_quantity
FROM product_sales
WHERE product_rank = 1;


-- 8. Average Revenue per Transaction by Membership
WITH transaction_revenue AS (
    SELECT
        member,
        txn_id,
        SUM(price * qty) AS transaction_revenue
    FROM sales
    GROUP BY member, txn_id
)
SELECT
    member,
    ROUND(AVG(transaction_revenue), 2)
        AS average_revenue_per_transaction
FROM transaction_revenue
GROUP BY member;
