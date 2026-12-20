-- Retail Sales Analysis
-- Exploratory Data Analysis (EDA)

USE retail_sales_analysis;

-- 1. Calculate Total Sales

SELECT
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore_orders;

-- 2. Calculate Total Profit

SELECT
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_orders;

-- 3. Calculate Total Orders

SELECT
    COUNT(DISTINCT order_id) AS total_orders
FROM superstore_orders;

-- 4. Calculate Total Quantity Sold

SELECT
    SUM(quantity) AS total_quantity_sold
FROM superstore_orders;

-- 5. Calculate Total Customers

SELECT
    COUNT(DISTINCT customer_id) AS total_customers
FROM superstore_orders;

-- 6. Calculate Profit Margin (%)

SELECT
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin_percentage
FROM superstore_orders;

-- 7. Calculate Average Order Value (AOV)

SELECT
    ROUND(SUM(sales) / NULLIF(COUNT(DISTINCT order_id), 0), 2)
        AS average_order_value
FROM superstore_orders;

-- 8. Calculate Average Discount (%)

SELECT
    ROUND(AVG(discount) * 100, 2)
        AS average_discount_percentage
FROM superstore_orders;

-- 9. Category-wise Sales Analysis

SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore_orders
GROUP BY category
ORDER BY total_sales DESC;

-- 10. Category-wise Profit Analysis

SELECT
    category,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_orders
GROUP BY category
ORDER BY total_profit DESC;

-- 11. Category-wise Profit Margin Analysis

SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin_percentage
FROM superstore_orders
GROUP BY category
ORDER BY profit_margin_percentage DESC;

-- 12. Sub-Category-wise Sales Analysis

SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore_orders
GROUP BY category, sub_category
ORDER BY total_sales DESC;

-- 13. Sub-Category-wise Profit Analysis

SELECT
    category,
    sub_category,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_orders
GROUP BY category, sub_category
ORDER BY total_profit DESC;

-- 14. Loss-Making Sub-Category Analysis

SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_orders
GROUP BY category, sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;

-- 15. Sub-Category-wise Profit Margin Analysis

SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin_percentage
FROM superstore_orders
GROUP BY category, sub_category
ORDER BY profit_margin_percentage DESC;

-- 16. Region-wise Sales Analysis

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales
FROM superstore_orders
GROUP BY region
ORDER BY total_sales DESC;

-- 17. Region-wise Profit Analysis

SELECT
    region,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_orders
GROUP BY region
ORDER BY total_profit DESC;

-- 18. Region-wise Profit Margin Analysis

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin_percentage
FROM superstore_orders
GROUP BY region
ORDER BY profit_margin_percentage DESC;

-- 19. Country-wise Sales and Profit Analysis

SELECT
    country_region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin_percentage
FROM superstore_orders
GROUP BY country_region
ORDER BY total_sales DESC;

-- 20. State-wise Sales and Profit Analysis

SELECT
    country_region,
    state_province,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin_percentage
FROM superstore_orders
GROUP BY country_region, state_province
ORDER BY total_sales DESC;

-- 21. City-wise Sales and Profit Analysis

SELECT
    country_region,
    state_province,
    city,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin_percentage
FROM superstore_orders
GROUP BY country_region, state_province, city
ORDER BY total_sales DESC
LIMIT 10;

-- 22. Customer Segment Analysis

SELECT
    segment,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT customer_id) AS total_customers,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin_percentage
FROM superstore_orders
GROUP BY segment
ORDER BY total_sales DESC;

-- 23. Top 10 Customers by Sales

SELECT
    customer_id,
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin_percentage
FROM superstore_orders
GROUP BY customer_id, customer_name
ORDER BY total_sales DESC
LIMIT 10;

-- 24. Top 10 Customers by Profit

SELECT
    customer_id,
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin_percentage
FROM superstore_orders
GROUP BY customer_id, customer_name
ORDER BY total_profit DESC
LIMIT 10;

-- 25. Loss-Making Customer Analysis

SELECT
    customer_id,
    customer_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin_percentage
FROM superstore_orders
GROUP BY customer_id, customer_name
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;

-- 26. Repeat Customer Analysis

SELECT
    customer_id,
    customer_name,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_orders
GROUP BY customer_id, customer_name
HAVING COUNT(DISTINCT order_id) > 1
ORDER BY total_orders DESC, total_sales DESC;

-- 27. Year-wise Sales and Profit Analysis

SELECT
    YEAR(order_date) AS order_year,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin_percentage
FROM superstore_orders
GROUP BY YEAR(order_date)
ORDER BY order_year ASC;

-- 28. Monthly Sales and Profit Analysis

SELECT
    DATE_FORMAT(order_date, '%Y-%m') AS order_month,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin_percentage
FROM superstore_orders
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY order_month ASC;

-- 29. Quarter-wise Performance Analysis

SELECT
    YEAR(order_date) AS order_year,
    QUARTER(order_date) AS order_quarter,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2)
        AS profit_margin_percentage
FROM superstore_orders
GROUP BY YEAR(order_date), QUARTER(order_date)
ORDER BY order_year ASC, order_quarter ASC;

-- 30. Year-over-Year (YoY) Growth Analysis

WITH yearly_performance AS (
    SELECT
        YEAR(order_date) AS order_year,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM superstore_orders
    GROUP BY YEAR(order_date)
),

previous_year_data AS (
    SELECT
        order_year,
        total_sales,
        total_profit,
        LAG(total_sales) OVER (ORDER BY order_year)
            AS previous_year_sales,
        LAG(total_profit) OVER (ORDER BY order_year)
            AS previous_year_profit
    FROM yearly_performance
)

SELECT
    order_year,
    ROUND(total_sales, 2) AS total_sales,
    ROUND(previous_year_sales, 2) AS previous_year_sales,
    ROUND(
        (total_sales - previous_year_sales)
        / NULLIF(previous_year_sales, 0) * 100, 2
    ) AS yoy_sales_growth_percentage,
    ROUND(total_profit, 2) AS total_profit,
    ROUND(previous_year_profit, 2) AS previous_year_profit,
    ROUND(
        (total_profit - previous_year_profit)
        / NULLIF(previous_year_profit, 0) * 100, 2
    ) AS yoy_profit_growth_percentage
FROM previous_year_data
ORDER BY order_year ASC;

-- 31. Month-over-Month (MoM) Growth Analysis

WITH monthly_performance AS (
    SELECT
        DATE_FORMAT(order_date, '%Y-%m') AS order_month,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM superstore_orders
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),

previous_month_data AS (
    SELECT
        order_month,
        total_sales,
        total_profit,
        LAG(total_sales) OVER (ORDER BY order_month)
            AS previous_month_sales,
        LAG(total_profit) OVER (ORDER BY order_month)
            AS previous_month_profit
    FROM monthly_performance
)

SELECT
    order_month,
    ROUND(total_sales, 2) AS total_sales,
    ROUND(previous_month_sales, 2) AS previous_month_sales,
    ROUND(
        (total_sales - previous_month_sales)
        / NULLIF(previous_month_sales, 0) * 100, 2
    ) AS mom_sales_growth_percentage,
    ROUND(total_profit, 2) AS total_profit,
    ROUND(previous_month_profit, 2) AS previous_month_profit,
    ROUND(
        (total_profit - previous_month_profit)
        / NULLIF(previous_month_profit, 0) * 100, 2
    ) AS mom_profit_growth_percentage
FROM previous_month_data
ORDER BY order_month ASC;

-- 32. Seasonal Sales Analysis

SELECT
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS month_name,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_orders
GROUP BY
    MONTH(order_date),
    MONTHNAME(order_date)
ORDER BY month_number ASC;

-- 33. Discount Impact Analysis

SELECT
    ROUND(discount * 100, 2) AS discount_percentage,
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_orders
GROUP BY discount
ORDER BY discount_percentage ASC;

-- 34. Category-wise Discount and Profitability Analysis

SELECT
    category,
    ROUND(AVG(discount) * 100, 2)
        AS average_discount_percentage,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_orders
GROUP BY category
ORDER BY average_discount_percentage DESC;

-- 35. Sub-Category-wise Discount Analysis

SELECT
    category,
    sub_category,
    ROUND(AVG(discount) * 100, 2)
        AS average_discount_percentage,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_orders
GROUP BY category, sub_category
ORDER BY average_discount_percentage DESC;

-- 36. Discount Range Analysis

SELECT
    CASE
        WHEN discount = 0 THEN 'No Discount'
        WHEN discount <= 0.20 THEN 'Low Discount'
        WHEN discount <= 0.40 THEN 'Medium Discount'
        WHEN discount <= 0.60 THEN 'High Discount'
        ELSE 'Very High Discount'
    END AS discount_range,
    COUNT(*) AS total_transactions,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_orders
GROUP BY discount_range
ORDER BY MIN(discount) ASC;

-- 37. Shipping Mode Performance Analysis

SELECT
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        AVG(DATEDIFF(ship_date, order_date)), 2
    ) AS average_shipping_days,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_orders
GROUP BY ship_mode
ORDER BY total_orders DESC;

-- 38. Region-wise Shipping Performance Analysis

SELECT
    region,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(
        AVG(DATEDIFF(ship_date, order_date)), 2
    ) AS average_shipping_days,
    MIN(DATEDIFF(ship_date, order_date))
        AS minimum_shipping_days,
    MAX(DATEDIFF(ship_date, order_date))
        AS maximum_shipping_days,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM superstore_orders
GROUP BY region
ORDER BY average_shipping_days ASC;

-- 39. Shipping Duration Analysis

SELECT
    CASE
        WHEN DATEDIFF(ship_date, order_date) = 0
            THEN 'Same Day'
        WHEN DATEDIFF(ship_date, order_date) BETWEEN 1 AND 2
            THEN 'Fast Shipping'
        WHEN DATEDIFF(ship_date, order_date) BETWEEN 3 AND 5
            THEN 'Standard Shipping'
        WHEN DATEDIFF(ship_date, order_date) BETWEEN 6 AND 7
            THEN 'Slow Shipping'
        WHEN DATEDIFF(ship_date, order_date) > 7
            THEN 'Extended Shipping'
        ELSE 'Invalid or Missing Date'
    END AS shipping_duration,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        AVG(DATEDIFF(ship_date, order_date)), 2
    ) AS average_shipping_days,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_orders
GROUP BY shipping_duration
ORDER BY average_shipping_days ASC;

-- 40. Shipping Mode-wise Regional Analysis

SELECT
    region,
    ship_mode,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        AVG(DATEDIFF(ship_date, order_date)), 2
    ) AS average_shipping_days,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_orders
GROUP BY region, ship_mode
ORDER BY region ASC, total_orders DESC;

-- 41. Top 10 Products by Sales

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    SUM(quantity) AS total_quantity_sold,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_orders
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
ORDER BY total_sales DESC
LIMIT 10;

-- 42. Top 10 Products by Profit

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    SUM(quantity) AS total_quantity_sold,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_orders
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
ORDER BY total_profit DESC
LIMIT 10;

-- 43. Top 10 Loss-Making Products

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    SUM(quantity) AS total_quantity_sold,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(AVG(discount) * 100, 2)
        AS average_discount_percentage,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_orders
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
HAVING SUM(profit) < 0
ORDER BY total_profit ASC
LIMIT 10;

-- 44. Top 10 Products by Quantity Sold

SELECT
    product_id,
    product_name,
    category,
    sub_category,
    SUM(quantity) AS total_quantity_sold,
    COUNT(DISTINCT order_id) AS total_orders,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(profit) / NULLIF(SUM(sales), 0) * 100, 2
    ) AS profit_margin_percentage
FROM superstore_orders
GROUP BY
    product_id,
    product_name,
    category,
    sub_category
ORDER BY total_quantity_sold DESC, total_sales DESC
LIMIT 10;

-- 45. Sales and Profit Contribution by Category

SELECT
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(sales) * 100 /
        NULLIF(SUM(SUM(sales)) OVER (), 0), 2
    ) AS sales_contribution_percentage,
    ROUND(
        SUM(profit) * 100 /
        NULLIF(SUM(SUM(profit)) OVER (), 0), 2
    ) AS profit_contribution_percentage
FROM superstore_orders
GROUP BY category
ORDER BY total_sales DESC;

-- 46. Sales and Profit Contribution by Sub-Category

SELECT
    category,
    sub_category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(sales) * 100 /
        NULLIF(SUM(SUM(sales)) OVER (), 0), 2
    ) AS sales_contribution_percentage,
    ROUND(
        SUM(profit) * 100 /
        NULLIF(SUM(SUM(profit)) OVER (), 0), 2
    ) AS profit_contribution_percentage
FROM superstore_orders
GROUP BY category, sub_category
ORDER BY total_sales DESC;

-- 47. Sales and Profit Contribution by Region

SELECT
    region,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(sales) * 100 /
        NULLIF(SUM(SUM(sales)) OVER (), 0), 2
    ) AS sales_contribution_percentage,
    ROUND(
        SUM(profit) * 100 /
        NULLIF(SUM(SUM(profit)) OVER (), 0), 2
    ) AS profit_contribution_percentage
FROM superstore_orders
GROUP BY region
ORDER BY total_sales DESC;

-- 48. Sales and Profit Contribution by Customer Segment

SELECT
    segment,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(
        SUM(sales) * 100 /
        NULLIF(SUM(SUM(sales)) OVER (), 0), 2
    ) AS sales_contribution_percentage,
    ROUND(
        SUM(profit) * 100 /
        NULLIF(SUM(SUM(profit)) OVER (), 0), 2
    ) AS profit_contribution_percentage
FROM superstore_orders
GROUP BY segment
ORDER BY total_sales DESC;

-- 49. Customer Purchase Behaviour Analysis

WITH customer_summary AS (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS total_orders,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit
    FROM superstore_orders
    GROUP BY customer_id
),
customer_classification AS (
    SELECT
        *,
        CASE
            WHEN total_orders = 1
                THEN 'One-Time Customer'
            WHEN total_orders BETWEEN 2 AND 5
                THEN 'Occasional Customer'
            WHEN total_orders BETWEEN 6 AND 10
                THEN 'Frequent Customer'
            ELSE 'Highly Frequent Customer'
        END AS customer_type
    FROM customer_summary
)
SELECT
    customer_type,
    COUNT(*) AS total_customers,
    SUM(total_orders) AS total_orders,
    ROUND(SUM(total_sales), 2) AS total_sales,
    ROUND(SUM(total_profit), 2) AS total_profit,
    ROUND(AVG(total_sales), 2)
        AS average_sales_per_customer,
    ROUND(
        SUM(total_profit) /
        NULLIF(SUM(total_sales), 0) * 100, 2
    ) AS profit_margin_percentage
FROM customer_classification
GROUP BY customer_type
ORDER BY total_customers DESC;

-- 50. Customer Retention and Repeat Purchase Analysis

WITH customer_orders AS (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS total_orders
    FROM superstore_orders
    GROUP BY customer_id
)
SELECT
    COUNT(*) AS total_customers,
    SUM(
        CASE WHEN total_orders = 1
            THEN 1 ELSE 0 END
    ) AS one_time_customers,
    SUM(
        CASE WHEN total_orders > 1
            THEN 1 ELSE 0 END
    ) AS repeat_customers,
    ROUND(
        SUM(
            CASE WHEN total_orders > 1
                THEN 1 ELSE 0 END
        ) * 100.0 / NULLIF(COUNT(*), 0), 2
    ) AS repeat_purchase_rate,
    ROUND(
        SUM(
            CASE WHEN total_orders = 1
                THEN 1 ELSE 0 END
        ) * 100.0 / NULLIF(COUNT(*), 0), 2
    ) AS one_time_customer_percentage
FROM customer_orders;

-- 51. Year-over-Year Customer Retention Analysis

WITH yearly_customers AS (
    SELECT DISTINCT
        YEAR(order_date) AS order_year,
        customer_id
    FROM superstore_orders
)
SELECT
    previous.order_year AS previous_year,
    previous.order_year + 1 AS current_year,

    COUNT(previous.customer_id)
        AS previous_year_customers,

    COUNT(current.customer_id)
        AS retained_customers,

    COUNT(previous.customer_id) -
    COUNT(current.customer_id)
        AS non_returning_customers,

    ROUND(
        COUNT(current.customer_id) * 100.0 /
        NULLIF(COUNT(previous.customer_id), 0), 2
    ) AS customer_retention_rate

FROM yearly_customers AS previous

LEFT JOIN yearly_customers AS current
    ON previous.customer_id = current.customer_id
    AND current.order_year = previous.order_year + 1

WHERE previous.order_year < (
    SELECT MAX(order_year)
    FROM yearly_customers
)

GROUP BY previous.order_year
ORDER BY previous.order_year ASC;

-- 52. New vs. Returning Customer Analysis

WITH first_purchase AS (
    SELECT
        customer_id,
        MIN(YEAR(order_date)) AS first_order_year
    FROM superstore_orders
    GROUP BY customer_id
),
yearly_customers AS (
    SELECT DISTINCT
        customer_id,
        YEAR(order_date) AS order_year
    FROM superstore_orders
)
SELECT
    yc.order_year,

    COUNT(*) AS total_customers,

    SUM(
        CASE
            WHEN yc.order_year = fp.first_order_year
            THEN 1 ELSE 0
        END
    ) AS new_customers,

    SUM(
        CASE
            WHEN yc.order_year > fp.first_order_year
            THEN 1 ELSE 0
        END
    ) AS returning_customers,

    ROUND(
        SUM(
            CASE
                WHEN yc.order_year = fp.first_order_year
                THEN 1 ELSE 0
            END
        ) * 100.0 / NULLIF(COUNT(*), 0), 2
    ) AS new_customer_percentage,

    ROUND(
        SUM(
            CASE
                WHEN yc.order_year > fp.first_order_year
                THEN 1 ELSE 0
            END
        ) * 100.0 / NULLIF(COUNT(*), 0), 2
    ) AS returning_customer_percentage

FROM yearly_customers AS yc

INNER JOIN first_purchase AS fp
    ON yc.customer_id = fp.customer_id

GROUP BY yc.order_year
ORDER BY yc.order_year ASC;

-- 53. RFM Customer Analysis

WITH reference_date AS (
    SELECT
        DATE_ADD(MAX(order_date), INTERVAL 1 DAY)
            AS analysis_date
    FROM superstore_orders
)

SELECT
    customer_id,
    customer_name,

    MAX(order_date) AS last_purchase_date,

    DATEDIFF(
        (SELECT analysis_date FROM reference_date),
        MAX(order_date)
    ) AS recency_days,

    COUNT(DISTINCT order_id) AS frequency,

    ROUND(SUM(sales), 2) AS monetary_value,

    ROUND(SUM(profit), 2) AS total_profit

FROM superstore_orders

GROUP BY
    customer_id,
    customer_name

ORDER BY monetary_value DESC;

-- 54. RFM Customer Scoring

WITH reference_date AS (
    SELECT
        DATE_ADD(MAX(order_date), INTERVAL 1 DAY)
            AS analysis_date
    FROM superstore_orders
),

rfm_metrics AS (
    SELECT
        customer_id,
        customer_name,

        DATEDIFF(
            (SELECT analysis_date FROM reference_date),
            MAX(order_date)
        ) AS recency_days,

        COUNT(DISTINCT order_id) AS frequency,

        ROUND(SUM(sales), 2) AS monetary_value,

        ROUND(SUM(profit), 2) AS total_profit

    FROM superstore_orders

    GROUP BY
        customer_id,
        customer_name
),

rfm_scores AS (
    SELECT
        *,

        NTILE(5) OVER (
            ORDER BY recency_days DESC, customer_id
        ) AS recency_score,

        NTILE(5) OVER (
            ORDER BY frequency ASC, customer_id
        ) AS frequency_score,

        NTILE(5) OVER (
            ORDER BY monetary_value ASC, customer_id
        ) AS monetary_score

    FROM rfm_metrics
)

SELECT
    *,

    CONCAT(
        recency_score,
        frequency_score,
        monetary_score
    ) AS rfm_score,

    recency_score +
    frequency_score +
    monetary_score AS total_rfm_score

FROM rfm_scores

ORDER BY
    total_rfm_score DESC,
    monetary_value DESC;
    
    -- 55. Advanced RFM Customer Segmentation

WITH reference_date AS (
    SELECT
        DATE_ADD(MAX(order_date), INTERVAL 1 DAY)
            AS analysis_date
    FROM superstore_orders
),

rfm_metrics AS (
    SELECT
        customer_id,
        customer_name,

        DATEDIFF(
            (SELECT analysis_date FROM reference_date),
            MAX(order_date)
        ) AS recency_days,

        COUNT(DISTINCT order_id) AS frequency,

        ROUND(SUM(sales), 2) AS monetary_value,

        ROUND(SUM(profit), 2) AS total_profit

    FROM superstore_orders

    GROUP BY
        customer_id,
        customer_name
),

rfm_scores AS (
    SELECT
        *,

        NTILE(5) OVER (
            ORDER BY recency_days DESC, customer_id
        ) AS recency_score,

        NTILE(5) OVER (
            ORDER BY frequency ASC, customer_id
        ) AS frequency_score,

        NTILE(5) OVER (
            ORDER BY monetary_value ASC, customer_id
        ) AS monetary_score

    FROM rfm_metrics
)

SELECT
    *,

    CONCAT(
        recency_score,
        frequency_score,
        monetary_score
    ) AS rfm_score,

    recency_score +
    frequency_score +
    monetary_score AS total_rfm_score,

    CASE
        WHEN recency_score >= 4
            AND frequency_score >= 4
            AND monetary_score >= 4
            THEN 'Champions'

        WHEN recency_score >= 3
            AND frequency_score >= 4
            THEN 'Loyal Customers'

        WHEN recency_score >= 4
            AND frequency_score BETWEEN 2 AND 3
            THEN 'Potential Loyalists'

        WHEN recency_score >= 4
            AND frequency_score = 1
            THEN 'Recent Customers'

        WHEN recency_score <= 2
            AND (
                frequency_score >= 4
                OR monetary_score >= 4
            )
            THEN 'At-Risk Customers'

        WHEN recency_score <= 2
            AND frequency_score <= 2
            THEN 'Lost Customers'

        WHEN recency_score = 3
            THEN 'Need Attention'

        ELSE 'Others'

    END AS customer_segment

FROM rfm_scores

ORDER BY
    total_rfm_score DESC,
    monetary_value DESC;
    
-- 56. RFM Segment Performance Analysis

WITH reference_date AS (
    SELECT
        DATE_ADD(MAX(order_date), INTERVAL 1 DAY)
            AS analysis_date
    FROM superstore_orders
),

rfm_metrics AS (
    SELECT
        customer_id,
        customer_name,

        DATEDIFF(
            (SELECT analysis_date FROM reference_date),
            MAX(order_date)
        ) AS recency_days,

        COUNT(DISTINCT order_id) AS frequency,

        SUM(sales) AS monetary_value,

        SUM(profit) AS total_profit

    FROM superstore_orders

    GROUP BY
        customer_id,
        customer_name
),

rfm_scores AS (
    SELECT
        *,

        NTILE(5) OVER (
            ORDER BY recency_days DESC, customer_id
        ) AS recency_score,

        NTILE(5) OVER (
            ORDER BY frequency ASC, customer_id
        ) AS frequency_score,

        NTILE(5) OVER (
            ORDER BY ROUND(monetary_value, 2) ASC,
                     customer_id
        ) AS monetary_score

    FROM rfm_metrics
),

customer_segments AS (
    SELECT
        *,

        CASE
            WHEN recency_score >= 4
                AND frequency_score >= 4
                AND monetary_score >= 4
                THEN 'Champions'

            WHEN recency_score >= 3
                AND frequency_score >= 4
                THEN 'Loyal Customers'

            WHEN recency_score >= 4
                AND frequency_score BETWEEN 2 AND 3
                THEN 'Potential Loyalists'

            WHEN recency_score >= 4
                AND frequency_score = 1
                THEN 'Recent Customers'

            WHEN recency_score <= 2
                AND (
                    frequency_score >= 4
                    OR monetary_score >= 4
                )
                THEN 'At-Risk Customers'

            WHEN recency_score <= 2
                AND frequency_score <= 2
                THEN 'Lost Customers'

            WHEN recency_score = 3
                THEN 'Need Attention'

            ELSE 'Others'

        END AS customer_segment

    FROM rfm_scores
)

SELECT
    customer_segment,

    COUNT(*) AS total_customers,

    SUM(frequency) AS total_orders,

    ROUND(SUM(monetary_value), 2)
        AS total_sales,

    ROUND(SUM(total_profit), 2)
        AS total_profit,

    ROUND(AVG(monetary_value), 2)
        AS average_sales_per_customer,

    ROUND(AVG(recency_days), 2)
        AS average_recency_days,

    ROUND(AVG(frequency), 2)
        AS average_purchase_frequency,

    ROUND(
        SUM(total_profit) /
        NULLIF(SUM(monetary_value), 0) * 100, 2
    ) AS profit_margin_percentage,

    ROUND(
        COUNT(*) * 100.0 /
        NULLIF(SUM(COUNT(*)) OVER (), 0), 2
    ) AS customer_contribution_percentage,

    ROUND(
        SUM(monetary_value) * 100 /
        NULLIF(SUM(SUM(monetary_value)) OVER (), 0), 2
    ) AS sales_contribution_percentage

FROM customer_segments

GROUP BY customer_segment

ORDER BY total_sales DESC;

-- 57. Pareto Analysis (80/20 Rule)

WITH customer_sales AS (
    SELECT
        customer_id,
        SUM(sales) AS total_sales,
        SUM(profit) AS total_profit

    FROM superstore_orders

    GROUP BY customer_id
),

ranked_customers AS (
    SELECT
        *,

        ROW_NUMBER() OVER (
            ORDER BY total_sales DESC, customer_id
        ) AS customer_rank,

        COUNT(*) OVER () AS total_customers,

        SUM(total_sales) OVER ()
            AS overall_sales,

        SUM(total_sales) OVER (
            ORDER BY total_sales DESC, customer_id
            ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
        ) AS cumulative_sales

    FROM customer_sales
),

pareto_analysis AS (
    SELECT
        *,

        cumulative_sales * 100.0 /
        NULLIF(overall_sales, 0)
            AS cumulative_sales_percentage,

        customer_rank * 100.0 /
        NULLIF(total_customers, 0)
            AS cumulative_customer_percentage

    FROM ranked_customers
)

SELECT
    MAX(total_customers) AS total_customers,

    ROUND(MAX(overall_sales), 2)
        AS total_sales,

    MIN(
        CASE
            WHEN cumulative_sales_percentage >= 80
            THEN customer_rank
        END
    ) AS customers_generating_80_percent_sales,

    ROUND(
        MIN(
            CASE
                WHEN cumulative_sales_percentage >= 80
                THEN cumulative_customer_percentage
            END
        ), 2
    ) AS customer_percentage_for_80_percent_sales,

    CEIL(MAX(total_customers) * 0.20)
        AS top_20_percent_customer_count,

    ROUND(
        SUM(
            CASE
                WHEN customer_rank <=
                    CEIL(total_customers * 0.20)
                THEN total_sales
                ELSE 0
            END
        ), 2
    ) AS top_20_percent_customer_sales,

    ROUND(
        SUM(
            CASE
                WHEN customer_rank <=
                    CEIL(total_customers * 0.20)
                THEN total_sales
                ELSE 0
            END
        ) * 100.0 /
        NULLIF(MAX(overall_sales), 0), 2
    ) AS top_20_percent_sales_contribution

FROM pareto_analysis;