-- total customer by country
select country , count(customer_id) as total_customer
from gold.dim_customers  group by country order by total_customer desc;

-- gender distribution
select gender , count(customer_id) as total_customer
from gold.dim_customers  group by gender order by total_customer desc;

-- total_product by category
select prd_cat_nm , count(pro_name) as total_product
from gold.dim_products group by prd_cat_nm order by total_product desc;

-- what is avg cost in each categoey
select prd_cat_nm , avg(prod_cost) as avg_cost from gold.dim_products
group by prd_cat_nm order by avg_cost desc;

-- total revenue by category
select p.prd_cat_nm , sum(s.sales_amount) as total_revenue from gold.dim_products as p
left join gold.fact_sales as s on s.prod_key = p.prd_key
group by p.prd_cat_nm order by total_revenue desc;

-- what is distribution of sold iteams across country

select c.country , sum(s.quantity) as total_qty , 
round(sum(s.quantity) * 100.0 / sum(sum(s.quantity)) over(),2) as pct_of_total_qty
from gold.dim_customers as c inner join gold.fact_sales as s
on s.customer_key = c.customer_key
group by c.country order by total_qty desc;

-- which 5 product generate the higest revenue

select top 5 p.pro_name , sum(s.sales_amount) as total_revenue
from gold.dim_products as p inner join gold.fact_sales as s
on s.prod_key = p.prd_key group by p.pro_name
order by total_revenue desc;

-- what are top 5 worst performing product in term of sales
select top 5 p.pro_name , sum(s.sales_amount) as total_revenue
from gold.dim_products as p inner join gold.fact_sales as s
on s.prod_key = p.prd_key group by p.pro_name
order by total_revenue ;

-- Find the top 10 customers who have generated the highest revenue
select top 10 c.customer_key,
c.first_name,
c.last_name,
SUM(f.sales_amount) AS total_revenue
FROM gold.fact_sales f
left join gold.dim_customers c
on c.customer_key = f.customer_key
group by 
    c.customer_key,
    c.first_name,
    c.last_name
ORDER BY total_revenue DESC;

-- analyize sales performance over time
select year(order_date) as order_year , 
sum(sales_amount) as total_sales
from gold.fact_sales where year(order_date)is not null group by year(order_date)
order by 1


