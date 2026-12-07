-- 1. Total unique products
SELECT COUNT(DISTINCT product_id) AS total_products
FROM superstore;

-- 2. Products by category
SELECT
    category,
    COUNT(DISTINCT product_id) AS total_products
FROM superstore
GROUP BY category;

-- 3. Products by subcategory
SELECT
    sub_category,
    COUNT(DISTINCT product_id) AS total_products
FROM superstore
GROUP BY sub_category;

-- 4. Top 10 products by quantity sold
SELECT
    product_name,
    SUM(quantity) AS total_quantity
FROM superstore
GROUP BY product_name
ORDER BY total_quantity DESC
LIMIT 10;

-- 5. Bottom 10 products by quantity sold
SELECT
    product_name,
    SUM(quantity) AS total_quantity
FROM superstore
GROUP BY product_name
ORDER BY total_quantity ASC
LIMIT 10;

-- 6. Sales by product category
SELECT
    category,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY category
ORDER BY total_sales DESC;

-- 7. Profit by subcategory
SELECT
    sub_category,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY sub_category
ORDER BY total_profit DESC;

-- 8. Products with high sales but negative profit
SELECT
    product_name,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY product_name
HAVING SUM(sales) > 1000
AND SUM(profit) < 0
ORDER BY total_sales DESC;

-- 9. Category-wise quantity sold
SELECT
    category,
    SUM(quantity) AS total_quantity
FROM superstore
GROUP BY category;

--10. Products generating losses
SELECT
    product_id,
    product_name,
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit ASC
limit 20;