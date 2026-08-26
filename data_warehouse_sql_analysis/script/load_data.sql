truncate table gold.dim_customers;
go

bulk insert gold.dim_customers
from 'D:\data_warehouse_project\data_warehouse_sql_analysis\datasets\gold.dim_customers.csv'
with (
firstrow = 2,
fieldterminator = ',',
tablock
); 

truncate table gold.dim_products;
go
bulk insert gold.dim_products
from 'D:\data_warehouse_project\data_warehouse_sql_analysis\datasets\gold.dim_products.csv'
with (
firstrow = 2,
fieldterminator = ',',
tablock
); 

truncate table gold.fact_sales
go

bulk insert gold.fact_sales
from 'D:\data_warehouse_project\data_warehouse_sql_analysis\datasets\gold.fact_sales.csv'
with (
firstrow = 2,
fieldterminator = ',',
tablock
); 
