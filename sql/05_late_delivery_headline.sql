-- Q: What share of delivered orders arrive after the promised date?
-- Rule: status = 'delivered' AND delivery date present (96,470 orders).
--       Compares DATES only (DATEDIFF), so an order delivered at 3 PM on the
--       promised day counts as on time.
-- Result: 6,534 late orders = 6.77%.
USE olist;

WITH delivered_orders AS (
    SELECT
        DATEDIFF(order_delivered_customer_date, order_estimated_delivery_date) AS days_vs_estimate,
        DATEDIFF(order_delivered_customer_date, order_purchase_timestamp)      AS delivery_days
    FROM orders
    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
)
SELECT
    COUNT(*)                                  AS total_orders,
    SUM(days_vs_estimate > 0)                 AS late_orders,
    ROUND(100 * AVG(days_vs_estimate > 0), 2) AS late_pct,
    ROUND(AVG(delivery_days), 1)              AS avg_delivery_days,
    MAX(delivery_days)                        AS slowest_delivery_days
FROM delivered_orders;

-- ------------------------------------------------------------
-- Comparison: my first, flawed version (compares full timestamps).
-- It gives 8.11% because orders delivered later on the promised day count as
-- late. Kept only to show why the DATEDIFF version above is the correct one.
-- ------------------------------------------------------------
SELECT
    COUNT(*) AS total_orders,
    SUM(order_delivered_customer_date > order_estimated_delivery_date) AS late_orders_timestamp,
    ROUND(100 * AVG(order_delivered_customer_date > order_estimated_delivery_date), 2) AS late_pct_timestamp
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;
