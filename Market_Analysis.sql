show databases;

use project_orders;

show tables;

describe aisles;

describe departments;

describe order_products_train;

describe orders;

describe products;

select * from aisles;

select * from departments;

select * from order_products_train;

select * from orders;

select * from products;

# 1. What are the top 10 aisles with the highest number of products? 

select a.aisle_id,a.aisle , count(p.product_name) as total_products 
from aisles a 
join products p
on a.aisle_id=p.aisle_id
group by a.aisle_id,a.aisle
order by total_products desc limit 10;

# 2. How many unique departments are there in the dataset? 

select count(distinct(department)) from departments;

# 3.What is the distribution of products across departments? 

select d.department,count(p.product_name) as total_products
from departments d
join products p
on d.department_id=p.department_id
group by d.department_id
order by total_products desc;

# 4.What are the top 10 products with the highest reorder rates? 

select p.product_name,ROUND(AVG(op.reordered) * 100, 2) as total_orders
from orders o
join order_products_train op
on o.order_id=op.order_id
join products p
on op.product_id=p.product_id
group by p.product_id
order by total_orders desc limit 10;

# 5. How many unique users have placed orders in the dataset? 

select count(distinct(user_id)) from orders;

# 6. What is the average number of days between orders for each user? 

select round(avg(days_since_prior_order),2) as average_number_of_days 
from orders
where days_since_prior_order is not null 
group by user_id ;

# 7. What are the peak hours of order placement during the day? 

select order_hour_of_day, count(order_id) as total_orders  from orders group by  order_hour_of_day order by total_orders desc ;

# 8. How does order volume vary by day of the week? 

select order_dow, count(order_id) as volume 
from orders
group by order_dow
order by volume desc;

# 9. What are the top 10 most ordered products? 

select p.product_name,count(o.order_id) as total
from orders o 
join order_products_train op
on o.order_id=op.order_id
join products p
on op.product_id=p.product_id
group by p.product_name
order by total desc limit 10;

# 10. How many users have placed orders in each department? 

SELECT 
    d.department,
    COUNT(DISTINCT o.user_id) AS total_users
FROM orders o
JOIN order_products_train op
    ON o.order_id = op.order_id
JOIN products p
    ON op.product_id = p.product_id
JOIN departments d
    ON p.department_id = d.department_id
GROUP BY d.department_id, d.department
ORDER BY total_users DESC;

# 11. What is the average number of products per order? 

SELECT 
    AVG(product_count) AS average_products_per_order
FROM (
    SELECT 
        order_id,
        COUNT(product_id) AS product_count
    FROM order_products_train
    GROUP BY order_id
) as order_s;

# 12. What are the most reordered products in each department? 

select d.department, p.product_name, sum(op.reordered) as reorder
from order_products_train op
join products p
on op.product_id=p.product_id
join departments d
on p.department_id=d.department_id 
group by d.department_id , p.product_id
order by reorder desc;

# 13. How many products have been reordered more than once? 

SELECT COUNT(*) AS total_products
FROM (
    SELECT product_id
    FROM order_products_train
    WHERE reordered = 1
    GROUP BY product_id
    HAVING COUNT(*) > 1
) AS reordered_products;

# 14. What is the average number of products added to the cart per order? 

select avg(product_count) as avg_products
from (
 select order_id , count(product_id) as product_count 
 from order_products_train 
 group by order_id
 ) as cart_products;
 
 # 15. How does the number of orders vary by hour of the day? 

select order_hour_of_day, count(order_id) as no_order from orders group by order_hour_of_day order by no_order desc;

# 16. What is the distribution of order sizes (number of products per order)? 

select o.order_id, count(p.product_id) as no_products 
from products p
join order_products_train op
on p.product_id = op.product_id 
join orders o
on op.order_id=o.order_id 
group by o.order_id 
order by no_products desc;

# 17. What is the average reorder rate for products in each aisle? 

SELECT
    p.aisle_id,
    AVG(op.reordered) * 100 AS reorder_rate
FROM products p
JOIN order_products_train op
    ON p.product_id = op.product_id
GROUP BY p.aisle_id
ORDER BY reorder_rate DESC;

# 18. How does the average order size vary by day of the week? 

	SELECT
    o.order_dow,
    AVG(product_count) AS avg_order_size
FROM (
    SELECT
        order_id,
        COUNT(product_id) AS product_count
    FROM order_products_train
    GROUP BY order_id
) AS order_summary
JOIN orders o
    ON order_summary.order_id = o.order_id
GROUP BY o.order_dow
ORDER BY o.order_dow;

# 19. What are the top 10 users with the highest number of orders? 

select user_id, count(*) as total from orders group by user_id order by total desc limit 10;  

# 20. How many products belong to each aisle and department? 

select a.aisle , d.department, count(p.product_id) as product
from aisles a
join products p
on a.aisle_id=p.aisle_id 
join departments d
on p.department_id=d.department_id 
group by a.aisle,d.department
order by product desc;