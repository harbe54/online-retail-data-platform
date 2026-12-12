-- QUESTION 4: Regional Sales Ranking
-- Using Window Functions
-- Only completed orders are included.

WITH regional_sales AS (
    SELECT
        c.region,
        SUM(o.total_amount) AS total_sales
    FROM orders o
    JOIN customers c
        ON o.customer_id = c.customer_id
    WHERE o.order_status = 'Completed'
    GROUP BY c.region
),
ranked_regions AS (
    SELECT
        region,
        total_sales,
        RANK() OVER (ORDER BY total_sales DESC) AS sales_rank
    FROM regional_sales
)
SELECT
    region,
    total_sales,
    sales_rank
FROM ranked_regions
ORDER BY sales_rank;
-- RESULTS:
-- 1st: Accra - ₦521,590,675.19
-- 2nd: Lagos - ₦466,903,695.80
-- 3rd: Abuja - ₦410,006,856.52
-- 4th: London - ₦346,007,257.55
-- 5th: Nairobi - ₦332,300,805.30
-- 6th: Manchester - ₦327,483,138.93
--
-- Conclusion:
-- Lagos recorded the second-highest completed sales
-- with total sales of ₦466,903,695.80.