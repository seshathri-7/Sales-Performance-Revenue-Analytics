-- 1. Sales by region
SELECT region, SUM(sales) AS total_sales
FROM superstore
GROUP BY region
ORDER BY total_sales DESC;

-- 2. Profit by region
SELECT region, SUM(profit) AS total_profit
FROM superstore
GROUP BY region
ORDER BY total_profit DESC;

-- 3. Orders by region
SELECT
    region,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore
GROUP BY region;

-- 4. Quantity sold by region
SELECT
    region,
    SUM(quantity) AS total_quantity
FROM superstore
GROUP BY region;

-- 5. Sales by state
SELECT
    state,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY state
ORDER BY total_sales DESC;

-- 6. Profit by state
SELECT
    state,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY state
ORDER BY total_profit DESC;

-- 7. Top 10 cities by sales
SELECT
    city,
    state,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY city, state
ORDER BY total_sales DESC
LIMIT 10;

-- 8. Bottom 10 cities by profit
SELECT
    city,
    state,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY city, state
ORDER BY total_profit ASC
LIMIT 10;