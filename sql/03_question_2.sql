-- QUESTION 2: Customer spending analysis
-- Identify customers with at least 5 completed orders
-- and total spending above ₦1,500,000.

WITH customer_summary AS (
    SELECT
        c.customer_id,
        c.customer_name,
        COUNT(o.order_id) AS completed_orders,
        COALESCE(SUM(o.total_amount), 0) AS total_spent,
        CASE
            WHEN COALESCE(SUM(o.total_amount), 0) > 1500000
                THEN 'High'
            WHEN COALESCE(SUM(o.total_amount), 0) >= 500000
                THEN 'Medium'
            ELSE 'Low'
        END AS spending_category
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
        AND o.order_status = 'Completed'
    GROUP BY c.customer_id, c.customer_name
),
qualified_customers AS (
    SELECT *
    FROM customer_summary
    WHERE completed_orders >= 5
      AND total_spent > 1500000
)
SELECT
    COUNT(*) AS qualifying_customers,
    (ARRAY_AGG(customer_name ORDER BY total_spent DESC))[1]
        AS highest_spending_customer,
    MAX(total_spent) AS highest_spending_amount
FROM qualified_customers;

-- QUESTION 2: Using HAVING to filter qualifying customers

SELECT
    c.customer_id,
    c.customer_name,
    COUNT(o.order_id) AS completed_orders,
    SUM(o.total_amount) AS total_spent,
    CASE
        WHEN SUM(o.total_amount) > 1500000 THEN 'High'
        WHEN SUM(o.total_amount) >= 500000 THEN 'Medium'
        ELSE 'Low'
    END AS spending_category
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_status = 'Completed'
GROUP BY c.customer_id, c.customer_name
HAVING COUNT(o.order_id) >= 5
   AND SUM(o.total_amount) > 1500000
ORDER BY total_spent DESC;