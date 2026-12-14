use ecommerce_analytics;

-- Read-only quality checks; investigate before modifying source records.
select 'customers' as table_name, count(*) as row_count from customers union all select 'orders', count(*) from orders union all select 'products', count(*) from products union all select 'sellers', count(*) from sellers union all select 'order_items', count(*) from order_items union all select 'order_payments', count(*) from order_payments union all select 'order_reviews', count(*) from order_reviews union all select 'geolocation', count(*) from geolocation union all select 'categorytranslation', count(*) from categorytranslation;
select * from customers where customer_unique_id is null or trim(customer_unique_id) = '';
select * from customers where length(customer_zip_code_prefix) <> 5;
select customer_id, upper(trim(customer_state)) as normalized_state, lpad(customer_zip_code_prefix,5,'0') as normalized_zip from customers;
select * from products where product_category_name is null or trim(product_category_name) = '';
select product_id, coalesce(nullif(trim(product_category_name),''),'unknown') as clean_category from products;
select * from products where product_weight_g <= 0 or product_weight_g is null;
select * from order_items where price <= 0 or price is null or freight_value < 0;
select * from order_payments where payment_value < 0 or payment_installments < 0;
select * from order_reviews where review_score not between 1 and 5 or review_score is null;
select * from order_reviews where review_answer_timestamp < review_creation_date;
select * from orders where order_delivered_customer_date < order_purchase_timestamp;
select review_id, order_id, count(*) as occurrences from order_reviews group by review_id, order_id having count(*) > 1;
select * from order_items where price > 2 * (select avg(price) from order_items);
