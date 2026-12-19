-- Creates the two core tables: customers and orders.
-- Parent table (customers) is created before the child (orders) that references it.
USE olist;

CREATE TABLE IF NOT EXISTS customers (
    customer_id              CHAR(32)     PRIMARY KEY,
    customer_unique_id       CHAR(32)     NOT NULL,   -- the real person; customer_id is new per order
    customer_zip_code_prefix CHAR(5),                  -- text, so leading zeros are kept
    customer_city            VARCHAR(100),
    customer_state           CHAR(2)
);

CREATE TABLE IF NOT EXISTS orders (
    order_id                      CHAR(32)    PRIMARY KEY,
    customer_id                   CHAR(32)    NOT NULL,
    order_status                  VARCHAR(20),
    order_purchase_timestamp      DATETIME,
    order_approved_at             DATETIME,
    order_delivered_carrier_date  DATETIME,
    order_delivered_customer_date DATETIME,            -- NULL = not delivered (yet)
    order_estimated_delivery_date DATETIME,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);
