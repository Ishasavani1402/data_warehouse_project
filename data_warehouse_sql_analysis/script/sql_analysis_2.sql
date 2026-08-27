-- cumulative sales per month and running total sales over time

with a as (select datetrunc(month , order_date) as order_month , 
sum(sales_amount) as total_sales , 
avg(price) as avg_price from gold.fact_sales
group by datetrunc(month , order_date))
select order_month , total_sales  , avg_price , 
sum(total_sales) over (order by order_month) as running_total from a where order_month is not null
order by order_month

-- sales contribution by category
select p.prd_cat_nm , sum(s.sales_amount) as total_revenue , 
round(sum(s.sales_amount) * 100.0 / sum(sum(s.sales_amount)) over() , 2) as pct_of_total_sale
from gold.dim_products as p
left join gold.fact_sales as s on s.prod_key = p.prd_key
group by p.prd_cat_nm order by total_revenue desc;

-- base on product cost band total_products
with a as (select 
prd_key  , pro_name, prod_cost , 
case when prod_cost < 100 then 'below 100'
when prod_cost between 100 and 500 then '100-500'
when prod_cost between 500 and 1000 then '500-1000'
else 'above 1000' end as cost_rng  from gold.dim_products)
select cost_rng , count(prd_key) as total_products from a 
group by cost_rng order by total_products desc;

/*Group customers into three segments based on their spending behavior:
	- VIP: Customers with at least 12 months of history and spending more than €5,000.
	- Regular: Customers with at least 12 months of history but spending €5,000 or less.
	- New: Customers with a lifespan less than 12 months.
And find the total number of customers by each group
*/

with a as (select c.customer_key , sum(f.sales_amount) as total_spend , 
min(f.order_date) as first_order , max(f.order_date) as last_order , 
datediff(month , min(f.order_date) , max(f.order_date)) AS lifespan
from gold.dim_customers as c left join gold.fact_sales as f on
f.customer_key = c.customer_key group by c.customer_key),
b as (select customer_key , 
CASE WHEN lifespan >= 12 AND total_spend > 5000 THEN 'VIP(above 12 month and spent > 500)'
WHEN lifespan >= 12 AND total_spend <= 5000 THEN 'Regular (above 12 month but spent <= 5000)'
ELSE 'New (below 12 month)' END AS customer_segment 
from a)
select customer_segment  , count(customer_key) as total_customer
from b group by customer_segment order by total_customer desc;
