-- SECTION: Sales and Revenue Analysis
USE ecommerce_analysis;

-- 1. Monthly product revenue
SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS sales_month,
    ROUND(SUM(oi.price), 2) AS monthly_product_revenue
FROM orders AS o
JOIN order_items AS oi ON o.order_id = oi.order_id
GROUP BY sales_month
ORDER BY sales_month;

-- 2. Monthly product revenue and freight
SELECT
    DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS sales_month,
    ROUND(SUM(oi.price), 2) AS product_revenue,
    ROUND(SUM(oi.freight_value), 2) AS freight_revenue,
    ROUND(SUM(oi.price + oi.freight_value), 2) AS item_value_plus_freight
FROM orders AS o
JOIN order_items AS oi ON o.order_id = oi.order_id
GROUP BY sales_month
ORDER BY sales_month;

-- 3. Revenue by year
SELECT
    YEAR(o.order_purchase_timestamp) AS sales_year,
    ROUND(SUM(oi.price), 2) AS product_revenue
FROM orders AS o
JOIN order_items AS oi ON o.order_id = oi.order_id
GROUP BY sales_year
ORDER BY sales_year;

-- 4. Average order value by month
-- Aggregate item rows to order level before calculating monthly AOV.
SELECT
    sales_month,
    ROUND(AVG(order_revenue), 2) AS average_order_value
FROM (
    SELECT
        o.order_id,
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS sales_month,
        SUM(oi.price) AS order_revenue
    FROM orders AS o
    JOIN order_items AS oi ON o.order_id = oi.order_id
    GROUP BY o.order_id, sales_month
) AS order_totals
GROUP BY sales_month
ORDER BY sales_month;

-- 5. Top 10 highest-value orders by product price
SELECT
    order_id,
    ROUND(SUM(price), 2) AS order_product_value
FROM order_items
GROUP BY order_id
ORDER BY order_product_value DESC
LIMIT 10;

-- 6. Revenue by order status
SELECT
    o.order_status,
    COUNT(DISTINCT o.order_id) AS total_orders,
    ROUND(SUM(oi.price), 2) AS product_revenue
FROM orders AS o
JOIN order_items AS oi ON o.order_id = oi.order_id
GROUP BY o.order_status
ORDER BY product_revenue DESC;

-- End of file
