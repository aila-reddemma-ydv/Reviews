USE eccomerse_db;

LOAD DATA LOCAL INFILE '/home/rgukt/Bridgelabz/Reviews/review-5/data/olist_customers_dataset.csv'
INTO TABLE customers
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    customer_id,
    customer_unique_id,
    customer_zip_code_prefix,
    customer_city,
    customer_state
);

LOAD DATA LOCAL INFILE '/home/rgukt/Bridgelabz/Reviews/review-5/data/olist_products_dataset.csv'
INTO TABLE products
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    product_id,
    product_category_name,
    product_name_length,
    product_description_length,
    product_photos_qty,
    product_weight_g,
    product_length_cm,
    product_height_cm,
    product_width_cm
);

LOAD DATA LOCAL INFILE '/home/rgukt/Bridgelabz/Reviews/review-5/data/olist_orders_dataset.csv'
INTO TABLE orders
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    order_id,
    customer_id,
    order_status,
    @purchase,
    @approved,
    @carrier,
    @delivered,
    @estimated
)
SET
    order_purchase_timestamp =
        NULLIF(@purchase, ''),

    order_approved_at =
        NULLIF(@approved, ''),

    order_delivered_carrier_date =
        NULLIF(@carrier, ''),

    order_delivered_customer_date =
        NULLIF(@delivered, ''),

    order_estimated_delivery_date =
        NULLIF(@estimated, '');
        
LOAD DATA LOCAL INFILE '/home/rgukt/Bridgelabz/Reviews/review-5/data/olist_order_items_dataset (1).csv'
INTO TABLE order_items
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    order_id,
    order_item_id,
    product_id,
    seller_id,
    shipping_limit_date,
    price,
    freight_value
);



LOAD DATA LOCAL INFILE '/home/rgukt/Bridgelabz/Reviews/review-5/data/olist_order_payments_dataset.csv'
INTO TABLE payments
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS
(
    order_id,
    payment_sequential,
    payment_type,
    payment_installments,
    payment_value
);
SELECT COUNT(*) AS total_customers
FROM customers;

SELECT COUNT(*) AS total_orders
FROM orders;

SELECT COUNT(*) AS total_products
FROM products;

SELECT COUNT(*) AS total_order_items
FROM order_items;

SELECT COUNT(*) AS total_payments
FROM payments;


SELECT
    o.order_id,
    c.customer_unique_id,
    DATE(o.order_purchase_timestamp) AS order_date,
    COALESCE(o.order_status, 'Unknown') AS order_status
FROM orders o
INNER JOIN customers c
    ON o.customer_id = c.customer_id LIMIT 3;
  #2  
SELECT
    p.product_id,
    p.product_category_name,
    COUNT(*) AS quantity_sold,
    SUM(oi.price) AS product_revenue
FROM order_items oi
INNER JOIN products p
    ON oi.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_category_name
ORDER BY product_revenue DESC
LIMIT 5;
#3
SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.price + oi.freight_value) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_unique_id
ORDER BY total_spending DESC LIMIT 5;

#3-1
SELECT
    c.customer_unique_id,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(oi.price + oi.freight_value) AS total_spending
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id
INNER JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_unique_id
ORDER BY total_spending DESC
LIMIT 10;

#3-2

SELECT
    c.customer_unique_id,
    COALESCE(
        SUM(oi.price + oi.freight_value),
        0
    ) AS total_spending
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_unique_id
ORDER BY total_spending DESC limit 10;
#4-1

SELECT
    p.payment_type AS payment_method,
    COUNT(DISTINCT p.order_id) AS order_count,
    SUM(p.payment_value) AS total_revenue
FROM payments p
INNER JOIN orders o
    ON p.order_id = o.order_id
GROUP BY
    p.payment_type
ORDER BY total_revenue DESC;

#4-2

SELECT
    payment_type AS payment_method,
    COUNT(DISTINCT order_id) AS order_count,
    SUM(payment_value) AS total_revenue,
    AVG(payment_value) AS average_payment
FROM payments
GROUP BY payment_type
ORDER BY total_revenue DESC;


#5
SELECT
    order_id,
    expected_delivery_date,
    delivery_date
FROM deliveries
WHERE delivery_date > expected_delivery_date;

#5-1
