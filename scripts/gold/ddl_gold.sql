if OBJECT_ID ('gold.dim_customers' , 'V') is not null
	drop view gold.dim_customers;
go

create view gold.dim_customers as 
select 
ROW_NUMBER() over(order by cst_id) as customer_key , 
ci.cst_id as customer_id, 
ci.cst_key as customer_number, 
ci.cst_firstname as first_name, 
ci.cst_lastname as last_name,
ci.cst_marital_status as marital_status , 
case when ci.cst_gender != 'n/a' then ci.cst_gender
else coalesce(ca.gen , 'n/a') end  as gender, 
ci.cst_create_date as create_date ,
ca.bdate as birth_date,
la.cntry as country
from silver.crm_cust_info as ci 
left join silver.erp_cust_az12  as ca
on ci.cst_key = ca.cid
left join silver.erp_loc_a101 as la
on ci.cst_key = la.cid ;

if OBJECT_ID ('gold.dim_products' , 'V') is not null
	drop view gold.dim_products;
go

create view gold.dim_products as 
select 
ROW_NUMBER() over(order by pn.prd_start_dt , pn.prd_key) as prd_key , 
pn.prd_id as pro_id ,
pn.prd_key as prd_num , 
pn.prd_nm as pro_name , 
pn.cat_id as cat_id, 
pc.cat as prd_cat_nm , 
pc.subcat as prd_subcat_nm, 
pc.maintenance as maintenance, 
pn.prd_cost as prod_cost, 
pn.prd_line as product_line, 
pn.prd_start_dt as prd_start_dt
from silver.crm_prd_info as pn
left join silver.erp_px_cat_g1v2 as pc
on pn.cat_id = pc.id
where prd_end_dt is null; -- filter out all historical data   

if OBJECT_ID ('gold.fact_sales' , 'V') is not null
	drop view gold.fact_sales;
go

create view gold.fact_sales as 
select sd.sls_ord_num as order_num,
pr.prd_key as prod_key, 
cu.customer_key , 
sd.sls_order_dt as order_date, 
sd.sls_ship_dt as shipping_date, 
sd.sls_due_dt as sales_due_date, 
sd.sls_sales as sales_amount, 
sd.sls_quantity as quantity, 
sd.sls_price as price
from silver.crm_sales_details as sd
left join gold.dim_products pr 
on pr.prd_num = sd.sls_prd_key
left join	gold.dim_customers as cu
on sd.sls_cust_id = cu.customer_id;  
