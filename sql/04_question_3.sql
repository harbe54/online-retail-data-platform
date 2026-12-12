-- QUESTION 3: Average Order Value by Product Category
-- Using CTEs and subqueries
-- Only completed orders are included.

WITH category_sales AS (
    SELECT
        p.category,
        COUNT(o.order_id) AS total_orders,
        SUM(o.total_amount) AS total_sales,
        AVG(o.total_amount) AS average_order_value
    FROM orders o
    JOIN products p
        ON o.product_id = p.product_id
    WHERE o.order_status = 'Completed'
    GROUP BY p.category
)
SELECT
    category,
    total_orders,
    total_sales,
    average_order_value
FROM category_sales
ORDER BY average_order_value DESC;
-- RESULTS:
-- Technology: ₦717,582.74 average order value
-- Furniture: ₦525,573.69 average order value
-- Accessories: ₦103,454.11 average order value
-- Office Supplies: ₦25,968.80 average order value
--
-- Conclusion:
-- Technology has the highest average order value.