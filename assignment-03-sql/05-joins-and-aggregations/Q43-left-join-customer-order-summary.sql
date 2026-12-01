-- Q43: LEFT JOIN, COUNT and SUM
SELECT c.customer_name,
       COUNT(o.order_id) AS order_count,
       CAST(COALESCE(SUM(o.amount), 0.00) AS DECIMAL(12,2)) AS total_spending
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
GROUP BY c.customer_id, c.customer_name
ORDER BY c.customer_id;
