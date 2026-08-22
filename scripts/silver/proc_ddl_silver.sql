
-- -- in below query check data quality for bronze and resolve it and after that add that same 
-- data into silver 

insert into silver.crm_cust_info(
cst_id , cst_key , cst_firstname , 
cst_lastname , cst_gender , cst_marital_status , 
cst_create_date)

select cst_id , cst_key , 
trim(cst_firstname) as cst_firstname , 
trim(cst_lastname) as cst_lastname,
case when cst_gender = 'F' then 'Female'
when cst_gender = 'M' then 'Male'
else 'n/a' end as cst_gender , 
case when cst_marital_status = 'S' then 'Single'
when cst_marital_status = 'M' then 'Married' end as cst_marital_status , 
cst_create_date from ( 
select *  , row_number() over(partition by cst_id order by cst_create_date) as flag_last 
from bronze.crm_cust_info where cst_id is not null )t where flag_last = 1;

insert into silver.crm_prd_info(
prd_id , cat_id , prd_key , 
prd_nm , prd_cost , prd_line , 
prd_start_dt , prd_end_dt)

select prd_id  , replace(substring(prd_key, 1 , 5) ,'-' , '_')  as cat_id , 
substring(prd_key , 7 , len(prd_key)) as prd_key , 
prd_nm , isnull(prd_cost , 0) as prd_cost,
case when prd_line = 'R' then 'Road'
when prd_line = 'S' then 'Other sales' 
when prd_line = 'M' then 'Mountain'
when prd_line = 'T' then 'Touring'
else 'n/a' end as prd_line , 
cast(prd_start_dt as date) as prd_start_dt, 
cast(lead(prd_start_dt) over(partition by prd_key order by prd_start_dt)-1 as date) as prd_end_dt
from bronze.crm_prd_info;

select * from silver.crm_prd_info;