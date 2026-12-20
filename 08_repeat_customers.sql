-- Q: What share of customers ever ordered more than once?
-- Key point: customer_id is generated per ORDER, so it would show 0% repeat
--            customers. customer_unique_id identifies the real person.
-- Result: 3.12% repeat customers by customer_unique_id; 0 repeats by customer_id.
-- Caveat: counts orders of every status; the data covers about 2 years only.
USE olist;

-- Correct: group by the real person
SELECT
    COUNT(*)                             AS people,
    SUM(order_count > 1)                 AS repeat_people,
    ROUND(100 * AVG(order_count > 1), 2) AS repeat_pct
FROM (
    SELECT c.customer_unique_id,
           COUNT(DISTINCT o.order_id) AS order_count
    FROM orders o
    JOIN customers c ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
) t;

-- The trap: group by customer_id (a new ID per order, so repeats are impossible)
SELECT
    COUNT(*)             AS customer_ids,
    SUM(order_count > 1) AS repeat_customer_ids
FROM (
    SELECT customer_id, COUNT(DISTINCT order_id) AS order_count
    FROM orders
    GROUP BY customer_id
) t;
