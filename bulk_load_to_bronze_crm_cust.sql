-- bronze load all tables (procedure)

create or alter procedure bronze.load_bronze as
begin
	declare @start_time DATETIME, @end_time DATETIME;
	begin try
		set @start_time = GETDATE();
		print('=================================');
		print('Bronze layer started...');
		print('=================================');
		print(' ');
		print('*********************************');
		print('data load starting (crm tables)...');
		print('*********************************');


		truncate table bronze.crm_cust_info;
		bulk insert bronze.crm_cust_info
		from 'C:\Users\Ulvi\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\cust_info.csv'
		with(
			firstrow = 2,
			fieldterminator = ',',
			tablock
		);
		select count(*) as toplam from bronze.crm_cust_info;

		truncate table bronze.crm_prd_info;
		bulk insert bronze.crm_prd_info
		from 'C:\Users\Ulvi\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\prd_info.csv'
		with(
			firstrow = 2,
			fieldterminator = ',',
			tablock
		);
		select count(*) as toplam from bronze.crm_prd_info;

		truncate table bronze.crm_sales_details;
		bulk insert bronze.crm_sales_details
		from 'C:\Users\Ulvi\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_crm\sales_details.csv'
		with(
			firstrow = 2,
			fieldterminator = ',',
			tablock
		);
		select count(*) as toplam from bronze.crm_sales_details;

		print('*********************************');
		print('data load is finished (for crm tables)');
		print('*********************************');
		print(' ');
		print(' ');
		print('*********************************');
		print('data load starting (erp tables)...');
		print('*********************************');

		truncate table bronze.erp_cust_az12;
		bulk insert bronze.erp_cust_az12
		from 'C:\Users\Ulvi\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\CUST_AZ12.csv'
		with(
			firstrow = 2,
			fieldterminator = ',',
			tablock
		);
		select count(*) as toplam from bronze.erp_cust_az12;

		truncate table bronze.erp_loc_101;
		bulk insert bronze.erp_loc_101
		from 'C:\Users\Ulvi\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\LOC_A101.csv'
		with(
			firstrow = 2,
			fieldterminator = ',',
			tablock
		);
		select count(*) as toplam from bronze.erp_loc_101;

		truncate table bronze.erp_px_cat_g1v2;
		bulk insert bronze.erp_px_cat_g1v2
		from 'C:\Users\Ulvi\Downloads\sql-data-warehouse-project\sql-data-warehouse-project\datasets\source_erp\PX_CAT_G1V2.csv'
		with(
			firstrow = 2,
			fieldterminator = ',',
			tablock
		);
		select count(*) as toplam from bronze.erp_px_cat_g1v2;

		set @end_time = GETDATE();

		print('*********************************');
		print('data load is finished (for erp tables)...');
		print('*********************************');

		print('load duration: ' + cast(datediff(second, @start_time, @end_time) as nvarchar) + ' seconds');

	end try
	begin catch
		print('*********************************');
		print('bronz load zamani error bas verdi');
		print('Error message : ' + ERROR_MESSAGE());
		print('Error number : '  + CAST(ERROR_NUMBER() as NVARCHAR));
		print('Error state : '   + CAST(ERROR_STATE() as NVARCHAR));
		print('*********************************');
	end catch
end


-- exec bronze.load_bronze;
