-- Q: Which destination states have the highest share of late deliveries?
-- Rule: delivered orders with a delivery date; states with fewer than 300
--       orders are excluded (6 of 27 states) because small samples make
--       percentages unstable.
-- Finding: AL (21.4%), MA (17.4%) and SE (15.2%) are worst; SP is 4.5%.
--          RJ is high (12.1%) for a large southeastern state.
USE olist;

WITH delivered AS (
    SELECT
        c.customer_state,
        DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) AS days_vs_estimate,
        DATEDIFF(o.order_delivered_customer_date, o.order_purchase_timestamp)      AS delivery_days
    FROM orders o
    JOIN customers c ON c.customer_id = o.customer_id
    WHERE o.order_status = 'delivered'
      AND o.order_delivered_customer_date IS NOT NULL
),
state_stats AS (
    SELECT
        customer_state,
        COUNT(*)                                  AS orders,
        SUM(days_vs_estimate > 0)                 AS late_orders,
        ROUND(100 * AVG(days_vs_estimate > 0), 2) AS late_pct,
        ROUND(AVG(delivery_days), 1)              AS avg_delivery_days,
        ROUND(AVG(days_vs_estimate), 1)           AS avg_days_vs_estimate
    FROM delivered
    GROUP BY customer_state
    HAVING COUNT(*) >= 300
)
SELECT
    RANK() OVER (ORDER BY late_pct DESC) AS late_rank,
    customer_state, orders, late_orders, late_pct,
    avg_delivery_days, avg_days_vs_estimate
FROM state_stats
ORDER BY late_rank;
