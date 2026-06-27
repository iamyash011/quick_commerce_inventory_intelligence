-- Business Question: Which products carry the highest risk of stocking out, combining both demand frequency and volatility?
-- Why it matters: Prioritizes which SKUs need active inventory monitoring.
-- Output: One row per product with a composite stockout_risk_score.

WITH base_metrics AS (
    SELECT 
        op.product_id,
        p.product_name,
        COUNT(*) AS total_orders,
        AVG(o.days_since_prior_order) AS mean_days,
        STDDEV(o.days_since_prior_order) AS std_days
    FROM read_csv_auto('../datasets/order_products__prior.csv') op
    JOIN read_csv_auto('../datasets/orders.csv') o ON op.order_id = o.order_id
    JOIN read_csv_auto('../datasets/products.csv') p ON op.product_id = p.product_id
    WHERE o.days_since_prior_order IS NOT NULL
          AND o.eval_set = 'prior'
    GROUP BY op.product_id, p.product_name
    HAVING COUNT(*) >= 100
),
scored_metrics AS (
    SELECT 
        *,
        (std_days / mean_days) AS cv,
        NTILE(100) OVER (ORDER BY total_orders ASC) AS frequency_score,
        NTILE(100) OVER (ORDER BY (std_days / mean_days) ASC) AS volatility_score
    FROM base_metrics
)
SELECT 
    product_id,
    product_name,
    total_orders,
    ROUND(cv, 4) AS cv,
    frequency_score,
    volatility_score,
    ROUND((0.6 * frequency_score) + (0.4 * volatility_score), 2) AS stockout_risk_score,
    CASE 
        WHEN ((0.6 * frequency_score) + (0.4 * volatility_score)) >= 70 THEN 'High Risk'
        WHEN ((0.6 * frequency_score) + (0.4 * volatility_score)) >= 40 THEN 'Medium Risk'
        ELSE 'Low Risk'
    END AS risk_tier
FROM scored_metrics
ORDER BY stockout_risk_score DESC;
