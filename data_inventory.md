# Olist Dataset File Inventory

The dataset contains 9 CSV files. Each file stores a different part of the ecommerce data.

| File | What it contains |
|---|---|
| `olist_customers_dataset.csv` | Customer IDs and location details |
| `olist_geolocation_dataset.csv` | ZIP code prefixes and geographic coordinates |
| `olist_order_items_dataset.csv` | Products, sellers, quantities, prices, and freight for each order |
| `olist_order_payments_dataset.csv` | Payment methods, installments, and payment amounts |
| `olist_order_reviews_dataset.csv` | Review scores and review comments |
| `olist_orders_dataset.csv` | Order status and purchase, delivery, and estimated delivery dates |
| `olist_products_dataset.csv` | Product details and categories |
| `olist_sellers_dataset.csv` | Seller IDs and location details |
| `product_category_name_translation.csv` | Portuguese product category names and English translations |

## Initial notes

- The CSV files are inside `data/raw/archive`.
- Keep these original files unchanged.
- We will inspect the columns and data quality before cleaning anything.
## Orders file columns

`order_id`, `customer_id`, `order_status`, `order_purchase_timestamp`, `order_approved_at`, `order_delivered_carrier_date`, `order_delivered_customer_date`, `order_estimated_delivery_date`
- `order_id`: identifies an order.
- `customer_id`: identifies the customer who placed it.
- `order_status`: shows the order’s current status.
- `order_purchase_timestamp`: when the customer placed the order.
- `order_approved_at`: when the purchase was approved.
- `order_delivered_carrier_date`: when the order was handed to the carrier.
- `order_delivered_customer_date`: when the order reached the customer.
- `order_estimated_delivery_date`: the estimated delivery date.
- First sample order status: `delivered`
## Customers file columns

`customer_id`, `customer_unique_id`, `customer_zip_code_prefix`, `customer_city`, `customer_state`
## Order items file columns

`order_id`, `order_item_id`, `product_id`, `seller_id`, `shipping_limit_date`, `price`, `freight_value`
## Payments file columns

`order_id`, `payment_sequential`, `payment_type`, `payment_installments`, `payment_value`
## Reviews file columns

`review_id`, `order_id`, `review_score`, `review_comment_title`, `review_comment_message`, `review_creation_date`, `review_answer_timestamp`
## Products file columns

`product_id`, `product_category_name`, `product_name_lenght`, `product_description_lenght`, `product_photos_qty`, `product_weight_g`, `product_length_cm`, `product_height_cm`, `product_width_cm`
## Sellers file columns

`seller_id`, `seller_zip_code_prefix`, `seller_city`, `seller_state`
## Category translation file columns

`product_category_name`, `product_category_name_english`
## Geolocation file columns

`geolocation_zip_code_prefix`, `geolocation_lat`, `geolocation_lng`, `geolocation_city`, `geolocation_state`
## Initial order data quality findings

- The orders table contains 99,441 rows across 8 statuses.
- `order_delivered_customer_date` is missing in 2,965 rows.
- Missing delivery dates occur on all non-delivered statuses; 8 orders marked `delivered` also have no customer delivery date.
- 6 orders marked `canceled` have a customer delivery date.
- Keep these records in the raw data; investigate before deciding how to handle them.
- The customers table has no missing values in its 5 columns.
- The order items table has no missing values in its 7 columns.
- The payments table has no missing values in its 5 columns.
- In the reviews table, 58,256 comment messages and 87,658 comment titles are missing; review IDs, order IDs, scores, and dates have no missing values.
- In the products table, 610 rows have missing category, name-length, description-length, and photo-count values; 2 rows have missing weight and dimension values. Product IDs have no missing values.
- The sellers table has no missing values in its 4 columns.
- The category translation table has no missing values in its 2 columns.
- The geolocation table has no missing values in its 5 columns.
- The orders table has no duplicate order_id values.
- The customers table has no duplicate customer_id values.
- The products table has no duplicate product_id values.
- The sellers table has no duplicate seller_id values.
- The order items table has no duplicate (order_id, order_item_id) combinations.
- The payments table has no duplicate (order_id, payment_sequential) combinations.
- Some review_id values appear on different orders, so review_id is not unique in this dataset. Do not remove rows using review_id alone.
- Some order_id values appear multiple times in the reviews table (2 or 3 rows in the examples checked). Aggregate reviews by order before joining them to order-level results.
- 547 orders have multiple review rows; the maximum is 3 reviews for one order.
- The category translation table has no duplicate product_category_name values.
- Order items have no zero or negative prices and no negative freight values.
- The payments table has 9 zero-value payment rows and 2 credit-card rows with zero installments; no negative payment values were found. Keep these rows for investigation before cleaning.
- All review scores are between 1 and 5.
- Timestamp checks found 1,359 orders with carrier handoff before approval and 23 with customer delivery before carrier handoff. Keep the raw timestamps and handle these exceptions explicitly in delivery metrics.
- Every order item matches an order; no orphan order_id values were found.
- Every order item matches a product; no orphan product_id values were found.
- Every order item matches a seller; no orphan seller_id values were found.
- Every payment row matches an order; no orphan order_id values were found.
- Every review row matches an order; no orphan order_id values were found.
- Every order matches a customer; no orphan customer_id values were found.
- Geolocation latitude and longitude values are all within valid ranges.
- Four products have weight_g = 0; their dimensions are positive. Preserve these values in the raw data and handle them explicitly in cleaned data.
### Recent-month caveat
The dataset has no delivered orders in September or October 2018. September contains 15 canceled and 1 shipped order; October contains 4 canceled orders. Therefore, the zero delivered sales in these months reflect the dataset's incomplete ending period and should not be interpreted as a business sales collapse.
