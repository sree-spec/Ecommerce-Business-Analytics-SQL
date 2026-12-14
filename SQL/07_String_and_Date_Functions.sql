use ecommerce_analytics;

select month(order_purchase_timestamp) as order_month,count(*) as total_orders from orders where year(order_purchase_timestamp)=2017 group by month(order_purchase_timestamp) order by order_month;
select year(order_purchase_timestamp) as order_year,count(*) as total_orders,count(case when order_status='delivered' then 1 end) as delivered_orders from orders group by year(order_purchase_timestamp) order by order_year;
select customer_id,upper(trim(customer_city)) as normalized_city from customers;
-- Additional practice
select order_id,date(order_purchase_timestamp) as purchase_date,date(order_delivered_customer_date) as delivery_date,datediff(order_delivered_customer_date,order_purchase_timestamp) as delivery_days from orders where order_status='delivered' and order_delivered_customer_date is not null order by delivery_days desc;
