WITH
  orders_customers AS (
    SELECT
      orders.order_id,
      orders.customer_id,
      customers.customer_unique_id,
      orders.order_status,
      orders.order_purchase_timestamp,
      customers.customer_city,
      customers.customer_state
    FROM
      olist_orders_dataset orders
      JOIN olist_customers_dataset customers ON orders.customer_id = customers.customer_id
  ),
  products_categories AS (
    SELECT
      products.product_id,
      products.product_category_name,
      translate.product_category_name_english
    FROM
      olist_products_dataset products
      LEFT JOIN product_category_name_translation translate ON products.product_category_name = translate.product_category_name
  ),
  order_items_customers AS (
    SELECT
      order_items.order_id,
      order_items.order_item_id,
      order_items.product_id,
      order_items.price,
      orders_customers.customer_id,
      orders_customers.customer_unique_id,
      orders_customers.order_status,
      orders_customers.order_purchase_timestamp,
      orders_customers.customer_city,
      orders_customers.customer_state
    FROM
      olist_order_items_dataset order_items
      JOIN orders_customers ON order_items.order_id = orders_customers.order_id
  ),
  sales_details AS (
    SELECT
      order_items_customers.order_id,
      order_items_customers.order_item_id,
      order_items_customers.product_id,
      products_categories.product_category_name,
      products_categories.product_category_name_english,
      order_items_customers.price,
      order_items_customers.customer_id,
      order_items_customers.customer_unique_id,
      order_items_customers.order_status,
      order_items_customers.order_purchase_timestamp,
      order_items_customers.customer_city,
      order_items_customers.customer_state
    FROM
      order_items_customers
      JOIN products_categories ON order_items_customers.product_id = products_categories.product_id
  )
SELECT
  *
FROM
  sales_details
WHERE
  order_status = 'delivered';
