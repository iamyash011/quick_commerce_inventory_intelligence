-- Business Question: Which products are most frequently bought together in the same order (basket affinity)?
-- Why it matters: Bundling high-affinity products boosts AOV, improves shelf placement decisions, and is the core of the FMCG brand insights product.
-- Output: One row per product pair with co-occurrence count.

WITH top_products AS (
    -- Limit to top 500 products to make self-join computationally feasible
    SELECT product_id
    FROM read_csv_auto('../datasets/order_products__prior.csv')
    GROUP BY product_id
    ORDER BY COUNT(*) DESC
    LIMIT 500
),
filtered_orders AS (
    SELECT op.order_id, op.product_id
    FROM read_csv_auto('../datasets/order_products__prior.csv') op
    JOIN top_products tp ON op.product_id = tp.product_id
),
product_pairs AS (
    SELECT 
        o1.product_id AS product_a,
        o2.product_id AS product_b,
        COUNT(*) AS co_occurrence_count
    FROM filtered_orders o1
    JOIN filtered_orders o2 
        ON o1.order_id = o2.order_id 
        AND o1.product_id < o2.product_id
    GROUP BY o1.product_id, o2.product_id
)
SELECT 
    p1.product_name AS product_a_name,
    p2.product_name AS product_b_name,
    pp.co_occurrence_count
FROM product_pairs pp
JOIN read_csv_auto('../datasets/products.csv') p1 ON pp.product_a = p1.product_id
JOIN read_csv_auto('../datasets/products.csv') p2 ON pp.product_b = p2.product_id
WHERE pp.co_occurrence_count > 500
ORDER BY pp.co_occurrence_count DESC;
