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
round(sum(s.sales_amount) * 100.0 / sum(sum(s.sales_amount)) over() , 2) as pct_of_total_sale from gold.dim_products as p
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
