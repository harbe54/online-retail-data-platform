-- QUESTION 1: Completed online sales in Lagos and Abuja
-- Period: January 1 – June 30, 2026
-- Channels: Web and Mobile
-- Result: ₦118,392,967.67 from 303 orders
SELECT
    SUM(o.total_amount) AS total_sales,
    COUNT(o.order_id) AS total_orders
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
WHERE o.order_status = 'Completed'
    AND c.region IN ('Lagos', 'Abuja')
    AND o.order_date >= '2026-01-01'
    AND o.order_date < '2026-07-01'
    AND o.sales_channel IN ('Web', 'Mobile');