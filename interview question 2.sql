USE ecommerce_interview;
select*from customers;
select*from orders;
-- Find customers who placed more than 5 orders.
select c.customer_id,c.customer_name,count(o.order_id) as total_orders from customers as c
join orders as o
on c.customer_id = o.customer_id
group by c.customer_id,c.customer_name
having count(o.order_id)>5;

-- Find top 5 customers based on total spending.
select* from customers;
select* from products;
select* from order_items;
select c.customer_id,c.customer_name, p.product_id,sum(oi.quantity*p.price) as total_spending from customers as c
join orders as o
on c.customer_id=o.customer_id
join order_items as oi
on o.order_id=oi.order_id
join products as p
on p.product_id=oi.product_id
group by c.customer_id,c.customer_name,p.product_id
order by Total_spending desc
limit 5;

-- Find products sold more than 30 times.
select p.product_id,product_name,sum(o.quantity) as sold_items from products as p
join order_items as o
on p.product_id=o.product_id
group by p.product_id,product_name
having sum(o.quantity)>30;

-- . Find categories generating revenue greater than 500000
select category,sum(oi.quantity*p.price) as Total_revenue from products as p
join order_items as oi
on p.product_id=oi.product_id
group by category
having sum(oi.quantity*p.price)>500000;

-- Find cities having more than 10 customers.
select city,count(customer_id) as cities_customers from customers
group by city
having count(customer_id)>10;
-- Find the top 5 highest-selling products.
select p.product_id,p.product_name,sum(oi.quantity) as highest_selling_product from products as p
join order_items as oi
on p.product_id=oi.product_id
group by Product_id,product_name
having sum(oi.quantity)
limit 5;
-- Find the top 3 most profitable products.
select p.product_id,p.product_name,sum(oi.quantity*price) as profitable_product from products as p
join order_items as oi
on p.product_id=oi.product_id
group by product_id,product_name
having sum(price)
limit 3;
-- CTE

With profitable_products  as(
select p.product_id,p.product_name,sum(oi.quantity*price) as profitable_product from products as p
join order_items as oi
on p.product_id=oi.product_id
group by product_id,product_name
having sum(price)
limit 3)
select* from profitable_products;

-- Find customers whose spending is above average customer spending
select*from customers;
select*from products;
select* from orders;
select* from order_items;
select o.customer_id,sum(oi.quantity*p.price) as Total_spending from orders as o
join order_items as oi
on o.order_id=oi.order_id
join products as p
on p.product_id=oi.product_id
group by o.customer_id
having sum(oi.quantity*price)>(
select avg(Total_spending) from
(select sum(oi.quantity*p.price)  as Total_spending from orders as o
join order_items as oi
on o.order_id=oi.order_id
join products as p
on p.product_id=oi.product_id
group by o.customer_id)as avg_table);

-- Find products contributing more than 10% of company revenue.
select p.product_id,p.product_name,sum(oi.quantity*p.price) as company_revenue from products as p
join order_items as oi
on p.product_id=oi.product_id
group by product_id,product_name
having sum(oi.quantity*p.price) >
( select sum(oi.quantity*p.price)*0.10 as company_revenue from order_items as oi
join products as p
on oi.product_id=p.product_id);

-- Find the city generating the highest revenue
select* from customers;
select* from products;
select*from orders;
select*  from order_items;
select c.city,sum(oi.quantity*p.price) as highest_revenue from customers as c
join orders as o
on c.customer_id=o.customer_id
join order_items as oi
on o.order_id=oi.order_id
join products as p
on p.product_id=oi.product_id
group by city
having sum(oi.quantity*p.price)
limit 1;