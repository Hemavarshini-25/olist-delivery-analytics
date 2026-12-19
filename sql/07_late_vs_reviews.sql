-- Q: Do late deliveries get worse reviews, and does it get worse the later they are?
-- Rule: delivered orders with a delivery date; lateness = DATEDIFF vs the estimate
--       (dates only). Reviews are collapsed to ONE score per order first, because
--       some orders have more than one review and a plain join would count them twice.
-- Finding: on time 4.29 | 1-3 days late 3.29 | 4-7 days late 2.11 | 8+ days late 1.70
-- Caveat: only reviewed orders are included; association, not proof of cause.
USE olist;

SELECT
    CASE
        WHEN DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) <= 0 THEN '1. On time'
        WHEN DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) <= 3 THEN '2. 1-3 days late'
        WHEN DATEDIFF(o.order_delivered_customer_date, o.order_estimated_delivery_date) <= 7 THEN '3. 4-7 days late'
        ELSE '4. 8+ days late'
    END AS bucket,
    COUNT(*)                          AS orders,
    ROUND(AVG(r.score), 2)            AS avg_review,
    ROUND(100 * AVG(r.score <= 2), 1) AS pct_bad_reviews
FROM orders o
JOIN (
    SELECT order_id, AVG(review_score) AS score
    FROM order_reviews
    GROUP BY order_id
) r ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY bucket
ORDER BY bucket;
