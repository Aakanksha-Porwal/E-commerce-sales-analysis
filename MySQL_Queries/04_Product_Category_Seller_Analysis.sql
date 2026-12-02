-- SECTION: Product Category and Seller Analysis
USE ecommerce_analysis;

-- 1. Revenue by translated product category
SELECT
    COALESCE(
        t.product_category_name_english,
        p.product_category_name_clean,
        p.product_category_name,
        'Unknown'
    ) AS product_category,
    ROUND(SUM(oi.price), 2) AS product_revenue,
    COUNT(*) AS order_item_count
FROM order_items AS oi
JOIN products AS p ON oi.product_id = p.product_id
LEFT JOIN category_translation AS t
    ON p.product_category_name = t.product_category_name
GROUP BY product_category
ORDER BY product_revenue DESC;

-- 2. Top 10 product categories by revenue
SELECT
    COALESCE(
        t.product_category_name_english,
        p.product_category_name_clean,
        p.product_category_name,
        'Unknown'
    ) AS product_category,
    ROUND(SUM(oi.price), 2) AS product_revenue
FROM order_items AS oi
JOIN products AS p ON oi.product_id = p.product_id
LEFT JOIN category_translation AS t
    ON p.product_category_name = t.product_category_name
GROUP BY product_category
ORDER BY product_revenue DESC
LIMIT 10;

-- 3. Top 10 sellers by product revenue
SELECT
    s.seller_id,
    s.seller_city_clean,
    s.seller_state,
    ROUND(SUM(oi.price), 2) AS product_revenue,
    COUNT(DISTINCT oi.order_id) AS distinct_orders
FROM sellers AS s
JOIN order_items AS oi ON s.seller_id = oi.seller_id
GROUP BY s.seller_id, s.seller_city_clean, s.seller_state
ORDER BY product_revenue DESC
LIMIT 10;

-- 4. Seller-state product revenue
SELECT
    s.seller_state,
    ROUND(SUM(oi.price), 2) AS product_revenue,
    COUNT(DISTINCT oi.order_id) AS distinct_orders,
    COUNT(DISTINCT s.seller_id) AS sellers
FROM sellers AS s
JOIN order_items AS oi ON s.seller_id = oi.seller_id
GROUP BY s.seller_state
ORDER BY product_revenue DESC;

-- 5. Product catalogue count by category
SELECT
    COALESCE(
        t.product_category_name_english,
        p.product_category_name_clean,
        p.product_category_name,
        'Unknown'
    ) AS product_category,
    COUNT(DISTINCT p.product_id) AS products_in_catalogue
FROM products AS p
LEFT JOIN category_translation AS t
    ON p.product_category_name = t.product_category_name
GROUP BY product_category
ORDER BY products_in_catalogue DESC;

-- End of file
