
-- 1. Overall SLA compliance (10 minutes or less)
SELECT
    COUNT(*) AS delivered_orders,
    SUM(within_sla) AS within_sla_orders,
    ROUND(100.0 * SUM(within_sla) / COUNT(*), 2)
        AS overall_compliance_pct
FROM orders
WHERE status = 'Delivered';


-- 2. Strictly under 10 minutes (not including 10)
SELECT
    COUNT(*) AS delivered_orders,
    SUM(CASE WHEN delivery_minutes < 10 THEN 1 ELSE 0 END)
        AS under_10_orders,
    ROUND(
        100.0 * SUM(CASE WHEN delivery_minutes < 10 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS strictly_under_10_pct
FROM orders
WHERE status = 'Delivered';


-- 3. SLA compliance by city
SELECT
    d.city,
    COUNT(*) AS delivered_orders,
    ROUND(100.0 * SUM(o.within_sla) / COUNT(*), 2)
        AS compliance_pct
FROM orders o
INNER JOIN dark_stores d
    ON o.store_id = d.store_id
WHERE o.status = 'Delivered'
GROUP BY d.city
ORDER BY compliance_pct DESC;


-- 4. SLA compliance by cluster
SELECT
    d.cluster,
    COUNT(*) AS delivered_orders,
    ROUND(100.0 * SUM(o.within_sla) / COUNT(*), 2)
        AS compliance_pct
FROM orders o
INNER JOIN dark_stores d
    ON o.store_id = d.store_id
WHERE o.status = 'Delivered'
GROUP BY d.cluster
ORDER BY compliance_pct ASC;


-- 5. SLA compliance by hour band
SELECT
    h.band,
    COUNT(*) AS delivered_orders,
    ROUND(100.0 * SUM(o.within_sla) / COUNT(*), 2)
        AS compliance_pct
FROM orders o
INNER JOIN hour_bands h
    ON STRFTIME('%H', o.order_ts) = h.hour_text
WHERE o.status = 'Delivered'
GROUP BY h.band
ORDER BY compliance_pct ASC;


-- 6. SLA compliance by product category
SELECT
    category,
    COUNT(*) AS delivered_orders,
    ROUND(100.0 * SUM(within_sla) / COUNT(*), 2)
        AS compliance_pct
FROM orders
WHERE status = 'Delivered'
GROUP BY category
HAVING COUNT(*) > 1000
ORDER BY compliance_pct ASC;


-- 7. Orders handled by each store (including stores with zero orders)
SELECT
    d.store_id,
    d.store_name,
    d.cluster,
    COUNT(o.order_id) AS orders_handled
FROM dark_stores d
LEFT JOIN orders o
    ON d.store_id = o.store_id
GROUP BY
    d.store_id,
    d.store_name,
    d.cluster
ORDER BY orders_handled ASC;
