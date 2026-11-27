-- 02_customer_performance.sql
-- Customer-level order count and revenue.
-- LEFT JOIN keeps customers who have not placed an order.

SELECT
    c.name AS customer,
    COUNT(DISTINCT o.id) AS total_orders,
    COALESCE(SUM(o.quantity * p.price), 0) AS total_revenue
FROM customers c
LEFT JOIN orders o
    ON c.id = o.customer_id
LEFT JOIN products p
    ON o.product_id = p.id
GROUP BY c.id, c.name
ORDER BY total_revenue DESC;
