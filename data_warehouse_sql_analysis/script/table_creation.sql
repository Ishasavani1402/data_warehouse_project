use master;
go

-- Drop and recreate the 'DataWarehouseAnalytics' database
IF EXISTS (SELECT 1 FROM sys.databases WHERE name = 'DataWarehouseAnalytics')
BEGIN
    ALTER DATABASE DataWarehouseAnalytics SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE DataWarehouseAnalytics;
END;
GO

create database DataWarehouseAnalytics;
go

use DataWarehouseAnalytics;
go

create schema gold;
go

CREATE TABLE gold.dim_customers(
	customer_key int,
	customer_id int,
	customer_number nvarchar(50),
	first_name nvarchar(50),
	last_name nvarchar(50),
	country nvarchar(50),
	marital_status nvarchar(50),
	gender nvarchar(50),
	birthdate date,
	create_date date
);
GO

CREATE TABLE gold.dim_products(
	prd_key int ,
	pro_id int ,
	prd_num nvarchar(50) ,
	pro_name nvarchar(50) ,
	cat_id nvarchar(50) ,
	prd_cat_nm nvarchar(50) ,
	prd_subcat_nm nvarchar(50) ,
	maintenance nvarchar(50) ,
	prod_cost int,
	product_line nvarchar(50),
	prd_start_dt dat
);
GO

CREATE TABLE gold.fact_sales(
	order_num nvarchar(50),
	prod_key int,
	customer_key int,
	order_date date,
	shipping_date date,
	sales_due_date date,
	sales_amount int,
	quantity tinyint,
	price int 
);
GO
