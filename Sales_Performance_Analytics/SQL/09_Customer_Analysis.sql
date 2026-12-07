-- 1. Total unique customers
SELECT COUNT(DISTINCT customer_id) AS total_customers
FROM superstore;

-- 2. Sales by customer
SELECT
    customer_id,
    customer_name,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY customer_id, customer_name
ORDER BY total_sales DESC;

-- 3. Top 10 customers by sales
SELECT
    customer_name,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY customer_id, customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- 4. Top 10 customers by profit
SELECT
    customer_name,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY customer_id, customer_name
ORDER BY total_profit DESC
LIMIT 10;

-- 5. Customers generating losses
SELECT
    customer_name,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY customer_id, customer_name
HAVING SUM(profit) < 0
ORDER BY total_profit;

-- 6. Number of orders per customer
SELECT
    customer_name,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore
GROUP BY customer_id, customer_name
ORDER BY total_orders DESC;

-- 7. Average sales per customer
SELECT
    customer_name,
    AVG(sales) AS average_sales
FROM superstore
GROUP BY customer_id, customer_name
ORDER BY average_sales DESC;

-- 8. Customer sales by region
SELECT
    region,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY region;

-- 9. Customer sales by segment
SELECT
    segment,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY segment;