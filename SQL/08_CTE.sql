use ecommerce_analytics;

with seller_sales as (select seller_id,sum(price) as total_sales from order_items group by seller_id) select seller_id,total_sales from seller_sales where total_sales>50000 order by total_sales desc;
with total_payments as (select order_id,sum(payment_value) as total_sum from order_payments group by order_id) select order_id,total_sum from total_payments where total_sum>1000 order by total_sum desc;
with total as (select customer_unique_id,count(customer_id) as num from customers group by customer_unique_id) select customer_unique_id,num from total where num>2 order by num desc;
