CREATE DATABASE customer_insights_db;
USE customer_insights_db;
CREATE TABLE ecommerce ( order_id text, 
	order_date datetime, 
    order_year  int, 
    order_month  int, 
    order_day int, 
    order_hour int, 
    order_minute int, 
    order_second int, 
    is_weekend text, 
    order_status text, 
    return_reason text, 
    customer_id text, 
    customer_name text, 
    gender text, 
    age int, 
    customer_segment text, 
    country text, 
    city text, 
    customer_loyalty_score double, 
    total_orders_by_customer int, 
    account_creation_date text, 
    product_id text, 
    product_name text, 
    category text, 
    sub_category text, 
    brand text, 
    product_rating_avg double, 
    product_reviews_count int, 
    stock_quantity int, 
    unit_price_usd double, 
    quantity int, 
    discount_percent int, 
    discount_amount_usd double, 
    total_price_usd double, 
    cost_usd double,
    profit_usd double, 
    tax_usd double, 
    currency text, 
    payment_method text, 
    payment_status text, 
    installment_plan text, 
    shipping_method text, 
    shipping_cost_usd double, 
    delivery_days int, 
    shipping_country text, 
    warehouse_location text, 
    delivery_status text, 
    rating int, 
    review_sentiment text, 
    customer_feedback text, 
    coupon_used text, 
    coupon_code text, 
    campaign_source text, 
    device_type text, 
    traffic_source text, 
    session_duration_minutes double, 
    pages_visited int, 
    abandoned_cart_before text, 
    fraud_risk_score double, 
    profit_margin_percent double, 
    order_priority text, 
    support_ticket_created text
    );
    
LOAD DATA LOCAL INFILE '/Users/ummesaburanishad/Documents/Python Project/ecommerce_dataset_+1m.csv'
INTO TABLE ecommerce
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;

SELECT * FROM customer_insights_db.ecommerce;

SELECT *
FROM customer_insights_db.ecommerce
WHERE customer_id IS NOT NULL
AND quantity > 0
AND price > 0; 