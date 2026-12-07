-- 1. Display all records
SELECT *
FROM superstore;

-- 2. Display selected columns
SELECT order_id, order_date, customer_name, sales, profit
FROM superstore;

-- 3. Display unique categories
SELECT DISTINCT category
FROM superstore;

-- 4. Display unique subcategories
SELECT DISTINCT sub_category
FROM superstore;

-- 5. Display unique cities
SELECT DISTINCT city
FROM superstore;

-- 6. Display unique states
SELECT DISTINCT state
FROM superstore;

-- 7. Display unique regions
SELECT DISTINCT region
FROM superstore;

-- 8. Display first 20 records
SELECT *
FROM superstore
LIMIT 20;

-- 9. Display last 20 records by row ID
SELECT *
FROM superstore
ORDER BY row_id DESC
LIMIT 20;

-- 10. Display customer names
SELECT DISTINCT customer_name
FROM superstore;