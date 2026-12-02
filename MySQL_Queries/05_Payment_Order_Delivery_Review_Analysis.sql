-- SECTION: Payment, Order, Delivery and Review Analysis
USE ecommerce_analysis;

-- 1. Payment totals by payment type
SELECT
    payment_type,
    COUNT(*) AS payment_records,
    ROUND(SUM(payment_value), 2) AS total_payment_value
FROM payments
GROUP BY payment_type
ORDER BY total_payment_value DESC;

-- 2. Average payment value by payment type
SELECT
    payment_type,
    ROUND(AVG(payment_value), 2) AS average_payment_value
FROM payments
GROUP BY payment_type
ORDER BY average_payment_value DESC;

-- 3. Orders by status
SELECT
    order_status,
    COUNT(*) AS total_orders
FROM orders
GROUP BY order_status
ORDER BY total_orders DESC;

-- 4. Delivery duration in days for delivered orders
SELECT
    ROUND(AVG(
        TIMESTAMPDIFF(
            HOUR,
            order_purchase_timestamp,
            order_delivered_customer_date
        ) / 24
    ), 2) AS average_delivery_days
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL;

-- 5. Average actual delivery time by purchase month
SELECT
    DATE_FORMAT(order_purchase_timestamp, '%Y-%m') AS purchase_month,
    ROUND(AVG(
        TIMESTAMPDIFF(
            HOUR,
            order_purchase_timestamp,
            order_delivered_customer_date
        ) / 24
    ), 2) AS average_delivery_days
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
GROUP BY purchase_month
ORDER BY purchase_month;

-- 6. Delivered orders with delivery later than estimated date
SELECT
    COUNT(*) AS delivered_late_orders
FROM orders
WHERE order_status = 'delivered'
  AND order_delivered_customer_date IS NOT NULL
  AND order_estimated_delivery_date IS NOT NULL
  AND order_delivered_customer_date > order_estimated_delivery_date;

-- 7. Review score distribution
SELECT
    review_score,
    COUNT(*) AS review_count
FROM reviews
GROUP BY review_score
ORDER BY review_score DESC;

-- 8. Average review score
SELECT ROUND(AVG(review_score), 2) AS average_review_score
FROM reviews;

-- 9. Review score by order status
-- Reviews join to orders; one review record is associated with an order.
SELECT
    o.order_status,
    COUNT(*) AS review_records,
    ROUND(AVG(r.review_score), 2) AS average_review_score
FROM reviews AS r
JOIN orders AS o ON r.order_id = o.order_id
GROUP BY o.order_status
ORDER BY review_records DESC;

--End of file.