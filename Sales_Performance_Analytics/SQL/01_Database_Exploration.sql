
USE Superstore_DB;

SHOW TABLES;


DESCRIBE superstore;


SELECT *
FROM superstore
LIMIT 10;


SELECT COUNT(*) AS total_records
FROM superstore;


SELECT COUNT(DISTINCT order_id) AS total_orders,
COUNT(DISTINCT customer_id) AS total_customers,
COUNT(DISTINCT product_id) AS total_products
FROM superstore;


SELECT DISTINCT category
FROM superstore;


SELECT DISTINCT region
FROM superstore;


SELECT DISTINCT segment
FROM superstore;


SELECT DISTINCT ship_mode
FROM superstore;