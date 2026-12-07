-- 1. Total sales
SELECT SUM(sales) AS total_sales
FROM superstore;

-- 2. Total profit
SELECT SUM(profit) AS total_profit
FROM superstore;

-- 3. Average sales
SELECT AVG(sales) AS average_sales
FROM superstore;

-- 4. Average profit
SELECT AVG(profit) AS average_profit
FROM superstore;

-- 5. Maximum sales
SELECT MAX(sales) AS highest_sales
FROM superstore;

-- 6. Minimum sales
SELECT MIN(sales) AS lowest_sales
FROM superstore;

-- 7. Maximum profit
SELECT MAX(profit) AS highest_profit
FROM superstore;

-- 8. Minimum profit
SELECT MIN(profit) AS lowest_profit
FROM superstore;

-- 9. Total quantity sold
SELECT SUM(quantity) AS total_quantity
FROM superstore;

-- 10. Average discount
SELECT AVG(discount) AS average_discount
FROM superstore;

-- 11. Total number of records
SELECT COUNT(*) AS total_records
FROM superstore;

-- 12. Average shipping days
SELECT AVG(shipping_days) AS average_shipping_days
FROM superstore;