-- 01_product_performance.sql
-- Product-level sales metrics: units sold, total revenue,
-- and average revenue per order containing each product.

SELECT
    p.product_name,
    SUM(o.quantity) AS units_sold,
    SUM(o.quantity * p.price) AS total_revenue,
    ROUND(
        SUM(o.quantity * p.price) / COUNT(DISTINCT o.id),
        2
    ) AS average_revenue_per_order
FROM orders o
JOIN products p
    ON o.product_id = p.id
GROUP BY p.product_name
ORDER BY total_revenue DESC;
