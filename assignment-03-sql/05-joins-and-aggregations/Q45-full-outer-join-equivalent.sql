-- Q45: FULL OUTER JOIN equivalent using LEFT JOIN and UNION ALL.
SELECT c.customer_id,
       c.customer_name,
       o.order_id,
       o.amount AS order_amount
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id

UNION ALL

SELECT c.customer_id,
       c.customer_name,
       o.order_id,
       o.amount AS order_amount
FROM orders AS o
LEFT JOIN customers AS c
    ON c.customer_id = o.customer_id
WHERE c.customer_id IS NULL
ORDER BY customer_id, order_id;
