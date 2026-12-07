-- 1. Check total records
SELECT COUNT(*) FROM superstore;

-- 2. Check missing values
SELECT
    SUM(row_id IS NULL) AS missing_row_id,
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(order_date IS NULL) AS missing_order_date,
    SUM(ship_date IS NULL) AS missing_ship_date,
    SUM(customer_id IS NULL) AS missing_customer_id,
    SUM(product_id IS NULL) AS missing_product_id,
    SUM(sales IS NULL) AS missing_sales,
    SUM(profit IS NULL) AS missing_profit
FROM superstore;

-- 3. Check duplicate row IDs
SELECT row_id, COUNT(*) AS duplicate_count
FROM superstore
GROUP BY row_id
HAVING COUNT(*) > 1;

-- 4. Check duplicate order IDs
SELECT order_id, COUNT(*) AS occurrences
FROM superstore
GROUP BY order_id
HAVING COUNT(*) > 1;

-- 5. Check invalid shipping dates
SELECT *
FROM superstore
WHERE ship_date < order_date;

-- 6. Check invalid sales
SELECT *
FROM superstore
WHERE sales < 0;

-- 7. Check invalid quantity
SELECT *
FROM superstore
WHERE quantity <= 0;

-- 8. Check invalid discount
SELECT *
FROM superstore
WHERE discount < 0 OR discount > 1;

-- 9. Check invalid profit status
SELECT DISTINCT profit_status
FROM superstore;

-- 10. Check date range
SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date
FROM superstore;