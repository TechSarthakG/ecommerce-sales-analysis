SELECT 'orders' AS table_name,
       (SELECT COUNT(*) FROM raw.olist_orders) AS raw_rows,
       (SELECT COUNT(*) FROM clean.orders) AS clean_rows
UNION ALL
SELECT 'customers',
       (SELECT COUNT(*) FROM raw.olist_customers),
       (SELECT COUNT(*) FROM clean.customers)
UNION ALL
SELECT 'order_items',
       (SELECT COUNT(*) FROM raw.olist_order_items),
       (SELECT COUNT(*) FROM clean.order_items)
UNION ALL
SELECT 'payments',
       (SELECT COUNT(*) FROM raw.olist_order_payments),
       (SELECT COUNT(*) FROM clean.order_payments)
UNION ALL
SELECT 'reviews',
       (SELECT COUNT(*) FROM raw.olist_order_reviews),
       (SELECT COUNT(*) FROM clean.order_reviews)
UNION ALL
SELECT 'products',
       (SELECT COUNT(*) FROM raw.olist_products),
       (SELECT COUNT(*) FROM clean.products)
UNION ALL
SELECT 'sellers',
       (SELECT COUNT(*) FROM raw.olist_sellers),
       (SELECT COUNT(*) FROM clean.sellers)
UNION ALL
SELECT 'category_translation',
       (SELECT COUNT(*) FROM raw.product_category_translation),
       (SELECT COUNT(*) FROM clean.product_category_translation)
UNION ALL
SELECT 'geolocation',
       (SELECT COUNT(*) FROM raw.olist_geolocation),
       (SELECT COUNT(*) FROM clean.geolocation);