
-- 1. Find stores located in Mumbai
SELECT *
FROM dark_stores
WHERE city = 'Mumbai';


-- 2. List all unique clusters
SELECT DISTINCT cluster
FROM dark_stores
ORDER BY cluster;


-- 3. Find store names starting with Powai
SELECT store_id, store_name, city, cluster
FROM dark_stores
WHERE store_name LIKE 'Powai%';


-- 4. Find the five slowest delivered orders
SELECT order_id, delivery_minutes
FROM orders
WHERE status = 'Delivered'
ORDER BY delivery_minutes DESC, order_id ASC
LIMIT 5;


-- 5. Find orders placed between 11:00 and 15:00
SELECT order_id, order_ts
FROM orders
WHERE CAST(STRFTIME('%H', order_ts) AS INTEGER)
      BETWEEN 11 AND 15;


-- 6. Find orders with missing delivery time
SELECT order_id, status, delivery_minutes
FROM orders
WHERE delivery_minutes IS NULL;


-- 7. Calculate minutes over the 10-minute SLA
SELECT
    order_id,
    delivery_minutes,
    delivery_minutes - 10 AS minutes_over_sla
FROM orders
WHERE status = 'Delivered'
ORDER BY minutes_over_sla DESC;
