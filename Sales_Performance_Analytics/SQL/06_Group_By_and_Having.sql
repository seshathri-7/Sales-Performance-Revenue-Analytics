-- 1. Sales by category
SELECT category, SUM(sales) AS total_sales
FROM superstore
GROUP BY category;

-- 2. Profit by category
SELECT category, SUM(profit) AS total_profit
FROM superstore
GROUP BY category;

-- 3. Sales by region
SELECT region, SUM(sales) AS total_sales
FROM superstore
GROUP BY region;

-- 4. Profit by region
SELECT region, SUM(profit) AS total_profit
FROM superstore
GROUP BY region;

-- 5. Sales by segment
SELECT segment, SUM(sales) AS total_sales
FROM superstore
GROUP BY segment;

-- 6. Profit by segment
SELECT segment, SUM(profit) AS total_profit
FROM superstore
GROUP BY segment;

-- 7. Sales by ship mode
SELECT ship_mode, SUM(sales) AS total_sales
FROM superstore
GROUP BY ship_mode;

-- 8. Profit by ship mode
SELECT ship_mode, SUM(profit) AS total_profit
FROM superstore
GROUP BY ship_mode;

-- 9. Sales by state
SELECT state, SUM(sales) AS total_sales
FROM superstore
GROUP BY state
ORDER BY total_sales DESC;

-- 10. Sales by city
SELECT city, SUM(sales) AS total_sales
FROM superstore
GROUP BY city
ORDER BY total_sales DESC;

-- 11. Sales by category and region
SELECT category, region, SUM(sales) AS total_sales
FROM superstore
GROUP BY category, region;

-- 12. Profit by category and subcategory
SELECT category, sub_category, SUM(profit) AS total_profit
FROM superstore
GROUP BY category, sub_category;

-- 13. Categories with sales above 500000
SELECT category, SUM(sales) AS total_sales
FROM superstore
GROUP BY category
HAVING SUM(sales) > 500000;

-- 14. Regions with profit above 50000
SELECT region, SUM(profit) AS total_profit
FROM superstore
GROUP BY region
HAVING SUM(profit) > 50000;

-- 15. Subcategories with negative profit
SELECT sub_category, SUM(profit) AS total_profit
FROM superstore
GROUP BY sub_category
HAVING SUM(profit) < 0;