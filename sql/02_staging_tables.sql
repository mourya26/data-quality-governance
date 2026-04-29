USE SCHEMA STAGING;

-- CUSTOMERS
CREATE OR REPLACE TABLE CUSTOMERS (
    customer_id STRING,
    customer_unique_id STRING,
    customer_zip_code_prefix STRING,
    customer_city STRING,
    customer_state STRING
);

-- ORDERS
CREATE OR REPLACE TABLE ORDERS (
    order_id STRING,
    customer_id STRING,
    order_status STRING,
    order_purchase_timestamp STRING,
    order_approved_at STRING,
    order_delivered_carrier_date STRING,
    order_delivered_customer_date STRING,
    order_estimated_delivery_date STRING
);

-- TRANSACTIONS (payments)
CREATE OR REPLACE TABLE TRANSACTIONS (
    order_id STRING,
    payment_sequential INT,
    payment_type STRING,
    payment_installments INT,
    payment_value FLOAT
);

CREATE OR REPLACE STAGE my_stage;