-- Q21: Find Products by Category and Name Pattern
SELECT product_name, category, price
FROM products
WHERE category IN ('Laptop', 'Mobile')
  AND product_name LIKE '%Pro%'
ORDER BY product_id;
