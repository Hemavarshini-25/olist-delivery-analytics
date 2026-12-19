-- Creates the 7 remaining Olist tables (customers and orders are in 01).
-- Order matters: parent tables first, then tables that reference them.
USE olist;

CREATE TABLE IF NOT EXISTS sellers (
    seller_id              CHAR(32) PRIMARY KEY,
    seller_zip_code_prefix CHAR(5),
    seller_city            VARCHAR(100),
    seller_state           CHAR(2)
);

CREATE TABLE IF NOT EXISTS products (
    product_id                 CHAR(32) PRIMARY KEY,
    product_category_name      VARCHAR(100),
    product_name_length        INT,
    product_description_length INT,
    product_photos_qty         INT,
    product_weight_g           INT,
    product_length_cm          INT,
    product_height_cm          INT,
    product_width_cm           INT
);

CREATE TABLE IF NOT EXISTS category_translation (
    product_category_name         VARCHAR(100) PRIMARY KEY,
    product_category_name_english VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS order_items (
    order_id            CHAR(32) NOT NULL,
    order_item_id       INT      NOT NULL,
    product_id          CHAR(32) NOT NULL,
    seller_id           CHAR(32) NOT NULL,
    shipping_limit_date DATETIME,
    price               DECIMAL(10,2),
    freight_value       DECIMAL(10,2),
    PRIMARY KEY (order_id, order_item_id),
    FOREIGN KEY (order_id)   REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (seller_id)  REFERENCES sellers(seller_id)
);

CREATE TABLE IF NOT EXISTS order_payments (
    order_id             CHAR(32) NOT NULL,
    payment_sequential   INT      NOT NULL,
    payment_type         VARCHAR(20),
    payment_installments INT,
    payment_value        DECIMAL(10,2),
    PRIMARY KEY (order_id, payment_sequential),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE TABLE IF NOT EXISTS order_reviews (
    review_pk               INT AUTO_INCREMENT PRIMARY KEY,  -- review_id repeats, so we add our own key
    review_id               CHAR(32),
    order_id                CHAR(32) NOT NULL,
    review_score            TINYINT,
    review_comment_title    VARCHAR(255),
    review_comment_message  TEXT,
    review_creation_date    DATETIME,
    review_answer_timestamp DATETIME,
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

CREATE TABLE IF NOT EXISTS geolocation (
    geolocation_pk              INT AUTO_INCREMENT PRIMARY KEY,  -- many rows per zip, no natural key
    geolocation_zip_code_prefix CHAR(5),
    geolocation_lat             DECIMAL(10,8),
    geolocation_lng             DECIMAL(11,8),
    geolocation_city            VARCHAR(100),
    geolocation_state           CHAR(2)
);
