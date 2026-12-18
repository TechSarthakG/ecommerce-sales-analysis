SELECT 'orders' AS table_name, COUNT(*) AS row_count FROM raw.olist_orders
UNION ALL
SELECT 'customers', COUNT(*) FROM raw.olist_customers
UNION ALL
SELECT 'order_items', COUNT(*) FROM raw.olist_order_items
UNION ALL
SELECT 'payments', COUNT(*) FROM raw.olist_order_payments
UNION ALL
SELECT 'reviews', COUNT(*) FROM raw.olist_order_reviews
UNION ALL
SELECT 'products', COUNT(*) FROM raw.olist_products
UNION ALL
SELECT 'sellers', COUNT(*) FROM raw.olist_sellers
UNION ALL
SELECT 'category_translation', COUNT(*) FROM raw.product_category_translation
UNION ALL
SELECT 'geolocation', COUNT(*) FROM raw.olist_geolocation;
SELECT 'order_id' AS column_name,
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(order_id), '') IS NULL) AS missing_rows
FROM raw.olist_orders
UNION ALL
SELECT 'customer_id',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(customer_id), '') IS NULL)
FROM raw.olist_orders
UNION ALL
SELECT 'order_status',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(order_status), '') IS NULL)
FROM raw.olist_orders
UNION ALL
SELECT 'order_purchase_timestamp',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(order_purchase_timestamp), '') IS NULL)
FROM raw.olist_orders
UNION ALL
SELECT 'order_approved_at',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(order_approved_at), '') IS NULL)
FROM raw.olist_orders
UNION ALL
SELECT 'order_delivered_carrier_date',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(order_delivered_carrier_date), '') IS NULL)
FROM raw.olist_orders
UNION ALL
SELECT 'order_delivered_customer_date',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(order_delivered_customer_date), '') IS NULL)
FROM raw.olist_orders
UNION ALL
SELECT 'order_estimated_delivery_date',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(order_estimated_delivery_date), '') IS NULL)
FROM raw.olist_orders;
SELECT order_status, COUNT(*) AS orders
FROM raw.olist_orders
GROUP BY order_status
ORDER BY orders DESC;
SELECT order_status, COUNT(*) AS orders
FROM raw.olist_orders
GROUP BY order_status
ORDER BY orders DESC;
SELECT order_status,
       COUNT(*) AS orders,
       COUNT(*) FILTER (
           WHERE NULLIF(BTRIM(order_delivered_customer_date), '') IS NULL
       ) AS missing_customer_delivery_date
FROM raw.olist_orders
GROUP BY order_status
ORDER BY orders DESC;
SELECT order_id,
       order_status,
       order_purchase_timestamp,
       order_delivered_customer_date
FROM raw.olist_orders
WHERE (
    order_status = 'delivered'
    AND NULLIF(BTRIM(order_delivered_customer_date), '') IS NULL
)
OR (
    order_status = 'canceled'
    AND NULLIF(BTRIM(order_delivered_customer_date), '') IS NOT NULL
)
ORDER BY order_status, order_id;
SELECT 'customer_id' AS column_name,
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(customer_id), '') IS NULL) AS missing_rows
FROM raw.olist_customers
UNION ALL
SELECT 'customer_unique_id',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(customer_unique_id), '') IS NULL)
FROM raw.olist_customers
UNION ALL
SELECT 'customer_zip_code_prefix',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(customer_zip_code_prefix), '') IS NULL)
FROM raw.olist_customers
UNION ALL
SELECT 'customer_city',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(customer_city), '') IS NULL)
FROM raw.olist_customers
UNION ALL
SELECT 'customer_state',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(customer_state), '') IS NULL)
FROM raw.olist_customers;
SELECT 'order_id' AS column_name,
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(order_id), '') IS NULL) AS missing_rows
FROM raw.olist_order_items
UNION ALL
SELECT 'order_item_id',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(order_item_id), '') IS NULL)
FROM raw.olist_order_items
UNION ALL
SELECT 'product_id',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(product_id), '') IS NULL)
FROM raw.olist_order_items
UNION ALL
SELECT 'seller_id',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(seller_id), '') IS NULL)
FROM raw.olist_order_items
UNION ALL
SELECT 'shipping_limit_date',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(shipping_limit_date), '') IS NULL)
FROM raw.olist_order_items
UNION ALL
SELECT 'price',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(price), '') IS NULL)
FROM raw.olist_order_items
UNION ALL
SELECT 'freight_value',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(freight_value), '') IS NULL)
FROM raw.olist_order_items;
SELECT 'order_id' AS column_name,
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(order_id), '') IS NULL) AS missing_rows
FROM raw.olist_order_payments
UNION ALL
SELECT 'payment_sequential',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(payment_sequential), '') IS NULL)
FROM raw.olist_order_payments
UNION ALL
SELECT 'payment_type',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(payment_type), '') IS NULL)
FROM raw.olist_order_payments
UNION ALL
SELECT 'payment_installments',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(payment_installments), '') IS NULL)
FROM raw.olist_order_payments
UNION ALL
SELECT 'payment_value',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(payment_value), '') IS NULL)
FROM raw.olist_order_payments;
SELECT 'review_id' AS column_name,
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(review_id), '') IS NULL) AS missing_rows
FROM raw.olist_order_reviews
UNION ALL
SELECT 'order_id',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(order_id), '') IS NULL)
FROM raw.olist_order_reviews
UNION ALL
SELECT 'review_score',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(review_score), '') IS NULL)
FROM raw.olist_order_reviews
UNION ALL
SELECT 'review_comment_title',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(review_comment_title), '') IS NULL)
FROM raw.olist_order_reviews
UNION ALL
SELECT 'review_comment_message',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(review_comment_message), '') IS NULL)
FROM raw.olist_order_reviews
UNION ALL
SELECT 'review_creation_date',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(review_creation_date), '') IS NULL)
FROM raw.olist_order_reviews
UNION ALL
SELECT 'review_answer_timestamp',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(review_answer_timestamp), '') IS NULL)
FROM raw.olist_order_reviews;
SELECT 'product_id' AS column_name,
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(product_id), '') IS NULL) AS missing_rows
FROM raw.olist_products
UNION ALL
SELECT 'product_category_name',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(product_category_name), '') IS NULL)
FROM raw.olist_products
UNION ALL
SELECT 'product_name_lenght',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(product_name_lenght), '') IS NULL)
FROM raw.olist_products
UNION ALL
SELECT 'product_description_lenght',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(product_description_lenght), '') IS NULL)
FROM raw.olist_products
UNION ALL
SELECT 'product_photos_qty',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(product_photos_qty), '') IS NULL)
FROM raw.olist_products
UNION ALL
SELECT 'product_weight_g',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(product_weight_g), '') IS NULL)
FROM raw.olist_products
UNION ALL
SELECT 'product_length_cm',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(product_length_cm), '') IS NULL)
FROM raw.olist_products
UNION ALL
SELECT 'product_height_cm',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(product_height_cm), '') IS NULL)
FROM raw.olist_products
UNION ALL
SELECT 'product_width_cm',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(product_width_cm), '') IS NULL)
FROM raw.olist_products;
SELECT 'seller_id' AS column_name,
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(seller_id), '') IS NULL) AS missing_rows
FROM raw.olist_sellers
UNION ALL
SELECT 'seller_zip_code_prefix',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(seller_zip_code_prefix), '') IS NULL)
FROM raw.olist_sellers
UNION ALL
SELECT 'seller_city',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(seller_city), '') IS NULL)
FROM raw.olist_sellers
UNION ALL
SELECT 'seller_state',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(seller_state), '') IS NULL)
FROM raw.olist_sellers;
SELECT 'product_category_name' AS column_name,
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(product_category_name), '') IS NULL) AS missing_rows
FROM raw.product_category_translation
UNION ALL
SELECT 'product_category_name_english',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(product_category_name_english), '') IS NULL)
FROM raw.product_category_translation;
SELECT 'geolocation_zip_code_prefix' AS column_name,
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(geolocation_zip_code_prefix), '') IS NULL) AS missing_rows
FROM raw.olist_geolocation
UNION ALL
SELECT 'geolocation_lat',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(geolocation_lat), '') IS NULL)
FROM raw.olist_geolocation
UNION ALL
SELECT 'geolocation_lng',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(geolocation_lng), '') IS NULL)
FROM raw.olist_geolocation
UNION ALL
SELECT 'geolocation_city',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(geolocation_city), '') IS NULL)
FROM raw.olist_geolocation
UNION ALL
SELECT 'geolocation_state',
       COUNT(*) FILTER (WHERE NULLIF(BTRIM(geolocation_state), '') IS NULL)
FROM raw.olist_geolocation;
SELECT order_id, COUNT(*) AS occurrences
FROM raw.olist_orders
GROUP BY order_id
HAVING COUNT(*) > 1
LIMIT 10;
SELECT customer_id, COUNT(*) AS occurrences
FROM raw.olist_customers
GROUP BY customer_id
HAVING COUNT(*) > 1
LIMIT 10;
SELECT product_id, COUNT(*) AS occurrences
FROM raw.olist_products
GROUP BY product_id
HAVING COUNT(*) > 1
LIMIT 10;
SELECT seller_id, COUNT(*) AS occurrences
FROM raw.olist_sellers
GROUP BY seller_id
HAVING COUNT(*) > 1
LIMIT 10;
SELECT order_id, order_item_id, COUNT(*) AS occurrences
FROM raw.olist_order_items
GROUP BY order_id, order_item_id
HAVING COUNT(*) > 1
LIMIT 10;
SELECT order_id, payment_sequential, COUNT(*) AS occurrences
FROM raw.olist_order_payments
GROUP BY order_id, payment_sequential
HAVING COUNT(*) > 1
LIMIT 10;
SELECT review_id, COUNT(*) AS occurrences
FROM raw.olist_order_reviews
GROUP BY review_id
HAVING COUNT(*) > 1
LIMIT 10;
SELECT review_id, order_id, review_score, review_creation_date
FROM raw.olist_order_reviews
WHERE review_id IN (
    SELECT review_id
    FROM raw.olist_order_reviews
    GROUP BY review_id
    HAVING COUNT(*) > 1
)
ORDER BY review_id
LIMIT 20;
SELECT order_id, COUNT(*) AS review_rows
FROM raw.olist_order_reviews
GROUP BY order_id
HAVING COUNT(*) > 1
LIMIT 10;
SELECT
    COUNT(*) FILTER (WHERE review_rows > 1) AS orders_with_multiple_reviews,
    MAX(review_rows) AS maximum_reviews_for_one_order
FROM (
    SELECT order_id, COUNT(*) AS review_rows
    FROM raw.olist_order_reviews
    GROUP BY order_id
) AS review_counts;
SELECT product_category_name, COUNT(*) AS occurrences
FROM raw.product_category_translation
GROUP BY product_category_name
HAVING COUNT(*) > 1
LIMIT 10;
SELECT
    COUNT(*) FILTER (WHERE price::numeric <= 0) AS zero_or_negative_prices,
    COUNT(*) FILTER (WHERE freight_value::numeric < 0) AS negative_freight_values
FROM raw.olist_order_items;
SELECT
    COUNT(*) FILTER (WHERE payment_value::numeric <= 0) AS zero_or_negative_payment_values,
    COUNT(*) FILTER (WHERE payment_installments::integer <= 0) AS zero_or_negative_installments
FROM raw.olist_order_payments;
SELECT order_id, payment_sequential, payment_type,
       payment_installments, payment_value
FROM raw.olist_order_payments
WHERE payment_value::numeric <= 0
   OR payment_installments::integer <= 0
ORDER BY order_id, payment_sequential;
SELECT
    COUNT(*) FILTER (WHERE review_score::integer < 1) AS scores_below_1,
    COUNT(*) FILTER (WHERE review_score::integer > 5) AS scores_above_5
FROM raw.olist_order_reviews;
SELECT
    COUNT(*) FILTER (
        WHERE NULLIF(BTRIM(order_approved_at), '')::timestamp
            < NULLIF(BTRIM(order_purchase_timestamp), '')::timestamp
    ) AS approved_before_purchase,
    COUNT(*) FILTER (
        WHERE NULLIF(BTRIM(order_delivered_carrier_date), '')::timestamp
            < NULLIF(BTRIM(order_approved_at), '')::timestamp
    ) AS carrier_before_approval,
    COUNT(*) FILTER (
        WHERE NULLIF(BTRIM(order_delivered_customer_date), '')::timestamp
            < NULLIF(BTRIM(order_delivered_carrier_date), '')::timestamp
    ) AS customer_delivery_before_carrier
FROM raw.olist_orders;
SELECT order_id, order_status,
       order_approved_at,
       order_delivered_carrier_date,
       order_delivered_customer_date
FROM raw.olist_orders
WHERE (
    NULLIF(BTRIM(order_delivered_carrier_date), '')::timestamp
        < NULLIF(BTRIM(order_approved_at), '')::timestamp
)
OR (
    NULLIF(BTRIM(order_delivered_customer_date), '')::timestamp
        < NULLIF(BTRIM(order_delivered_carrier_date), '')::timestamp
)
LIMIT 20;
SELECT COUNT(*) AS order_items_without_matching_order
FROM raw.olist_order_items AS oi
LEFT JOIN raw.olist_orders AS o
    ON oi.order_id = o.order_id
WHERE o.order_id IS NULL;
SELECT COUNT(*) AS order_items_without_matching_product
FROM raw.olist_order_items AS oi
LEFT JOIN raw.olist_products AS p
    ON oi.product_id = p.product_id
WHERE p.product_id IS NULL;
SELECT COUNT(*) AS order_items_without_matching_seller
FROM raw.olist_order_items AS oi
LEFT JOIN raw.olist_sellers AS s
    ON oi.seller_id = s.seller_id
WHERE s.seller_id IS NULL;
SELECT COUNT(*) AS payments_without_matching_order
FROM raw.olist_order_payments AS p
LEFT JOIN raw.olist_orders AS o
    ON p.order_id = o.order_id
WHERE o.order_id IS NULL;
SELECT COUNT(*) AS reviews_without_matching_order
FROM raw.olist_order_reviews AS r
LEFT JOIN raw.olist_orders AS o
    ON r.order_id = o.order_id
WHERE o.order_id IS NULL;
SELECT COUNT(*) AS orders_without_matching_customer
FROM raw.olist_orders AS o
LEFT JOIN raw.olist_customers AS c
    ON o.customer_id = c.customer_id
WHERE c.customer_id IS NULL;
SELECT
    COUNT(*) FILTER (
        WHERE geolocation_lat::numeric < -90
           OR geolocation_lat::numeric > 90
    ) AS invalid_latitudes,
    COUNT(*) FILTER (
        WHERE geolocation_lng::numeric < -180
           OR geolocation_lng::numeric > 180
    ) AS invalid_longitudes
FROM raw.olist_geolocation;
SELECT
    COUNT(*) FILTER (
        WHERE NULLIF(BTRIM(product_photos_qty), '')::integer <= 0
    ) AS nonpositive_photo_counts,
    COUNT(*) FILTER (
        WHERE NULLIF(BTRIM(product_weight_g), '')::numeric <= 0
    ) AS nonpositive_weights,
    COUNT(*) FILTER (
        WHERE NULLIF(BTRIM(product_length_cm), '')::numeric <= 0
    ) AS nonpositive_lengths,
    COUNT(*) FILTER (
        WHERE NULLIF(BTRIM(product_height_cm), '')::numeric <= 0
    ) AS nonpositive_heights,
    COUNT(*) FILTER (
        WHERE NULLIF(BTRIM(product_width_cm), '')::numeric <= 0
    ) AS nonpositive_widths
FROM raw.olist_products;
SELECT product_id, product_category_name, product_weight_g,
       product_length_cm, product_height_cm, product_width_cm
FROM raw.olist_products
WHERE NULLIF(BTRIM(product_weight_g), '')::numeric <= 0;