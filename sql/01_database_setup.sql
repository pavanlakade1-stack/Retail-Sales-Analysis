CREATE DATABASE IF NOT EXISTS retail_sales_analysis;
USE retail_sales_analysis;
SELECT DATABASE();

CREATE TABLE IF NOT EXISTS superstore_orders (
    row_id INT PRIMARY KEY,
    order_id VARCHAR(30),
    order_date DATE,
    ship_date DATE,
    ship_mode VARCHAR(30),
    customer_id VARCHAR(20),
    customer_name VARCHAR(100),
    segment VARCHAR(30),
    country_region VARCHAR(50),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    region VARCHAR(30),
    product_id VARCHAR(30),
    category VARCHAR(50),
    sub_category VARCHAR(50),
    product_name VARCHAR(500),
    sales DECIMAL(12,4),
    quantity INT,
    discount DECIMAL(5,4),
    profit DECIMAL(12,4)
);

SHOW TABLES;
DESCRIBE superstore_orders;
SELECT COUNT(*) FROM superstore_orders;
SELECT COUNT(*) FROM superstore_orders;
SHOW VARIABLES LIKE 'local_infile';
SET GLOBAL local_infile = 1;
SHOW VARIABLES LIKE 'local_infile';
SELECT COUNT(*) FROM superstore_orders;

LOAD DATA LOCAL INFILE
'C:/Users/pavan/OneDrive/Desktop/Retail-Sales-Analysis/data/superstore_orders_utf8.csv'
INTO TABLE superstore_orders
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ','
OPTIONALLY ENCLOSED BY '"'
ESCAPED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;

USE retail_sales_analysis;
SHOW VARIABLES LIKE 'local_infile';

SELECT COUNT(*) AS total_records
FROM superstore_orders;

SET GLOBAL local_infile = 0;
SHOW VARIABLES LIKE 'local_infile';