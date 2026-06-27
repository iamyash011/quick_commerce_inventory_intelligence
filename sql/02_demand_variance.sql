-- Business Question: Which products have erratic (high-variance) demand vs stable, predictable demand?
-- Why it matters: High-variance products need larger safety stock buffers; stable ones can be managed with lean inventory.
-- Output: One row per product with its avg order count per week, standard deviation, and coefficient of variation (CV).

WITH order_weeks AS (
    -- In Instacart dataset, we don't have exact dates. We calculate variance on days_since_prior_order for simplicity
    SELECT 
        op.product_id,
        p.product_name,
        d.department,
        o.days_since_prior_order
    FROM read_csv_auto('../datasets/order_products__prior.csv') op
    JOIN read_csv_auto('../datasets/orders.csv') o ON op.order_id = o.order_id
    JOIN read_csv_auto('../datasets/products.csv') p ON op.product_id = p.product_id
    JOIN read_csv_auto('../datasets/departments.csv') d ON p.department_id = d.department_id
    WHERE o.days_since_prior_order IS NOT NULL
          AND o.eval_set = 'prior'
)
SELECT 
    product_id,
    product_name,
    department,
    COUNT(*) AS total_reorders,
    ROUND(AVG(days_since_prior_order), 2) AS mean_days_between_orders,
    ROUND(STDDEV(days_since_prior_order), 2) AS stddev_days,
    ROUND(STDDEV(days_since_prior_order) / AVG(days_since_prior_order), 4) AS coefficient_of_variation
FROM order_weeks
GROUP BY 
    product_id,
    product_name,
    department
HAVING 
    COUNT(*) >= 100 -- Only products with enough data history
ORDER BY 
    coefficient_of_variation DESC;
