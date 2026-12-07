-- 1. Find Technology products
SELECT *
FROM superstore
WHERE category = 'Technology';

-- 2. Find Furniture products
SELECT *
FROM superstore
WHERE category = 'Furniture';

-- 3. Find products from the West region
SELECT *
FROM superstore
WHERE region = 'West';

-- 4. Find orders with sales greater than 500
SELECT *
FROM superstore
WHERE sales > 500;

-- 5. Find orders with profit greater than 100
SELECT *
FROM superstore
WHERE profit > 100;

-- 6. Find loss-making records
SELECT *
FROM superstore
WHERE profit < 0;

-- 7. Find records with zero discount
SELECT *
FROM superstore
WHERE discount = 0;

-- 8. Find records with discount greater than 20%
SELECT *
FROM superstore
WHERE discount > 0.20;

-- 9. Find orders from 2017
SELECT *
FROM superstore
WHERE year = 2017;

-- 10. Find orders from January
SELECT *
FROM superstore
WHERE month = 1;

-- 11. Find orders from Technology or Furniture
SELECT *
FROM superstore
WHERE category IN ('Technology', 'Furniture');

-- 12. Find orders with sales between 100 and 500
SELECT *
FROM superstore
WHERE sales BETWEEN 100 AND 500;

-- 13. Find customers whose names start with A
SELECT *
FROM superstore
WHERE customer_name LIKE 'A%';

-- 14. Find products containing Chair
SELECT *
FROM superstore
WHERE product_name LIKE '%Chair%';

-- 15. Find orders from the East region with profit above 100
SELECT *
FROM superstore
WHERE region = 'East'
AND profit > 100;

-- 16. Sort sales from highest to lowest
SELECT *
FROM superstore
ORDER BY sales DESC;

-- 17. Find top 10 highest sales records
SELECT *
FROM superstore
ORDER BY sales DESC
LIMIT 10;

-- 18. Find top 10 lowest profit records
SELECT *
FROM superstore
ORDER BY profit ASC
LIMIT 10;