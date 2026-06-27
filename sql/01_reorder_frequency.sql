-- Business Question: Which product categories have the highest repeat-purchase velocity?
-- Why it matters: High reorder-rate categories need tighter stock control.
-- Output: One row per department + aisle combination showing total orders, reorder count, reorder rate %, and avg number of times the category appears per order.

SELECT 
    d.department,
    a.aisle,
    COUNT(op.order_id) AS total_orders,
    SUM(op.reordered) AS reorder_count,
    ROUND(SUM(op.reordered) * 100.0 / COUNT(op.order_id), 2) AS reorder_rate_pct,
    ROUND(AVG(op.add_to_cart_order), 2) AS avg_cart_position
FROM read_csv_auto('../datasets/order_products__prior.csv') op
JOIN read_csv_auto('../datasets/products.csv') p ON op.product_id = p.product_id
JOIN read_csv_auto('../datasets/aisles.csv') a ON p.aisle_id = a.aisle_id
JOIN read_csv_auto('../datasets/departments.csv') d ON p.department_id = d.department_id
GROUP BY 
    d.department, 
    a.aisle
ORDER BY 
    total_orders DESC;
