-- Business Question: How should we prioritize inventory investment across products?
-- Why it matters: ABC analysis lets ops teams focus premium shelf space and safety stock on what actually moves.
-- Output: One row per product with cumulative order share %, ABC tier, and estimated revenue proxy (synthetic).

WITH product_volume AS (
    SELECT 
        op.product_id,
        p.product_name,
        d.department,
        COUNT(*) AS total_orders
    FROM read_csv_auto('../datasets/order_products__prior.csv') op
    JOIN read_csv_auto('../datasets/products.csv') p ON op.product_id = p.product_id
    JOIN read_csv_auto('../datasets/departments.csv') d ON p.department_id = d.department_id
    GROUP BY op.product_id, p.product_name, d.department
),
synthetic_revenue AS (
    SELECT 
        *,
        CASE 
            WHEN department = 'meat seafood' THEN 8.50
            WHEN department = 'dairy eggs' THEN 4.20
            WHEN department = 'produce' THEN 2.80
            WHEN department = 'deli' THEN 6.00
            WHEN department = 'bakery' THEN 3.50
            WHEN department = 'frozen' THEN 4.00
            WHEN department = 'beverages' THEN 3.20
            WHEN department = 'snacks' THEN 2.50
            WHEN department = 'pantry' THEN 3.80
            WHEN department = 'personal care' THEN 5.50
            ELSE 3.00
        END AS dept_avg_unit_value
    FROM product_volume
),
revenue_calc AS (
    SELECT 
        product_name,
        department,
        total_orders,
        total_orders * dept_avg_unit_value AS estimated_revenue
    FROM synthetic_revenue
),
cumulative_calc AS (
    SELECT 
        *,
        SUM(estimated_revenue) OVER (ORDER BY estimated_revenue DESC) AS running_total_revenue,
        SUM(estimated_revenue) OVER () AS grand_total_revenue
    FROM revenue_calc
)
SELECT 
    product_name,
    department,
    total_orders,
    ROUND(estimated_revenue, 2) AS estimated_revenue,
    ROUND((running_total_revenue / grand_total_revenue) * 100, 2) AS cumulative_pct,
    CASE 
        WHEN (running_total_revenue / grand_total_revenue) <= 0.80 THEN 'A'
        WHEN (running_total_revenue / grand_total_revenue) <= 0.95 THEN 'B'
        ELSE 'C'
    END AS abc_tier
FROM cumulative_calc
ORDER BY estimated_revenue DESC;
