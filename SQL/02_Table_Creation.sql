use ecommerce_analytics;

-- Portable schema reconstruction; compare with SHOW CREATE TABLE on your existing database.
-- Run on a fresh database only; existing tables are not modified.
create table if not exists customers (customer_id varchar(35) primary key, customer_unique_id varchar(35), customer_zip_code_prefix char(5), customer_city varchar(100), customer_state char(2));
create table if not exists orders (order_id varchar(35) primary key, customer_id varchar(35), order_status varchar(25), order_purchase_timestamp datetime, order_approved_at datetime, order_delivered_carrier_date datetime, order_delivered_customer_date datetime, order_estimated_delivery_date datetime, foreign key (customer_id) references customers(customer_id));
create table if not exists products (product_id varchar(35) primary key, product_category_name varchar(100), product_name_lenght int, product_description_lenght int, product_photos_qty int, product_weight_g int, product_length_cm int, product_height_cm int, product_width_cm int);
create table if not exists sellers (seller_id varchar(35) primary key, seller_zip_code_prefix char(5), seller_city varchar(100), seller_state char(2));
create table if not exists categorytranslation (product_category_name varchar(100), product_category_name_english varchar(100));
create table if not exists order_items (order_id varchar(35), order_item_id int, product_id varchar(35), seller_id varchar(35), shipping_limit_date datetime, price decimal(10,2), freight_value decimal(10,2), primary key(order_id,order_item_id), foreign key(order_id) references orders(order_id), foreign key(product_id) references products(product_id), foreign key(seller_id) references sellers(seller_id));
create table if not exists order_payments (order_id varchar(35), payment_sequential int, payment_type varchar(25), payment_installments int, payment_value decimal(10,2), primary key(order_id,payment_sequential), foreign key(order_id) references orders(order_id));
create table if not exists order_reviews (id int auto_increment primary key, review_id varchar(35), order_id varchar(35), review_score int, review_comment_title varchar(255), review_comment_message text, review_creation_date datetime, review_answer_timestamp datetime, foreign key(order_id) references orders(order_id));
create table if not exists geolocation (id int auto_increment primary key, geolocation_zip_code_prefix char(5), geolocation_lat double, geolocation_lng double, geolocation_city varchar(100), geolocation_state char(2));
