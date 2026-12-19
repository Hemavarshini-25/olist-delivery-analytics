-- Q: Does a missing delivery date always mean the order is undelivered?
-- Finding: 8 'delivered' orders have no delivery date, and 6 'canceled'
--          orders do have one.
-- Rule used in all later delivery analysis: status = 'delivered' AND a delivery
--          date is present (96,470 orders).
USE olist;

SELECT
    order_status,
    COUNT(*) AS orders,
    SUM(CASE WHEN order_delivered_customer_date IS NULL THEN 1 ELSE 0 END) AS no_delivery_date,
    ROUND(100 * AVG(order_delivered_customer_date IS NULL), 2)              AS pct_missing
FROM orders
GROUP BY order_status
ORDER BY orders DESC;

-- The 8 anomalies: marked delivered, but no delivery date.
SELECT order_id, order_status, order_purchase_timestamp, order_delivered_carrier_date
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NULL;
