-- SQL CAPSTONE PROJECT SETUP
-- PostgreSQL / pgAdmin

DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

CREATE TABLE customers
(
    customer_id   INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    region        VARCHAR(50),
    segment       VARCHAR(50),
    signup_date   DATE
);

CREATE TABLE products
(
    product_id   INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category     VARCHAR(50),
    unit_price   NUMERIC(12,2)
);

CREATE TABLE orders
(
    order_id      BIGINT PRIMARY KEY,
    order_date    DATE NOT NULL,
    customer_id   INT NOT NULL,
    product_id    INT NOT NULL,
    quantity      INT,
    unit_price    NUMERIC(12,2),
    discount_rate NUMERIC(5,2),
    total_amount  NUMERIC(14,2),
    order_status  VARCHAR(30),
    sales_channel VARCHAR(30),

    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id)
        REFERENCES customers(customer_id),

    CONSTRAINT fk_orders_product
        FOREIGN KEY (product_id)
        REFERENCES products(product_id)
);

-- IMPORT USING PGADMIN:
-- customers -> SQL_Project_Customers.csv
-- products  -> SQL_Project_Products.csv
-- orders    -> SQL_Project_Orders.csv

-- VALIDATE AFTER IMPORT
SELECT COUNT(*) AS customer_rows FROM customers;
SELECT COUNT(*) AS product_rows FROM products;
SELECT COUNT(*) AS order_rows FROM orders;