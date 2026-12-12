-- QUESTION 5: View for Completed Sales

CREATE OR REPLACE VIEW vw_completed_sales AS
SELECT
    o.order_id,
    o.order_date,
    c.customer_name,
    c.region,
    c.segment,
    p.product_name,
    p.category,
    o.quantity,
    o.total_amount,
    o.sales_channel
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
JOIN products p
    ON o.product_id = p.product_id
WHERE o.order_status = 'Completed';
-- Highest-selling product: Laptop
-- Total completed sales: 735268212.72
-- UPDATE AND ROLLBACK DEMONSTRATION
-- Order ID: 500001
-- Temporary sales_channel: TEST_ROLLBACK
-- ROLLBACK executed successfully.
-- Original sales_channel restored: Mobile
-- CUSTOMER ORDER SUMMARY FUNCTION

CREATE OR REPLACE FUNCTION fn_customer_order_summary(p_customer_id INT)
RETURNS TABLE (
    customer_id INT,
    customer_name VARCHAR(100),
    total_orders BIGINT,
    completed_orders BIGINT,
    total_spent NUMERIC
)
LANGUAGE SQL
AS $$
    SELECT
        c.customer_id,
        c.customer_name,
        COUNT(o.order_id) AS total_orders,
        COUNT(o.order_id) FILTER (
            WHERE o.order_status = 'Completed'
        ) AS completed_orders,
        COALESCE(
            SUM(o.total_amount) FILTER (
                WHERE o.order_status = 'Completed'
            ), 0
        ) AS total_spent
    FROM customers c
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    WHERE c.customer_id = p_customer_id
    GROUP BY c.customer_id, c.customer_name;
$$;
-- FUNCTION TEST
-- Function: fn_customer_order_summary
-- Test customer ID: 1
-- Result: Function executed successfully and returned
-- customer ID, customer name, total orders,
-- completed orders, and total spent.
-- CREATE INDEX ON CUSTOMER_ID

CREATE INDEX IF NOT EXISTS idx_orders_customer_id
ON orders(customer_id);
-- UPDATE AND ROLLBACK DEMONSTRATION

BEGIN;

UPDATE orders
SET sales_channel = 'TEST_ROLLBACK'
WHERE order_id = 500001;

SELECT order_id, sales_channel
FROM orders
WHERE order_id = 500001;

ROLLBACK;

SELECT order_id, sales_channel
FROM orders
WHERE order_id = 500001;
-- TEST CUSTOMER ORDER SUMMARY FUNCTION

SELECT *
FROM fn_customer_order_summary(1);