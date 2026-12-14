Use E_commerce

------------------- Queries -------------------
-----------------------------------------------

/*
Q1. Customer Analysis

How many customers are registered in each country? */


select country,count(user_name) as total_customers
from sales.Users
group by Country

Q2 /* Product Analysis
Which are the top 10 most expensive products, along with their company names and product categories? */

select top 10 product_name,company_name,category_name,product_price
from sales.products p
inner join sales.companies c
on p.company_id = c.company_id
inner join sales.category cg
on p.Category_id = cg.Category_id
order by Product_price desc

/* Q3. Order Analysis

How many orders are placed under each order status (Completed, Pending, Cancelled, and Refunded? */

select order_status,count(order_id) as Total_orders
from sales.orders
group by order_status

/* Q4. Payment Analysis

Which payment method is most commonly used by customers? */

select payment_method,count(user_name) as Total_users
from sales.Users u
inner join sales.orders o
on u.User_id = o.User_id
group by Payment_method
order by Total_users desc


/* Q5. Revenue Analysis

Which product categories generate the highest total revenue?*/

select category_name,sum(product_price) as Highest_reevenue
from sales.category cg
inner join sales.products p
on cg.Category_id = p.Category_id
group by Category_name
order by Highest_reevenue desc


/* Q6. Company Performance

Which companies generate the highest revenue from their products? */

select company_name,product_name,sum(product_price) as Highest_revenue
from sales.companies c
inner join sales.products p
on c.Company_id = p.Company_id
group by product_name,Company_name
order by highest_revenue desc

