select * from gold.dim_customers;
select * from gold.dim_products;
select * from gold.fact_sales;

 -- explor all object in database
select * from INFORMATION_SCHEMA.TABLES;

 -- explor all columns in database
select * from INFORMATION_SCHEMA.COLUMNS
where TABLE_NAME = 'dim_customers';

-- explor dimension (unique values in columns)
-- country
select distinct(country) from gold.dim_customers

-- categories
select distinct prd_cat_nm , prd_subcat_nm  from gold.dim_products
order by 1 ,2

-- find the date of first and last order date
select min(order_date) as first_order , 
max(order_date) as last_order ,
DATEDIFF(month , min(order_date) , max(order_date)) as order_year_rng 
from gold.fact_sales;

-- find younest and oldest customers
select min(birthdate) as oldest , 
DATEDIFF(year , min(birthdate) , getdate()) as oldest_age,
max(birthdate) as youngest , 
DATEDIFF(year , max(birthdate) , getdate()) as youngest_age
from gold.dim_customers;

-- measures
-- total sales
select sum(sales_amount) as total_sale from gold.fact_sales

-- total iteams are sold
select sum(quantity) as total_sold_iteam from gold.fact_sales;

-- average selling price
select avg(price) as avg_sale_price from gold.fact_sales;

-- total orders
select  count(distinct order_num) as total_order from gold.fact_sales;

-- total products
select  count (distinct pro_name) as total_product from gold.dim_products;

-- total customers
select count(distinct customer_id) as total_customer from gold.dim_customers;

-- total customers that place order
select count(distinct customer_key) as order_placed_customer from gold.fact_sales;


-- report type view
SELECT 'Total Sales' AS measure_name, SUM(sales_amount) AS measure_value FROM gold.fact_sales
UNION ALL
SELECT 'Total Quantity', SUM(quantity) FROM gold.fact_sales
UNION ALL
SELECT 'Average Price', AVG(price) FROM gold.fact_sales
UNION ALL
SELECT 'Total Orders', COUNT(DISTINCT order_num) FROM gold.fact_sales
UNION ALL
SELECT 'Total Products', COUNT(DISTINCT pro_name) FROM gold.dim_products
UNION ALL
SELECT 'Total Customers', COUNT(customer_key) FROM gold.dim_customers;