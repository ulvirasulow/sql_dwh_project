create or alter procedure silver.load_bronze as
begin
	
	declare @start_time DATETIME, @end_time DATETIME;
	begin try
		set @start_time = GETDATE();
		print('=================================');
		print('Silver layer started...');
		print('=================================');
		print(' ');
		print('*********************************');
		print('data load starting (crm tables)...');
		print('*********************************');

	-- crm_cust_info
	truncate table silver.crm_cust_info;
	insert into silver.crm_cust_info
	(
		cust_id,
		cst_key,
		cst_firstname,
		cst_lastname,
		cst_marital_status,
		cst_gndr,
		cst_create_date
	)
	select 
		cust_id,
		cst_key,
		trim(cst_firstname) as first_name,
		trim(cst_lastname) as last_name,
		case
			when upper(trim(cst_marital_status)) = 'M' then 'Married'
			when upper(trim(cst_marital_status)) = 'S' then 'Single'
			else 'qeyd edilmeyib'
		end cst_marital_status,
		case
			when upper(trim(cst_gndr)) = 'M' then 'Male'
			when upper(trim(cst_gndr)) = 'F' then 'Female'
			else 'qeyd edilmeyib'
		end cst_gender,
		cst_create_date
	from (
		select 
		*,
		row_number() over (partition by cust_id order by cst_create_date desc) as last_flag
		from bronze.crm_cust_info
		where cust_id is not null) as t
	where t.last_flag = 1;


	-- crm_prd_info

	truncate table silver.crm_prd_info;
	insert into silver.crm_prd_info(
		prd_id,
		cat_id,
		prd_key,
		prd_nm,
		prd_cost,
		prd_line,
		prd_start_dt,
		prd_end_dt
	)
	select
	prd_id,
	replace(substring(prd_key, 1, 5), '-', '_') as category_id,
	substring(prd_key, 7, len(prd_key)) as prd_key,
	prd_nm,
	isnull(prd_cost, 0) as prd_cost,
	case upper(trim(prd_line))
		when 'M' then 'Mountain'
		when 'R' then 'Road'
		when 'S' then 'Other Sales'
		when 'T' then 'Touring'
		else 'movcud deyil'
	end as prd_line,
	cast(prd_start_dt as date) as prd_start_dt,
	cast(dateadd(day, -1, lead(prd_start_dt) over (partition by prd_key order by prd_start_dt)) as date) as prd_end_dt
	from bronze.crm_prd_info;


	-- crm_sales_details

	truncate table silver.crm_sales_details;
	insert into silver.crm_sales_details(
		sls_ord_num,
		sls_prd_key,
		sls_cust_id,
		sls_order_dt,
		sls_ship_dt,
		sls_due_dt,
		sls_sales,
		sls_quantity,
		sls_price
	)
	select 
	sls_ord_num,
	sls_prd_key,
	sls_cust_id,
	case when sls_order_dt is null or len(sls_order_dt) != 8 then null
		else cast(cast(sls_order_dt as varchar) as date) 
		end as sls_order_dt,
	case when sls_ship_dt is null or len(sls_ship_dt) != 8 then null
		else cast(cast(sls_ship_dt as varchar) as date) 
		end as sls_ship_dt,
	case when sls_due_dt is null or len(sls_due_dt) != 8 then null
		else cast(cast(sls_due_dt as varchar) as date) 
		end as sls_due_dt,
	case when sls_sales is null or sls_sales <= 0 or sls_sales != sls_price * sls_quantity
		 then sls_quantity * ABS(sls_price)
		 else sls_sales
	end as sls_sales,
	sls_quantity,
	case when sls_price is null or sls_price <= 0
		 then sls_sales / nullif(sls_quantity, 0)
		 else sls_price
	end as sls_price
	from bronze.crm_sales_details;


		print('*********************************');
		print('data load is finished (for crm tables)');
		print('*********************************');
		print(' ');
		print(' ');
		print('*********************************');
		print('data load starting (erp tables)...');
		print('*********************************');


	-- erp_cust_az12

	truncate table silver.erp_cust_az12;
	insert into silver.erp_cust_az12(cid, bdate, gen)
	select 
	case when CID like 'NAS%' then SUBSTRING(cid, 4, LEN(cid))
		else cid
	end as cid,
	case when BDATE > getdate() then null
		else BDATE
	end as bdate,
	case when upper(trim(gen)) in ('M', 'MALE') then 'Male'
		 when upper(trim(gen)) in ('F', 'FEMALE') then 'Female'
		else 'teyin edilmeyib'
	end as gen
	from bronze.erp_cust_az12;


	-- erp_loc_101

	truncate table silver.erp_loc_101;
	insert into silver.erp_loc_101(cid, cntry)
	select
	replace(cid, '-', '') as cid,
	case when trim(cntry) = 'DE' then 'Germany'
		 when trim(cntry) in ('US', 'USA') then 'United States'
		 when trim(cntry) is null or trim(cntry) = '' then 'teyin edilmeyib'
		else trim(cntry)
	end as cntry
	from bronze.erp_loc_101;


	-- erp_px_cat_g1v2

	truncate table silver.erp_px_cat_g1v2;
	insert into silver.erp_px_cat_g1v2(
		id,
		cat,
		subcat,
		maintenance
	)
	select
	id,
	cat,
	subcat,
	maintenance
	from bronze.erp_px_cat_g1v2;

	set @end_time = GETDATE();

		print('*********************************');
		print('data load is finished (for erp tables)...');
		print('*********************************');

		print('load duration: ' + cast(datediff(second, @start_time, @end_time) as nvarchar) + ' seconds');

	end try
	begin catch
		print('*********************************');
		print('Silver load zamani error bas verdi');
		print('Error message : ' + ERROR_MESSAGE());
		print('Error number : '  + CAST(ERROR_NUMBER() as NVARCHAR));
		print('Error state : '   + CAST(ERROR_STATE() as NVARCHAR));
		print('*********************************');
	end catch
end;

exec silver.load_bronze;