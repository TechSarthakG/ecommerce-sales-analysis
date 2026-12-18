CREATE SCHEMA IF NOT EXISTS clean;

DROP TABLE IF EXISTS clean.orders;

CREATE TABLE clean.orders AS
SELECT
    order_id,
    customer_id,
    order_status,
    NULLIF(BTRIM(order_purchase_timestamp), '')::timestamp
        AS order_purchase_timestamp,
    NULLIF(BTRIM(order_approved_at), '')::timestamp
        AS order_approved_at,
    NULLIF(BTRIM(order_delivered_carrier_date), '')::timestamp
        AS order_delivered_carrier_date,
    NULLIF(BTRIM(order_delivered_customer_date), '')::timestamp
        AS order_delivered_customer_date,
    NULLIF(BTRIM(order_estimated_delivery_date), '')::timestamp
        AS order_estimated_delivery_date
FROM raw.olist_orders;
DROP TABLE IF EXISTS clean.customers;

CREATE TABLE clean.customers AS
SELECT
    NULLIF(BTRIM(customer_id), '') AS customer_id,
    NULLIF(BTRIM(customer_unique_id), '') AS customer_unique_id,
    NULLIF(BTRIM(customer_zip_code_prefix), '') AS customer_zip_code_prefix,
    NULLIF(BTRIM(customer_city), '') AS customer_city,
    UPPER(NULLIF(BTRIM(customer_state), '')) AS customer_state
FROM raw.olist_customers;
DROP TABLE IF EXISTS clean.order_items;

CREATE TABLE clean.order_items AS
SELECT
    NULLIF(BTRIM(order_id), '') AS order_id,
    NULLIF(BTRIM(order_item_id), '')::integer AS order_item_id,
    NULLIF(BTRIM(product_id), '') AS product_id,
    NULLIF(BTRIM(seller_id), '') AS seller_id,
    NULLIF(BTRIM(shipping_limit_date), '')::timestamp AS shipping_limit_date,
    NULLIF(BTRIM(price), '')::numeric(10, 2) AS price,
    NULLIF(BTRIM(freight_value), '')::numeric(10, 2) AS freight_value
FROM raw.olist_order_items;
DROP TABLE IF EXISTS clean.order_payments;

CREATE TABLE clean.order_payments AS
SELECT
    NULLIF(BTRIM(order_id), '') AS order_id,
    NULLIF(BTRIM(payment_sequential), '')::integer AS payment_sequential,
    LOWER(NULLIF(BTRIM(payment_type), '')) AS payment_type,
    NULLIF(BTRIM(payment_installments), '')::integer AS payment_installments,
    NULLIF(BTRIM(payment_value), '')::numeric(10, 2) AS payment_value
FROM raw.olist_order_payments;
DROP TABLE IF EXISTS clean.order_reviews;

CREATE TABLE clean.order_reviews AS
SELECT
    NULLIF(BTRIM(review_id), '') AS review_id,
    NULLIF(BTRIM(order_id), '') AS order_id,
    NULLIF(BTRIM(review_score), '')::integer AS review_score,
    NULLIF(BTRIM(review_comment_title), '') AS review_comment_title,
    NULLIF(BTRIM(review_comment_message), '') AS review_comment_message,
    NULLIF(BTRIM(review_creation_date), '')::timestamp AS review_creation_date,
    NULLIF(BTRIM(review_answer_timestamp), '')::timestamp AS review_answer_timestamp
FROM raw.olist_order_reviews;
DROP TABLE IF EXISTS clean.products;

CREATE TABLE clean.products AS
SELECT
    NULLIF(BTRIM(product_id), '') AS product_id,
    NULLIF(BTRIM(product_category_name), '') AS product_category_name,
    NULLIF(BTRIM(product_name_lenght), '')::integer AS product_name_length,
    NULLIF(BTRIM(product_description_lenght), '')::integer AS product_description_length,
    NULLIF(BTRIM(product_photos_qty), '')::integer AS product_photos_qty,
    NULLIF(BTRIM(product_weight_g), '')::integer AS product_weight_g,
    NULLIF(BTRIM(product_length_cm), '')::numeric(8, 2) AS product_length_cm,
    NULLIF(BTRIM(product_height_cm), '')::numeric(8, 2) AS product_height_cm,
    NULLIF(BTRIM(product_width_cm), '')::numeric(8, 2) AS product_width_cm
FROM raw.olist_products;
DROP TABLE IF EXISTS clean.sellers;

CREATE TABLE clean.sellers AS
SELECT
    NULLIF(BTRIM(seller_id), '') AS seller_id,
    NULLIF(BTRIM(seller_zip_code_prefix), '') AS seller_zip_code_prefix,
    INITCAP(NULLIF(BTRIM(seller_city), '')) AS seller_city,
    UPPER(NULLIF(BTRIM(seller_state), '')) AS seller_state
FROM raw.olist_sellers;
DROP TABLE IF EXISTS clean.product_category_translation;

CREATE TABLE clean.product_category_translation AS
SELECT
    NULLIF(BTRIM(product_category_name), '') AS product_category_name,
    NULLIF(BTRIM(product_category_name_english), '') AS product_category_name_english
FROM raw.product_category_translation;
DROP TABLE IF EXISTS clean.geolocation;

CREATE TABLE clean.geolocation AS
SELECT
    NULLIF(BTRIM(geolocation_zip_code_prefix), '') AS geolocation_zip_code_prefix,
    NULLIF(BTRIM(geolocation_lat), '')::numeric(10, 7) AS geolocation_lat,
    NULLIF(BTRIM(geolocation_lng), '')::numeric(10, 7) AS geolocation_lng,
    INITCAP(NULLIF(BTRIM(geolocation_city), '')) AS geolocation_city,
    UPPER(NULLIF(BTRIM(geolocation_state), '')) AS geolocation_state
FROM raw.olist_geolocation;