-- 1. Find products with sales above average sales
SELECT product_name, sales
FROM superstore
WHERE sales > (
    SELECT AVG(sales)
    FROM superstore
);

-- 2. Find records with profit above average profit
SELECT *
FROM superstore
WHERE profit > (
    SELECT AVG(profit)
    FROM superstore
);

-- 3. Find customers whose sales are above average customer sales
SELECT
    customer_id,
    customer_name,
    SUM(sales) AS total_sales
FROM superstore
GROUP BY customer_id, customer_name
HAVING SUM(sales) > (
    SELECT AVG(customer_sales)
    FROM (
        SELECT SUM(sales) AS customer_sales
        FROM superstore
        GROUP BY customer_id
    ) AS customer_totals
);

-- 4. Find the highest sales record
SELECT *
FROM superstore
WHERE sales = (
    SELECT MAX(sales)
    FROM superstore
);

-- 5. Find the second-highest sales value
SELECT MAX(sales) AS second_highest_sales
FROM superstore
WHERE sales < (
    SELECT MAX(sales)
    FROM superstore
);

-- 6. Find products with negative total profit
SELECT product_name
FROM superstore
GROUP BY product_name
HAVING SUM(profit) < 0;

-- 7. Find categories with above-average total sales
SELECT category, SUM(sales) AS total_sales
FROM superstore
GROUP BY category
HAVING SUM(sales) > (
    SELECT AVG(category_sales)
    FROM (
        SELECT SUM(sales) AS category_sales
        FROM superstore
        GROUP BY category
    ) AS category_totals
);