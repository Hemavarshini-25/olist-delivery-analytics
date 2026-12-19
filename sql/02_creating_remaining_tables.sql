USE OLIST;

CREATE TABLE SELLERS(
SELLER_ID   CHAR(32)   PRIMARY KEY,
SELLER_ZIP_CODE_PREFIX   CHAR(5),
SELLER_CITY   VARCHAR(100),
SELLER_STATE  CHAR(2)
);

CREATE TABLE PRODUCTS(
PRODUCT_ID    CHAR(32)  PRIMARY KEY,
PRODUCT_CATEGORY_NAME   VARCHAR(200),
PRODUCT_NAME_LENGTH     INT,
PRODUCT_DESCRIPTION_LENGTH   INT,
PRODUCT_PHOTOS_QTY      INT,
PRODUCT_WEIGHT_G        INT,
PRODUCT_LENGTH_CM       INT,
PRODUCT_HEIGHT_CM       INT,
PRODUCT_WIDTH_CM        INT
);

CREATE TABLE CATEGORY_TRANSLATION(
PRODUCT_CATEGORY_NAME   VARCHAR(100)  PRIMARY KEY,
PRODUCT_CATEGORY_NAME_ENGLISH    VARCHAR(100)
);

CREATE TABLE ORDER_ITEMS(
ORDER_ID   CHAR(32) NOT NULL,
ORDER_ITEM_ID   INT   NOT NULL,
PRODUCT_ID      CHAR(32) NOT NULL,
SELLER_ID       CHAR(32) NOT NULL,
SHIPPING_LIMIT_DATE   DATETIME,
PRICE  DECIMAL(10,2),
FREIGHT_VALUE DECIMAL(10,2),
PRIMARY KEY(ORDER_ID, ORDER_ITEM_ID),
FOREIGN KEY(ORDER_ID) REFERENCES ORDERS(ORDER_ID),
FOREIGN KEY(PRODUCT_ID) REFERENCES PRODUCT(PRODUCT_ID),
FOREIGN KEY(SELLER_ID) REFERENCES SELLERS(SELLER_ID)
);

CREATE TABLE ORDER_PAYMENTS(
ORDER_ID   CHAR(32)  NOT NULL,
PAYMENT_SEQUENTIAL INT NOT NULL,
PAYMENT_TYPE  VARCHAR(20),
PAYMENT_INSTALLMENTS INT,
PAYMENT_VALUE  DECIMAL(10,2),
PRIMARY KEY(ORDER_ID, PAYMENT_SEQUENTIAL),
FOREIGN KEY(ORDER_ID) REFERENCES ORDERS(ORDER_ID)
);

CREATE TABLE order_reviews (
review_pk               INT AUTO_INCREMENT PRIMARY KEY,
review_id               CHAR(32),
order_id                CHAR(32) NOT NULL,
review_score            TINYINT,
review_comment_title    VARCHAR(255),
review_comment_message  TEXT,
review_creation_date    DATETIME,
review_answer_timestamp DATETIME,
FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE TABLE geolocation (
geolocation_pk              INT AUTO_INCREMENT PRIMARY KEY,
geolocation_zip_code_prefix CHAR(5),
geolocation_lat             DECIMAL(10,8),
geolocation_lng             DECIMAL(11,8),
geolocation_city            VARCHAR(100),
geolocation_state           CHAR(2)
);


SHOW TABLES;

use olist;
describe orders;

USE olist;

ALTER TABLE orders CHANGE ordeer_status order_status VARCHAR(20);
ALTER TABLE orders CHANGE order_purchased_timestamp order_purchase_timestamp DATETIME;

DESCRIBE orders;

SELECT table_name, GROUP_CONCAT(column_name ORDER BY ordinal_position) AS cols
FROM information_schema.columns
WHERE table_schema = 'olist'
GROUP BY table_name;

USE olist;
SHOW TABLES;
SELECT COUNT(*) FROM product;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM order_items;


SELECT COUNT(*) FROM customers;   -- expect 99441
SELECT COUNT(*) FROM orders;      -- expect 0

SELECT COUNT(*) FROM orders;

USE olist;
SHOW TABLES;
SELECT COUNT(*) FROM product;
SELECT COUNT(*) FROM products;
SELECT COUNT(*) FROM order_items;

DROP TABLE products;

USE olist;
SELECT COUNT(*) FROM products;
SHOW CREATE TABLE order_items;

USE olist;
SELECT 'orders' AS tbl, COUNT(*) AS n FROM orders
UNION ALL SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items;

SELECT COUNT(DISTINCT order_id) FROM order_items;
DESCRIBE order_payments;

ALTER TABLE order_payments CHANGE payment_values payment_value DECIMAL(10,2);

USE olist;
SELECT 'customers' AS tbl, COUNT(*) AS n FROM customers
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL SELECT 'order_payments', COUNT(*) FROM order_payments
UNION ALL SELECT 'order_reviews', COUNT(*) FROM order_reviews
UNION ALL SELECT 'products', COUNT(*) FROM products
UNION ALL SELECT 'sellers', COUNT(*) FROM sellers
UNION ALL SELECT 'geolocation', COUNT(*) FROM geolocation
UNION ALL SELECT 'category_translation', COUNT(*) FROM category_translation;