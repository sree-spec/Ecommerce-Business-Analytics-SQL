use ecommerce_analytics;

-- Study examples: pending practice and database validation. Requires MySQL 8+.
select order_id,product_id,price,row_number() over(order by price desc,order_id,order_item_id) as row_num from order_items;
select product_id,price,rank() over(order by price desc) as price_rank from order_items;
select product_id,price,dense_rank() over(order by price desc) as price_rank from order_items;
select seller_id,product_id,price,rank() over(partition by seller_id order by price desc) as seller_rank from order_items;
select order_id,order_item_id,price,sum(price) over(order by order_id,order_item_id rows between unbounded preceding and current row) as running_total from order_items;
select seller_id,product_id,price,sum(price) over(partition by seller_id) as seller_total from order_items;
select product_id,price,round(avg(price) over(),2) as average_price from order_items;
with monthly as (select month(order_purchase_timestamp) as order_month,count(*) as total_orders from orders where year(order_purchase_timestamp)=2017 group by month(order_purchase_timestamp)) select order_month,total_orders,lag(total_orders) over(order by order_month) as previous_month_orders,lead(total_orders) over(order by order_month) as next_month_orders from monthly order by order_month;
