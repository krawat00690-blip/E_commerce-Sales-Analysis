use E_commerce

/*  Q7. Customer Purchasing Behavior

Who are the top 10 customers based on their total purchase amount?*/

select top 10 user_name,sum(od.quantity * od.unit_price*(1- od.discount/100.0))
as Total_purchasing_amount
from sales.orders_details od
inner join sales.orders o
on o.Order_id = od.Order_id
inner join sales.Users u
on o.User_id = u.User_id
where Order_status = 'completed'
group by user_name
order by Total_purchasing_amount desc

/* Q8 Monthly Sales Analysis

How does total monthly revenue change over time, and which month generates the highest revenue? */

select year(order_date) as Order_year,
month(order_date)as Order_mmonth,
sum(od.quantity * unit_price * (1- od.discount/100.0)) as Monthly_revenue
from sales.orders_details od
inner join sales.orders o
on od.Order_id = o.Order_id
where Order_status = 'completed'
group by year(order_date),month(order_date)
order by monthly_revenue desc

/* Q9. Product Performance

Which 10 products have the highest sales quantity, and how much revenue does each product generate?*/

select top 10 product_name,od.quantity,sum(product_price) as Total_revenue
from sales.products p
inner join sales.Orders_details od
on p.product_id = od.product_id
group by product_name,quantity
order by total_revenue



/* Q10. Customer Segmentation

Which customers can be classified as high-value, medium-value, and low-value customers 
based on their total spending? */

with customer_spending as
(select user_name,sum(quantity * unit_price *(1 - discount/100.0)) as total_spending
from sales.Orders_details od
inner join sales.orders o
on o.Order_id = od.order_id
inner join sales.Users u
on u.user_id = o.User_id
group by user_name
)
select user_name,total_spending,
case
when total_spending >= 50000 
  then 'high_value'
when total_spending >=20000
  then 'Medium_value'
else 'Low_value'
end as customer_segment
from customer_spending
order by total_spending desc

/* Q11. Company Performance Ranking

Rank all companies based on their total revenue and identify the top-performing company in 
each country.*/

with company_revenue as
( select country,company_name,sum(quantity * unit_price * (1 - discount/100.0))
 as Total_revenue
 from sales.Orders_details od
 inner join sales.products p
 on p.Product_id = od.Product_id
 inner join sales.orders o
 on od.Order_id = o.order_id
 inner join sales.companies c
 on p.Company_id = c.Company_id
 group by country,Company_name
)
select country,company_name,total_revenue
from
( select * , rank() over(partition by country 
 order by total_revenue desc)
 as company_rank
 from company_revenue ) as ranked_companies
where company_rank = 1
order by Total_revenue desc


/* Q12. Order Cancellation and Refund Analysis

What percentage of total orders are cancelled or refunded, and which payment methods have 
the highest cancellation and refund rates?*/

select payment_method,count(order_id) as Total_orders,
 sum(case
 when Order_status = 'cancelled' then 1 else 0 end) as Cancelled_orders,
 sum(case 
 when order_status = 'refunded' then 1 else 0 end) as Refunded_orders,
 cast(round ( 100.0 *  sum(case 
 when Order_status = 'cancelled' then 1 else 0 end)/count(order_id),2) as decimal(10,2)) 
 as Cancelled_percentage,
 cast(round ( 100.0 *  sum(case 
 when Order_status = 'refunded' then 1 else 0 end)/count(order_id),2) as decimal(10,2))
 as refunded_percentage,
 cast(round ( 100.0 * sum( case 
 when order_status in ('cancelled','refunded') then 1 else 0 end)/count(order_id),2) 
 as decimal(10,2)) as combined_percentage
from sales.orders
group by Payment_method
order by combined_percentage desc


/* Q13. Overall Business Performance

Which product categories and companies contribute the most to overall business revenue,
and how do customer purchasing patterns influence their performance?*/


select category_name,company_name,
count(distinct o.order_id) as Total_orders,
sum(quantity) as Total_products_sold,
count(distinct user_id) as Total_customers,
sum(quantity * unit_price * (1- discount/100.0)) as Total_revenue
from sales.category cg
inner join sales.products p
on cg.category_id = p.category_id
inner join sales.Orders_details od
on p.Product_id = od.Product_id
inner join sales.companies c
on p.Company_id = c.Company_id
inner join sales.orders o
on od.order_id = o.Order_id
where order_status = 'completed'
group by Category_name,Company_name
order by Total_revenue desc