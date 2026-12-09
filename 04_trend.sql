
-- 1. Daily SLA compliance for all 28 days
SELECT
    order_date,
    COUNT(*) AS delivered_orders,
    ROUND(
        100.0 * SUM(within_sla) / COUNT(*), 2
    ) AS compliance_pct
FROM orders
WHERE status = 'Delivered'
GROUP BY order_date
ORDER BY order_date;


-- 2. First seven days
SELECT
    COUNT(*) AS delivered_orders,
    ROUND(
        100.0 * SUM(within_sla) / COUNT(*), 2
    ) AS first_7_days_pct
FROM orders
WHERE status = 'Delivered'
  AND order_date BETWEEN '2026-10-05' AND '2026-10-11';


-- 3. Last seven days
SELECT
    COUNT(*) AS delivered_orders,
    ROUND(
        100.0 * SUM(within_sla) / COUNT(*), 2
    ) AS last_7_days_pct
FROM orders
WHERE status = 'Delivered'
  AND order_date BETWEEN '2026-10-26' AND '2026-11-01';
