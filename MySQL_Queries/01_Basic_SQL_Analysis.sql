-- ============================================================
-- PROJECT: E-Commerce Sales, Profit & Returns Intelligence
-- DATABASE: ecommerce_analysis
-- FILE: 01_Basic_SQL_Analysis.sql
--
-- Foundational SQL queries practised in MySQL.
-- Dataset: Brazilian Olist E-Commerce Public Dataset
--
-- DATA NOTES:
-- * customer_id identifies a customer record associated with an order.
-- * customer_unique_id identifies a customer across orders.
-- * Each order_items row is one order item, not one whole order.
-- * price is product-item value; freight_value is shipping/freight.
-- * The source does not provide product cost or a complete returns/ refunds dataset.
-- ============================================================

USE ecommerce_analysis;


-- Q1. Total number of orders (expected: 99,441)
SELECT COUNT(*) AS total_orders
FROM orders;


-- Q2. Number of unique customers (expected: 96,096)
SELECT COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM customers;


-- Q3. Number of orders by order status
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;


-- Q4. Total product sales revenue (This is sales value, not profit)
SELECT SUM(price) AS total_sales_revenue
FROM order_items;


-- Q5. Average order value using product price only
SELECT
    ROUND(SUM(price) / COUNT(DISTINCT order_id), 2) AS average_order_value
FROM order_items;


-- Q6. Highest individual product-item price
SELECT MAX(price) AS highest_product_price
FROM order_items;


-- Q7. Lowest individual product-item price
SELECT MIN(price) AS lowest_product_price
FROM order_items;


-- Q8. Total number of order-item records (expected: 112,650)
SELECT COUNT(*) AS total_order_items
FROM order_items;


-- Q9. Number of distinct products appearing in ordered items
SELECT COUNT(DISTINCT product_id) AS unique_products_sold
FROM order_items;


-- Q10. Total freight charges 
SELECT SUM(freight_value) AS total_freight_value
FROM order_items;


-- Q11. Product-item value plus freight 
SELECT SUM(price + freight_value) AS total_item_value_including_freight
FROM order_items;


-- Q12. Average individual product-item price
SELECT ROUND(AVG(price), 2) AS average_product_price
FROM order_items;


-- Q13. Count orders per customer_id record.
SELECT
    customer_id,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY customer_id
ORDER BY total_orders DESC;


-- Q14. List repeat customers using customer_unique_id. (JOIN is needed because customer_unique_id is in customers)
SELECT
    c.customer_unique_id,
    COUNT(o.order_id) AS total_orders
FROM orders AS o
JOIN customers AS c
    ON o.customer_id = c.customer_id
GROUP BY c.customer_unique_id
HAVING COUNT(o.order_id) > 1
ORDER BY total_orders DESC;


-- Q15. Count repeat customers
SELECT COUNT(*) AS repeat_customers
FROM (
    SELECT c.customer_unique_id
    FROM orders AS o
    JOIN customers AS c
        ON o.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
    HAVING COUNT(o.order_id) > 1
) AS repeat_customer_list;


-- Q16. Count one-time and repeat customers
SELECT
    CASE
        WHEN order_count > 1 THEN 'Repeat Customer'
        ELSE 'One-time Customer'
    END AS customer_type,
    COUNT(*) AS total_customers
FROM (
    SELECT
        c.customer_unique_id,
        COUNT(o.order_id) AS order_count
    FROM orders AS o
    JOIN customers AS c
        ON o.customer_id = c.customer_id
    GROUP BY c.customer_unique_id
) AS customer_summary
GROUP BY customer_type
ORDER BY customer_type;

-- END OF FILE

