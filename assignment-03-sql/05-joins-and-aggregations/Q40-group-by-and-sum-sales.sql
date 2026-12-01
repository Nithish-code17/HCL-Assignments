-- Q40: GROUP BY and SUM
SELECT product_name, CAST(SUM(amount) AS DECIMAL(12,2)) AS total_sales_amount
FROM sales
GROUP BY product_name
ORDER BY product_name;
