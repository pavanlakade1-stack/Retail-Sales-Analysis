USE retail_sales_analysis;

-- 1. Validate total records

SELECT COUNT(*) AS total_records
FROM superstore_orders;

-- 2. Preview imported data

SELECT *
FROM superstore_orders
ORDER BY row_id
LIMIT 10;

-- 3. Validate column count

SELECT COUNT(*) AS total_columns
FROM information_schema.columns
WHERE table_schema = 'retail_sales_analysis'
AND table_name = 'superstore_orders';

-- 4. Check missing values

SELECT
    COUNT(*) - COUNT(row_id) AS missing_row_id,
    COUNT(*) - COUNT(order_id) AS missing_order_id,
    COUNT(*) - COUNT(order_date) AS missing_order_date,
    COUNT(*) - COUNT(customer_id) AS missing_customer_id,
    COUNT(*) - COUNT(product_id) AS missing_product_id,
    COUNT(*) - COUNT(sales) AS missing_sales,
    COUNT(*) - COUNT(quantity) AS missing_quantity,
    COUNT(*) - COUNT(discount) AS missing_discount,
    COUNT(*) - COUNT(profit) AS missing_profit
FROM superstore_orders;

-- 5. Check remaining columns for NULL values

SELECT
    COUNT(*) - COUNT(ship_date) AS missing_ship_date,
    COUNT(*) - COUNT(ship_mode) AS missing_ship_mode,
    COUNT(*) - COUNT(customer_name) AS missing_customer_name,
    COUNT(*) - COUNT(segment) AS missing_segment,
    COUNT(*) - COUNT(country_region) AS missing_country_region,
    COUNT(*) - COUNT(city) AS missing_city,
    COUNT(*) - COUNT(state_province) AS missing_state_province,
    COUNT(*) - COUNT(postal_code) AS missing_postal_code,
    COUNT(*) - COUNT(region) AS missing_region,
    COUNT(*) - COUNT(category) AS missing_category,
    COUNT(*) - COUNT(sub_category) AS missing_sub_category,
    COUNT(*) - COUNT(product_name) AS missing_product_name
FROM superstore_orders;

-- 6. Check empty text values

SELECT
    COUNT(*) AS empty_text_records
FROM superstore_orders
WHERE TRIM(order_id) = ''
   OR TRIM(ship_mode) = ''
   OR TRIM(customer_id) = ''
   OR TRIM(customer_name) = ''
   OR TRIM(segment) = ''
   OR TRIM(country_region) = ''
   OR TRIM(city) = ''
   OR TRIM(state_province) = ''
   OR TRIM(region) = ''
   OR TRIM(product_id) = ''
   OR TRIM(category) = ''
   OR TRIM(sub_category) = ''
   OR TRIM(product_name) = '';
   
   -- 7. Check duplicate Row IDs

SELECT
    row_id,
    COUNT(*) AS duplicate_count
FROM superstore_orders
GROUP BY row_id
HAVING COUNT(*) > 1;

-- 8. Check potential duplicate transactions

SELECT
    order_id,
    customer_id,
    product_id,
    order_date,
    sales,
    quantity,
    discount,
    profit,
    COUNT(*) AS duplicate_count
FROM superstore_orders
GROUP BY
    order_id,
    customer_id,
    product_id,
    order_date,
    sales,
    quantity,
    discount,
    profit
HAVING COUNT(*) > 1;

-- 8.1 Investigate potential duplicate transactions

SELECT *
FROM superstore_orders
WHERE order_id IN (
    'US-2023-150119',
    'CA-2023-153623'
)
ORDER BY order_id, product_id, row_id;

-- 8.2 Examine matching product records

SELECT
    row_id,
    order_id,
    product_id,
    sales,
    quantity,
    discount,
    profit
FROM superstore_orders
WHERE order_id IN (
    'US-2023-150119',
    'CA-2023-153623'
)
ORDER BY order_id, product_id, row_id;

-- 9. Validate order and shipping dates

SELECT
    COUNT(*) AS invalid_date_records
FROM superstore_orders
WHERE ship_date < order_date;

-- 10. Validate numerical values

SELECT
    SUM(CASE WHEN sales < 0 THEN 1 ELSE 0 END)
        AS invalid_sales,
    SUM(CASE WHEN quantity <= 0 THEN 1 ELSE 0 END)
        AS invalid_quantity,
    SUM(CASE WHEN discount < 0 OR discount > 1
        THEN 1 ELSE 0 END)
        AS invalid_discount
FROM superstore_orders;

-- 11. Validate dataset date range

SELECT
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS last_order_date,
    MIN(ship_date) AS first_ship_date,
    MAX(ship_date) AS last_ship_date
FROM superstore_orders;

-- 12. Data Validation Summary

-- Total records: 10194
-- Total columns: 21
-- NULL values: 0
-- Empty text records detected: 0
-- Duplicate Row IDs: 0
-- Potential duplicate transaction groups: 2
-- Invalid shipping dates: 0
-- Invalid sales values: 0
-- Invalid quantity values: 0
-- Invalid discount values: 0

-- Order date range: 2023-01-03 to 2026-12-30
-- Shipping date range: 2023-01-07 to 2027-01-05

-- Sample dataset contains future dates.
-- Negative profits represent business losses.
-- Potential duplicate transactions are retained
-- pending confirmation from the data source.