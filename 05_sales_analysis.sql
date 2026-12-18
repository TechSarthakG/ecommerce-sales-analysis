-- Overall sales KPIs
-- Sales = item price for delivered orders; freight is reported separately.
-- AOV = delivered item sales / delivered orders.
WITH item_totals AS (
    SELECT
        order_id,
        SUM(price) AS item_sales,
        SUM(freight_value) AS freight
    FROM clean.order_items
    GROUP BY order_id
)
SELECT
    COUNT(*) AS all_orders,
    COUNT(*) FILTER (WHERE o.order_status = 'delivered') AS delivered_orders,
    COUNT(*) FILTER (WHERE o.order_status = 'canceled') AS canceled_orders,
    ROUND(
        SUM(it.item_sales) FILTER (WHERE o.order_status = 'delivered'),
        2
    ) AS delivered_item_sales_brl,
    ROUND(
        SUM(it.freight) FILTER (WHERE o.order_status = 'delivered'),
        2
    ) AS delivered_freight_brl,
    ROUND(
        SUM(it.item_sales) FILTER (WHERE o.order_status = 'delivered')
        / NULLIF(
            COUNT(*) FILTER (WHERE o.order_status = 'delivered'),
            0
        ),
        2
    ) AS average_order_value_brl
FROM clean.orders AS o
LEFT JOIN item_totals AS it
    ON o.order_id = it.order_id;
    -- Monthly sales trends for delivered orders
WITH item_totals AS (
    SELECT
        order_id,
        SUM(price) AS item_sales,
        SUM(freight_value) AS freight
    FROM clean.order_items
    GROUP BY order_id
),
monthly_sales AS (
    SELECT
        DATE_TRUNC('month', o.order_purchase_timestamp)::date AS sales_month,
        COUNT(*) AS delivered_orders,
        SUM(it.item_sales) AS item_sales,
        SUM(it.freight) AS freight
    FROM clean.orders AS o
    JOIN item_totals AS it
        ON o.order_id = it.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)::date
)
SELECT
    sales_month,
    delivered_orders,
    ROUND(item_sales, 2) AS item_sales_brl,
    ROUND(freight, 2) AS freight_brl,
    ROUND(item_sales / NULLIF(delivered_orders, 0), 2) AS average_order_value_brl
FROM monthly_sales
ORDER BY sales_month;
-- Delivered sales by product category
SELECT
    COALESCE(t.product_category_name_english, p.product_category_name, 'unknown')
        AS product_category,
    COUNT(*) AS item_lines,
    COUNT(DISTINCT o.order_id) AS delivered_orders,
    ROUND(SUM(oi.price), 2) AS item_sales_brl
FROM clean.orders AS o
JOIN clean.order_items AS oi
    ON o.order_id = oi.order_id
JOIN clean.products AS p
    ON oi.product_id = p.product_id
LEFT JOIN clean.product_category_translation AS t
    ON p.product_category_name = t.product_category_name
WHERE o.order_status = 'delivered'
GROUP BY COALESCE(t.product_category_name_english, p.product_category_name, 'unknown')
ORDER BY item_sales_brl DESC
LIMIT 10;
-- Payment method totals and share of payment value
WITH payment_totals AS (
    SELECT
        payment_type,
        COUNT(*) AS payment_rows,
        COUNT(DISTINCT order_id) AS orders_using_method,
        SUM(payment_value) AS payment_value
    FROM clean.order_payments
    GROUP BY payment_type
)
SELECT
    payment_type,
    payment_rows,
    orders_using_method,
    ROUND(payment_value, 2) AS payment_value_brl,
    ROUND(
        100.0 * payment_value / SUM(payment_value) OVER (),
        2
    ) AS payment_value_share_pct
FROM payment_totals
ORDER BY payment_value DESC;
-- Delivery speed and on-time performance for delivered orders
WITH delivery_times AS (
    SELECT
        order_id,
        EXTRACT(
            EPOCH FROM (
                order_delivered_customer_date - order_purchase_timestamp
            )
        ) / 86400.0 AS delivery_days,
        order_delivered_customer_date <= order_estimated_delivery_date AS on_time
    FROM clean.orders
    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
)
SELECT
    COUNT(*) AS orders_with_delivery_dates,
    ROUND(AVG(delivery_days)::numeric, 2) AS average_delivery_days,
    ROUND(
        PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY delivery_days)::numeric,
        2
    ) AS median_delivery_days,
    COUNT(*) FILTER (WHERE on_time) AS on_time_orders,
    COUNT(*) FILTER (WHERE NOT on_time) AS late_orders,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE on_time) / COUNT(*),
        2
    ) AS on_time_rate_pct
FROM delivery_times;
-- Compare order-level review scores for on-time and late deliveries
WITH reviews_per_order AS (
    SELECT
        order_id,
        AVG(review_score) AS average_review_score,
        COUNT(*) AS review_rows
    FROM clean.order_reviews
    GROUP BY order_id
),
delivery_per_order AS (
    SELECT
        order_id,
        CASE
            WHEN order_delivered_customer_date <= order_estimated_delivery_date
                THEN 'on_time'
            ELSE 'late'
        END AS delivery_result
    FROM clean.orders
    WHERE order_status = 'delivered'
      AND order_delivered_customer_date IS NOT NULL
      AND order_estimated_delivery_date IS NOT NULL
)
SELECT
    d.delivery_result,
    COUNT(*) AS orders_with_reviews,
    SUM(r.review_rows) AS review_rows,
    ROUND(AVG(r.average_review_score)::numeric, 2) AS average_review_score
FROM delivery_per_order AS d
JOIN reviews_per_order AS r
    ON d.order_id = r.order_id
GROUP BY d.delivery_result
ORDER BY d.delivery_result;
-- Repeat customer rate and sales contribution
WITH item_totals AS (
    SELECT order_id, SUM(price) AS item_sales
    FROM clean.order_items
    GROUP BY order_id
),
customer_orders AS (
    SELECT
        c.customer_unique_id,
        COUNT(*) AS delivered_orders,
        SUM(COALESCE(it.item_sales, 0)) AS delivered_item_sales
    FROM clean.orders AS o
    JOIN clean.customers AS c
        ON o.customer_id = c.customer_id
    LEFT JOIN item_totals AS it
        ON o.order_id = it.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY c.customer_unique_id
)
SELECT
    COUNT(*) AS customers_with_delivered_orders,
    COUNT(*) FILTER (WHERE delivered_orders > 1) AS repeat_customers,
    ROUND(
        100.0 * COUNT(*) FILTER (WHERE delivered_orders > 1) / COUNT(*),
        2
    ) AS repeat_customer_rate_pct,
    ROUND(
        SUM(delivered_item_sales) FILTER (WHERE delivered_orders > 1),
        2
    ) AS repeat_customer_sales_brl
FROM customer_orders;
-- Delivered sales by customer state
WITH item_totals AS (
    SELECT order_id, SUM(price) AS item_sales
    FROM clean.order_items
    GROUP BY order_id
)
SELECT
    c.customer_state,
    COUNT(DISTINCT o.order_id) AS delivered_orders,
    COUNT(DISTINCT c.customer_unique_id) AS customers,
    ROUND(SUM(it.item_sales), 2) AS item_sales_brl
FROM clean.orders AS o
JOIN clean.customers AS c
    ON o.customer_id = c.customer_id
JOIN item_totals AS it
    ON o.order_id = it.order_id
WHERE o.order_status = 'delivered'
GROUP BY c.customer_state
ORDER BY item_sales_brl DESC;
-- Order status distribution with window function
WITH status_counts AS (
    SELECT
        order_status,
        COUNT(*) AS order_count
    FROM clean.orders
    GROUP BY order_status
)
SELECT
    order_status,
    order_count,
    ROUND(
        100.0 * order_count / SUM(order_count) OVER (),
        2
    ) AS share_of_orders_pct
FROM status_counts
ORDER BY order_count DESC;
-- Month-over-month delivered item sales
WITH item_totals AS (
    SELECT order_id, SUM(price) AS item_sales
    FROM clean.order_items
    GROUP BY order_id
),
monthly_sales AS (
    SELECT
        DATE_TRUNC('month', o.order_purchase_timestamp)::date AS sales_month,
        SUM(it.item_sales) AS item_sales
    FROM clean.orders AS o
    JOIN item_totals AS it
        ON o.order_id = it.order_id
    WHERE o.order_status = 'delivered'
    GROUP BY DATE_TRUNC('month', o.order_purchase_timestamp)::date
),
month_bounds AS (
    SELECT
        DATE_TRUNC('month', MIN(order_purchase_timestamp)) AS first_month,
        DATE_TRUNC('month', MAX(order_purchase_timestamp)) AS last_month
    FROM clean.orders
),
calendar AS (
    SELECT GENERATE_SERIES(
        first_month,
        last_month,
        INTERVAL '1 month'
    )::date AS sales_month
    FROM month_bounds
),
complete_months AS (
    SELECT
        c.sales_month,
        COALESCE(m.item_sales, 0) AS item_sales
    FROM calendar AS c
    LEFT JOIN monthly_sales AS m
        ON c.sales_month = m.sales_month
),
with_previous_month AS (
    SELECT
        sales_month,
        item_sales,
        LAG(item_sales) OVER (ORDER BY sales_month) AS previous_month_sales
    FROM complete_months
)
SELECT
    sales_month,
    ROUND(item_sales, 2) AS item_sales_brl,
    ROUND(previous_month_sales, 2) AS previous_month_sales_brl,
    CASE
        WHEN previous_month_sales > 0
        THEN ROUND(
            100.0 * (item_sales - previous_month_sales) / previous_month_sales,
            2
        )
    END AS month_over_month_change_pct
FROM with_previous_month
ORDER BY sales_month;
-- Order statuses in the last two purchase months
SELECT
    DATE_TRUNC('month', order_purchase_timestamp)::date AS purchase_month,
    order_status,
    COUNT(*) AS orders
FROM clean.orders
WHERE order_purchase_timestamp >= TIMESTAMP '2018-09-01'
GROUP BY 1, 2
ORDER BY 1, 2;