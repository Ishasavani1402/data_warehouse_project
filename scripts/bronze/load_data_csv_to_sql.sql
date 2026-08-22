-- this is 3rd file where load data from csv to sql 
-- It performs the following actions:
--     - Truncates the bronze tables before loading data.
--     - Uses the `BULK INSERT` command to load data from csv Files to bronze tables.

USE DataWarehouse;
GO

create or alter procedure bronze.load_bronze as
begin
	begin try 
		print '=========================================';
		print 'loading bronze layer';
		print '=========================================';

		print '----------------------------------- ';
		print 'loading CRM tables' ;
		print '----------------------------------- ';
		truncate table bronze.crm_cust_info;

		bulk insert bronze.crm_cust_info
		from 'D:\data_warehouse_project\datasets\source_crm\cust_info.csv'
		with (
		firstrow = 2 , 
		fieldterminator = ',' , 
		tablock
		);

		truncate table bronze.crm_prd_info;

		bulk insert bronze.crm_prd_info
		from 'D:\data_warehouse_project\datasets\source_crm\prd_info.csv'
		with (
		firstrow = 2 , 
		fieldterminator = ',' , 
		tablock
		);

		truncate table bronze.crm_sales_details;

		bulk insert bronze.crm_sales_details
		from 'D:\data_warehouse_project\datasets\source_crm\sales_details.csv'
		with (
		firstrow = 2 , 
		fieldterminator = ',' , 
		tablock
		);

		print '----------------------------------- ';
		print 'loading ERP tables' ;
		print '----------------------------------- ';

		truncate table bronze.erp_cust_az12;

		bulk insert bronze.erp_cust_az12
		from 'D:\data_warehouse_project\datasets\source_erp\CUST_AZ12.csv'
		with (
		firstrow = 2 , 
		fieldterminator = ',' , 
		tablock
		);

		truncate table bronze.erp_loc_a101;

		bulk insert bronze.erp_loc_a101
		from 'D:\data_warehouse_project\datasets\source_erp\LOC_A101.csv'
		with (
		firstrow = 2 , 
		fieldterminator = ',' , 
		tablock
		);

		truncate table bronze.erp_px_cat_g1v2;

		bulk insert bronze.erp_px_cat_g1v2
		from 'D:\data_warehouse_project\datasets\source_erp\PX_CAT_G1V2.csv'
		with (
		firstrow = 2 , 
		fieldterminator = ',' , 
		tablock
		);

		print '============================';
		print 'bronze layer load complate';
		print '============================';
	end try
	begin catch
		print '============================';
		print 'error during bronze layer load';
		print 'error message : ' + error_message();
		print 'error code : ' + cast (error_number() as nvarchar);
		print '============================';


	end catch

end;
GO

exec bronze.load_bronze;

