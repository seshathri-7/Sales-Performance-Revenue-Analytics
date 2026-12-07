-- 1. Overall business performance
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,
    SUM(quantity) AS total_quantity,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100,
        2
    ) AS profit_margin
FROM superstore;

-- 2. Best-performing category
SELECT
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY category
ORDER BY total_sales DESC
LIMIT 1;

-- 3. Most profitable region
SELECT
    region,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY region
ORDER BY total_profit DESC
LIMIT 1;

-- 4. Most valuable customer
SELECT
    customer_name,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY customer_id, customer_name
ORDER BY total_sales DESC
LIMIT 1;

-- 5. Most profitable subcategory
SELECT
    sub_category,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY sub_category
ORDER BY total_profit DESC
LIMIT 1;

-- 6. Most loss-making subcategory
SELECT
    sub_category,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY sub_category
ORDER BY total_profit ASC
LIMIT 1;

-- 7. Best sales year
SELECT
    year,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY year
ORDER BY total_sales DESC
LIMIT 1;

-- 8. Best profit year
SELECT
    year,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY year
ORDER BY total_profit DESC
LIMIT 1;

-- 9. Average delivery time
SELECT AVG(shipping_days) AS average_delivery_days
FROM superstore;

-- 10. Orders with long delivery time
SELECT
    ship_mode,
    AVG(shipping_days) AS average_delivery_days
FROM superstore
GROUP BY ship_mode
ORDER BY average_delivery_days DESC;

-- 11. High sales but low profit categories
SELECT
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY category
HAVING SUM(sales) > 500000
AND SUM(profit) < 50000;

-- 12. Overall loss-making records
SELECT
    COUNT(*) AS loss_making_records,
    SUM(sales) AS loss_making_sales,
    SUM(profit) AS total_loss
FROM superstore
WHERE profit < 0;