-- SECTION: Advanced SQL Practice

USE ecommerce_analysis;

-- 1. Top 5 categories by revenue using a CTE
WITH category_revenue AS (
    SELECT
        COALESCE(
            t.product_category_name_english,
            p.product_category_name_clean,
            p.product_category_name,
            'Unknown'
        ) AS product_category,
        SUM(oi.price) AS revenue
    FROM order_items AS oi
    JOIN products AS p ON oi.product_id = p.product_id
    LEFT JOIN category_translation AS t
        ON p.product_category_name = t.product_category_name
    GROUP BY product_category
)
SELECT
    product_category,
    ROUND(revenue, 2) AS product_revenue
FROM category_revenue
ORDER BY revenue DESC
LIMIT 5;

-- 2. Rank sellers by product revenue
WITH seller_revenue AS (
    SELECT
        s.seller_id,
        s.seller_state,
        SUM(oi.price) AS revenue
    FROM sellers AS s
    JOIN order_items AS oi ON s.seller_id = oi.seller_id
    GROUP BY s.seller_id, s.seller_state
)
SELECT
    seller_id,
    seller_state,
    ROUND(revenue, 2) AS product_revenue,
    DENSE_RANK() OVER (ORDER BY revenue DESC) AS seller_rank
FROM seller_revenue
ORDER BY seller_rank
LIMIT 20;

-- 3. Monthly revenue with running total
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS sales_month,
        SUM(oi.price) AS revenue
    FROM orders AS o
    JOIN order_items AS oi ON o.order_id = oi.order_id
    GROUP BY sales_month
)
SELECT
    sales_month,
    ROUND(revenue, 2) AS monthly_revenue,
    ROUND(
        SUM(revenue) OVER (ORDER BY sales_month
            ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW),
        2
    ) AS running_revenue
FROM monthly_revenue
ORDER BY sales_month;

-- 4. Month-over-month revenue change
WITH monthly_revenue AS (
    SELECT
        DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m') AS sales_month,
        SUM(oi.price) AS revenue
    FROM orders AS o
    JOIN order_items AS oi ON o.order_id = oi.order_id
    GROUP BY sales_month
),
monthly_with_previous AS (
    SELECT
        sales_month,
        revenue,
        LAG(revenue) OVER (ORDER BY sales_month) AS previous_month_revenue
    FROM monthly_revenue
)
SELECT
    sales_month,
    ROUND(revenue, 2) AS monthly_revenue,
    ROUND(previous_month_revenue, 2) AS previous_month_revenue,
    ROUND(
        100 * (revenue - previous_month_revenue)
        / NULLIF(previous_month_revenue, 0),
        2
    ) AS month_over_month_growth_pct
FROM monthly_with_previous
ORDER BY sales_month;

-- 5. Order value bands
WITH order_totals AS (
    SELECT order_id, SUM(price) AS order_value
    FROM order_items
    GROUP BY order_id
)
SELECT
    CASE
        WHEN order_value < 50 THEN 'Under R$50'
        WHEN order_value < 100 THEN 'R$50 to under R$100'
        WHEN order_value < 250 THEN 'R$100 to under R$250'
        WHEN order_value < 500 THEN 'R$250 to under R$500'
        ELSE 'R$500 and above'
    END AS order_value_band,
    COUNT(*) AS number_of_orders
FROM order_totals
GROUP BY order_value_band
ORDER BY MIN(order_value);

-- 6. Compare each category revenue with overall revenue
WITH category_revenue AS (
    SELECT
        COALESCE(
            t.product_category_name_english,
            p.product_category_name_clean,
            p.product_category_name,
            'Unknown'
        ) AS product_category,
        SUM(oi.price) AS revenue
    FROM order_items AS oi
    JOIN products AS p ON oi.product_id = p.product_id
    LEFT JOIN category_translation AS t
        ON p.product_category_name = t.product_category_name
    GROUP BY product_category
)
SELECT
    product_category,
    ROUND(revenue, 2) AS product_revenue,
    ROUND(
        100 * revenue / SUM(revenue) OVER (),
        2
    ) AS revenue_share_pct
FROM category_revenue
ORDER BY revenue DESC;

--End of file.