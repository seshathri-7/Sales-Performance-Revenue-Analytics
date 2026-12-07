-- 1. Sales by year
SELECT year, SUM(sales) AS total_sales
FROM superstore
GROUP BY year
ORDER BY year;

-- 2. Profit by year
SELECT year, SUM(profit) AS total_profit
FROM superstore
GROUP BY year
ORDER BY year;

-- 3. Sales by month
SELECT month, month_name, SUM(sales) AS total_sales
FROM superstore
GROUP BY month, month_name
ORDER BY month;

-- 4. Profit by month
SELECT month, month_name, SUM(profit) AS total_profit
FROM superstore
GROUP BY month, month_name
ORDER BY month;

-- 5. Monthly sales for each year
SELECT
    year,
    month,
    month_name,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY year, month, month_name
ORDER BY year, month;

-- 6. Monthly profit for each year
SELECT
    year,
    month,
    month_name,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY year, month, month_name
ORDER BY year, month;

-- 7. Quarterly sales
SELECT
    year,
    QUARTER(order_date) AS quarter,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY year, QUARTER(order_date)
ORDER BY year, quarter;

-- 8. Orders by weekday
SELECT
    DAYNAME(order_date) AS weekday,
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore
GROUP BY DAYNAME(order_date);

-- 9. Sales by weekday
SELECT
    DAYNAME(order_date) AS weekday,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY DAYNAME(order_date);

-- 10. Highest sales month
SELECT
    year,
    month_name,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY year, month, month_name
ORDER BY total_sales DESC
LIMIT 1;

-- 11. Lowest sales month
SELECT
    year,
    month_name,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY year, month, month_name
ORDER BY total_sales ASC
LIMIT 1;

-- 12. Average shipping days by year
SELECT year, AVG(shipping_days) AS average_shipping_days
FROM superstore
GROUP BY year
ORDER BY year;