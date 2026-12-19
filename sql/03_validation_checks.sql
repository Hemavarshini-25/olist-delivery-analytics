-- Validation after loading the CSVs (done with notebooks/01_load_data.ipynb).
USE olist;

-- 1. Column names per table: compare against the CSV headers to catch typos.
SELECT table_name, GROUP_CONCAT(column_name ORDER BY ordinal_position) AS cols
FROM information_schema.columns
WHERE table_schema = 'olist'
GROUP BY table_name;

-- 2. Row counts: every row should match its expected value.
SELECT 'customers' AS tbl, COUNT(*) AS n, 99441 AS expected FROM customers
UNION ALL SELECT 'orders',               COUNT(*),  99441  FROM orders
UNION ALL SELECT 'order_items',          COUNT(*), 112650  FROM order_items
UNION ALL SELECT 'order_payments',       COUNT(*), 103886  FROM order_payments
UNION ALL SELECT 'order_reviews',        COUNT(*),  99224  FROM order_reviews
UNION ALL SELECT 'products',             COUNT(*),  32951  FROM products
UNION ALL SELECT 'sellers',              COUNT(*),   3095  FROM sellers
UNION ALL SELECT 'geolocation',          COUNT(*), 1000163 FROM geolocation
UNION ALL SELECT 'category_translation', COUNT(*),     71  FROM category_translation;
