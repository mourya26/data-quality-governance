USE DATABASE DATA_GOVERNANCE_DB;
USE SCHEMA GOVERNANCE;

-- Create CDE (Critical Data Elements)
CREATE OR REPLACE TABLE CDE_METADATA (
    table_name STRING,
    column_name STRING,
    rule_type STRING,
    is_critical BOOLEAN
);

INSERT INTO CDE_METADATA VALUES
('CUSTOMERS', 'customer_id', 'NOT_NULL', TRUE),
('CUSTOMERS', 'customer_unique_id', 'NOT_NULL', TRUE),
('ORDERS', 'order_id', 'NOT_NULL', TRUE),
('ORDERS', 'customer_id', 'NOT_NULL', TRUE),
('TRANSACTIONS', 'order_id', 'NOT_NULL', TRUE),
('TRANSACTIONS', 'payment_value', 'RANGE', TRUE);

CREATE OR REPLACE TABLE DATA_QUALITY_ISSUES (
    issue_id INTEGER AUTOINCREMENT,
    table_name STRING,
    column_name STRING,
    issue_type STRING,
    issue_description STRING,
    severity STRING,
    detected_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- NULL customer_id
INSERT INTO STAGING.CUSTOMERS VALUES
(NULL, 'bad_id', '00000', 'unknown', 'NA');

-- Negative payment
INSERT INTO STAGING.TRANSACTIONS VALUES
('fake_order', 1, 'credit_card', 1, -500);


INSERT INTO DATA_QUALITY_ISSUES
(table_name, column_name, issue_type, issue_description, severity)

SELECT
'CUSTOMERS',
'customer_id',
'NULL_CHECK',
'Customer ID is NULL',
'HIGH'
FROM STAGING.CUSTOMERS
WHERE customer_id IS NULL;

--Negative payment check
INSERT INTO DATA_QUALITY_ISSUES
(table_name, column_name, issue_type, issue_description, severity)

SELECT
'TRANSACTIONS',
'payment_value',
'RANGE_CHECK',
'Payment value is negative',
'HIGH'
FROM STAGING.TRANSACTIONS
WHERE payment_value < 0;

-- Broken relationship check
INSERT INTO DATA_QUALITY_ISSUES
(table_name, column_name, issue_type, issue_description, severity)

SELECT
'TRANSACTIONS',
'order_id',
'FK_CHECK',
'Payment without valid order',
'HIGH'
FROM STAGING.TRANSACTIONS t
LEFT JOIN STAGING.ORDERS o
ON t.order_id = o.order_id
WHERE o.order_id IS NULL

SELECT * FROM DATA_QUALITY_ISSUES;