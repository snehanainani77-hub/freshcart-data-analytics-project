-- FreshCart (Project 1) tables. Works in MySQL 8 and SQLite.
-- 1) Run this file.  2) Import p1_products.csv into products.
-- 3) Import YOUR cleaned orders file (from Part B) into orders.
--    MySQL Workbench: right-click the table > Table Data Import Wizard.
--    DB Browser for SQLite: File > Import > Table from CSV file.

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;

CREATE TABLE products (
  product_id    VARCHAR(10)  PRIMARY KEY,
  product_name  VARCHAR(100) NOT NULL,
  category      VARCHAR(50)  NOT NULL,
  cost_price    DECIMAL(10,2) NOT NULL
);

CREATE TABLE orders (
  order_id        VARCHAR(12)  PRIMARY KEY,
  order_date      DATE         NOT NULL,   -- YYYY-MM-DD
  customer_id     VARCHAR(10)  NOT NULL,
  customer_name   VARCHAR(100) NOT NULL,
  city            VARCHAR(30)  NOT NULL,
  category        VARCHAR(50)  NOT NULL,
  product_name    VARCHAR(100) NOT NULL,
  quantity        INT          NOT NULL,
  unit_price      DECIMAL(10,2) NOT NULL,
  discount_pct    DECIMAL(5,2) NOT NULL DEFAULT 0,
  payment_mode    VARCHAR(10)  NOT NULL,   -- UPI, Card or COD
  delivery_status VARCHAR(12)  NOT NULL    -- Delivered, Cancelled or Returned
);
