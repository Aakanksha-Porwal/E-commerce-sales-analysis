-- SECTION: Customer Analysis
USE ecommerce_analysis;

-- 1. Count customer identities
SELECT COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM customers;

-- 2. Orders per customer identity
SELECT
    c.customer_unique_id,
    COUNT(o.order_id) AS total_orders
FROM customers AS c
JOIN orders AS o ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
ORDER BY total_orders DESC;

-- 3. One-time vs repeat customer counts
SELECT
    CASE WHEN order_count > 1 THEN 'Repeat Customer'
         ELSE 'One-time Customer' END AS customer_type,
    COUNT(*) AS total_customers
FROM (
    SELECT
        c.customer_unique_id,
        COUNT(o.order_id) AS order_count
    FROM customers AS c
    JOIN orders AS o ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
) AS customer_summary
GROUP BY customer_type;

-- 4. Repeat purchase rate (percentage)
SELECT
    ROUND(
        100.0 * SUM(CASE WHEN order_count > 1 THEN 1 ELSE 0 END)
        / COUNT(*), 2
    ) AS repeat_customer_percentage
FROM (
    SELECT
        c.customer_unique_id,
        COUNT(o.order_id) AS order_count
    FROM customers AS c
    JOIN orders AS o ON c.customer_id = o.customer_id
    GROUP BY c.customer_unique_id
) AS customer_summary;

-- 5. Top 10 customers by number of orders
SELECT
    c.customer_unique_id,
    COUNT(o.order_id) AS total_orders
FROM customers AS c
JOIN orders AS o ON c.customer_id = o.customer_id
GROUP BY c.customer_unique_id
ORDER BY total_orders DESC
LIMIT 10;

-- 6. Top 10 customers by product spend
SELECT
    c.customer_unique_id,
    ROUND(SUM(oi.price), 2) AS total_product_spend
FROM customers AS c
JOIN orders AS o ON c.customer_id = o.customer_id
JOIN order_items AS oi ON o.order_id = oi.order_id
GROUP BY c.customer_unique_id
ORDER BY total_product_spend DESC
LIMIT 10;

-- 7. Customer counts by state
SELECT
    customer_state,
    COUNT(DISTINCT customer_unique_id) AS unique_customers
FROM customers
GROUP BY customer_state
ORDER BY unique_customers DESC;

-- End of file