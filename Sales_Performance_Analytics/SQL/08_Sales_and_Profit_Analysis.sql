-- 1. Overall sales and profit
SELECT
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore;


-- 2. Profit margin percentage
SELECT
    category,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
    AS profit_margin_percentage
FROM superstore
group BY category;

-- 3. Sales and profit by category
SELECT
    category,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY category;

-- 4. Sales and profit by region
SELECT
    region,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY region;

-- 5. Sales and profit by segment
SELECT
    segment,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY segment;

-- 6. Top 10 profitable products
SELECT
    product_name,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY product_name
ORDER BY total_profit DESC
LIMIT 10;

-- 7. Top 10 products by sales
SELECT
    product_name,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY product_name
ORDER BY total_sales DESC
LIMIT 10;

-- 8. Bottom 10 products by profit
SELECT
    product_name,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY product_name
ORDER BY total_profit ASC
LIMIT 10;

-- 9. Most profitable subcategory
SELECT
    sub_category,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY sub_category
ORDER BY total_profit DESC
LIMIT 1;

-- 10. Least profitable subcategory
SELECT
    sub_category,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY sub_category
ORDER BY total_profit ASC
LIMIT 1;

-- 11. Average order sales value
SELECT
    SUM(sales) / COUNT(DISTINCT order_id) AS average_order_value
FROM superstore;

-- 12. Average order profit
SELECT
    SUM(profit) / COUNT(DISTINCT order_id) AS average_profit_per_order
FROM superstore;