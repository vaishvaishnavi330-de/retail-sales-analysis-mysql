Purpose: Check for missing values, invalid records and unmatched product IDs.

  -- Project: Retail Sales Analysis Using MySQL
-- File: 04_data_quality_checks.sql
-- Purpose: Identify missing values and potential data-quality issues.

USE case3;


-- 1. Check missing values in the sales table
SELECT
    SUM(qty IS NULL) AS null_quantity,
    SUM(price IS NULL) AS null_price,
    SUM(discount IS NULL) AS null_discount,
    SUM(txn_id IS NULL) AS null_transaction_id,
    SUM(prod_id IS NULL) AS null_product_id
FROM sales;


-- 2. Check invalid quantity, price and discount values
SELECT *
FROM sales
WHERE qty <= 0
   OR price < 0
   OR discount < 0
   OR discount > 100;


-- 3. Check product IDs that do not match product details
SELECT
    s.prod_id,
    COUNT(*) AS sales_records
FROM sales s
LEFT JOIN product_details pd
    ON s.prod_id = pd.product_id
WHERE pd.product_id IS NULL
GROUP BY s.prod_id;


-- 4. Check duplicate transaction and product combinations
SELECT
    txn_id,
    prod_id,
    COUNT(*) AS duplicate_count
FROM sales
GROUP BY txn_id, prod_id
HAVING COUNT(*) > 1;


-- 5. Check the total number of records in each table
SELECT 'sales' AS table_name, COUNT(*) AS total_records
FROM sales

UNION ALL

SELECT 'product_prices', COUNT(*)
FROM product_prices

UNION ALL

SELECT 'product_hierarchy', COUNT(*)
FROM product_hierarchy

UNION ALL

SELECT 'product_details', COUNT(*)
FROM product_details;
