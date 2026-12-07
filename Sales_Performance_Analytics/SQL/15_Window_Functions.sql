-- 1. Rank products based on sales
SELECT
    product_name,
    SUM(sales) AS total_sales,
    RANK() OVER (ORDER BY SUM(sales) DESC) AS sales_rank
FROM superstore
GROUP BY product_name;

-- 2. Dense rank products based on profit
SELECT
    product_name,
    SUM(profit) AS total_profit,
    DENSE_RANK() OVER (ORDER BY SUM(profit) DESC) AS profit_rank
FROM superstore
GROUP BY product_name;

-- 3. Rank customers based on sales
WITH customer_sales AS (
    SELECT
        customer_id,
        customer_name,
        SUM(sales) AS total_sales
    FROM superstore
    GROUP BY customer_id, customer_name
)
SELECT
    *,
    RANK() OVER (ORDER BY total_sales DESC) AS customer_rank
FROM customer_sales;

-- 4. Rank subcategories within each category
WITH subcategory_sales AS (
    SELECT
        category,
        sub_category,
        SUM(sales) AS total_sales
    FROM superstore
    GROUP BY category, sub_category
)
SELECT
    *,
    RANK() OVER (
        PARTITION BY category
        ORDER BY total_sales DESC
    ) AS category_rank
FROM subcategory_sales;

-- 5. Running total of monthly sales
WITH monthly_sales AS (
    SELECT
        year,
        month,
        month_name,
        SUM(sales) AS total_sales
    FROM superstore
    GROUP BY year, month, month_name
)
SELECT
    *,
    SUM(total_sales) OVER (
        ORDER BY year, month
    ) AS running_total
FROM monthly_sales;

-- 6. Compare monthly sales with previous month
WITH monthly_sales AS (
    SELECT
        year,
        month,
        SUM(sales) AS total_sales
    FROM superstore
    GROUP BY year, month
)
SELECT
    *,
    LAG(total_sales) OVER (
        ORDER BY year, month
    ) AS previous_month_sales
FROM monthly_sales;

-- 7. Compare monthly sales with next month
WITH monthly_sales AS (
    SELECT
        year,
        month,
        SUM(sales) AS total_sales
    FROM superstore
    GROUP BY year, month
)
SELECT
    *,
    LEAD(total_sales) OVER (
        ORDER BY year, month
    ) AS next_month_sales
FROM monthly_sales;

-- 8. Calculate percentage contribution of each category
WITH category_sales AS (
    SELECT category, SUM(sales) AS total_sales
    FROM superstore
    GROUP BY category
)
SELECT
    category,
    total_sales,
    ROUND(
        total_sales / SUM(total_sales) OVER () * 100,
        2
    ) AS sales_percentage
FROM category_sales;

-- 9. Find top 3 products in each category
WITH product_ranking AS (
    SELECT
        category,
        product_name,
        SUM(sales) AS total_sales,
        DENSE_RANK() OVER (
            PARTITION BY category
            ORDER BY SUM(sales) DESC
        ) AS product_rank
    FROM superstore
    GROUP BY category, product_name
)
SELECT *
FROM product_ranking
WHERE product_rank <= 3;

-- 10. Calculate average sales by category for each record
SELECT
    product_name,
    category,
    sales,
    AVG(sales) OVER (
        PARTITION BY category
    ) AS category_average_sales
FROM superstore;