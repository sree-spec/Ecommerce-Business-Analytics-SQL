use ecommerce_analytics;

select order_id,product_id,price from order_items where price>(select avg(price) from order_items) order by price desc;
-- Additional practice
select order_id,payment_type,payment_value from order_payments where payment_value>(select avg(payment_value) from order_payments where payment_type='credit_card') order by payment_value desc;
