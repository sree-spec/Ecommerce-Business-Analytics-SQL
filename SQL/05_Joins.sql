use ecommerce_analytics;

select o.order_id,o.customer_id,c.customer_city,c.customer_state,o.order_status from orders o inner join customers c on o.customer_id=c.customer_id;
select p.product_category_name,count(i.order_item_id) as total_items_sold,sum(i.price) as total_sales,round(avg(i.price),2) as average_price from order_items i inner join products p on i.product_id=p.product_id group by p.product_category_name order by total_sales desc limit 5;
-- Additional practice: retain all products, even those without matching items.
select p.product_id, count(i.order_id) as item_count from products p left join order_items i on p.product_id=i.product_id group by p.product_id;
