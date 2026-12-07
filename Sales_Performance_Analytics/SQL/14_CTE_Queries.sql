-- 1. Calculate category-wise sales
WITH category_sales AS (
    SELECT category, SUM(sales) AS total_sales
    FROM superstore
    GROUP BY category
)
SELECT *
FROM category_sales
ORDER BY total_sales DESC;

-- 2. Calculate customer-wise sales
WITH customer_sales AS (
    SELECT
        customer_id,
        customer_name,
        SUM(sales) AS total_sales
    FROM superstore
    GROUP BY customer_id, customer_name
)
SELECT *
FROM customer_sales
ORDER BY total_sales DESC;

-- 3. Find loss-making products
WITH product_profit AS (
    SELECT
        product_name,
        SUM(profit) AS total_profit
    FROM superstore
    GROUP BY product_name
)
SELECT *
FROM product_profit
WHERE total_profit < 0
ORDER BY total_profit;

-- 4. Calculate yearly sales and profit
WITH yearly_performance AS (
    SELECT
        year,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM superstore
    GROUP BY year
)
SELECT *
FROM yearly_performance
ORDER BY year;

-- 5. Calculate regional profit margin
WITH regional_performance AS (
    SELECT
        region,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM superstore
    GROUP BY region
)
SELECT
    region,
    total_sales,
    total_profit,
    ROUND(total_profit / NULLIF(total_sales, 0) * 100, 2)
    AS profit_margin
FROM regional_performance;