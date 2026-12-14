use ecommerce_analytics;

-- Sales value is recorded item price, not recognized revenue or profit.
-- 1
select order_status, count(*) as total_orders from orders group by order_status order by total_orders desc;
-- 2
select sum(price) as total_sales, sum(freight_value) as total_freight, avg(price) as average_price from order_items;
-- 3
select max(price) as max_price, min(price) as min_price, round(avg(price),2) as avg_price, count(distinct product_id) as unique_products from order_items;
-- 4
select seller_id, sum(price) as total_sales, count(*) as items from order_items group by seller_id order by total_sales desc limit 10;
-- 5
select product_id, count(*) as items, sum(price) as total_sales from order_items group by product_id order by items desc limit 5;
-- 6
select payment_type, count(*) as transactions, sum(payment_value) as total_payment, round(avg(payment_value),2) as avg_payment from order_payments group by payment_type order by total_payment desc;
-- 7
select review_score, count(*) as total_reviews, round(count(*)*100.0/(select count(*) from order_reviews),2) as percentage from order_reviews group by review_score order by review_score desc;
-- 8
select count(*) as total_orders, sum(case when order_status='canceled' then 1 else 0 end) as canceled_orders, round(sum(case when order_status='canceled' then 1 else 0 end)*100.0/nullif(count(*),0),2) as cancellation_percentage from orders;
-- 9
select count(*) as total_orders, sum(case when order_status='delivered' then 1 else 0 end) as delivered_orders, sum(case when order_status='shipped' then 1 else 0 end) as shipped_orders, round(sum(case when order_status='delivered' then 1 else 0 end)*100.0/nullif(count(*),0),2) as delivery_percentage from orders;
-- 10
select customer_state, count(distinct customer_unique_id) as unique_customers from customers group by customer_state order by unique_customers desc limit 5;
-- 11
select payment_type, sum(payment_value) as total_payment, round(avg(payment_installments),2) as avg_installments from order_payments group by payment_type having sum(payment_value)>100000 order by total_payment desc;
-- 12
select customer_unique_id, count(customer_id) as order_count from customers group by customer_unique_id having count(customer_id)>1 order by order_count desc limit 10;
-- 13
select seller_id, count(distinct order_id) as unique_orders, sum(price) as total_sales, round(avg(price),2) as avg_price from order_items group by seller_id having sum(price)>50000 order by total_sales desc limit 5;
-- 14
select product_category_name, count(*) as total_products, round(avg(product_weight_g),2) as average_weight from products where product_category_name is not null group by product_category_name having count(*)>100 order by avg(product_weight_g) desc limit 5;
-- 15
select seller_id, sum(price) as total_sales, sum(freight_value) as total_freight, round(sum(freight_value)*100.0/sum(price),2) as freight_percentage from order_items group by seller_id having sum(price)>10000 order by total_freight desc limit 5;
