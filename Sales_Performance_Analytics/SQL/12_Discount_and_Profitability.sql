-- 1. Average discount by category
SELECT
    category,
    AVG(discount) AS average_discount
FROM superstore
GROUP BY category;

-- 2. Average discount by region
SELECT
    region,
    AVG(discount) AS average_discount
FROM superstore
GROUP BY region;

-- 3. Profit by discount level
SELECT
    CASE
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount <= 0.10 THEN 'Low Discount'
        WHEN discount <= 0.20 THEN 'Medium Discount'
        ELSE 'High Discount'
    END AS discount_level,
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY discount_level
ORDER BY total_profit DESC;

-- 4. Loss-making products
SELECT
    product_name,
    SUM(profit) AS total_profit
FROM superstore
GROUP BY product_name
HAVING SUM(profit) < 0
ORDER BY total_profit;

-- 5. Profit status count
SELECT
    profit_status,
    COUNT(*) AS total_records
FROM superstore
GROUP BY profit_status;

-- 6. Profit status by category
SELECT
    category,
    profit_status,
    COUNT(*) AS total_records
FROM superstore
GROUP BY category, profit_status;

-- 7. Sales and profit for high-discount records
SELECT
    SUM(sales) AS total_sales,
    SUM(profit) AS total_profit
FROM superstore
WHERE discount > 0.20;

-- 8. Profit margin by category
SELECT
    category,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
    AS profit_margin
FROM superstore
GROUP BY category;