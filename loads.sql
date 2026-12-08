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




select 
sls_ord_num,
sls_prd_key,
sls_cust_id,
case when sls_order_dt is null or len(sls_order_dt) != 8 then null
	else cast(cast(sls_order_dt as varchar) as date) 
	end as sls_order_dt,
case when sls_ship_dt is null or len(sls_order_dt) != 8 then null
	else cast(cast(sls_order_dt as varchar) as date) 
	end as sls_order_dt,
case when sls_due_dt is null or len(sls_order_dt) != 8 then null
	else cast(cast(sls_order_dt as varchar) as date) 
	end as sls_order_dt,
sls_sales,
sls_quantity,
sls_price
from bronze.crm_sales_details;


select distinct prd_line from bronze.crm_prd_info



select * from silver.crm_prd_info;




select * from bronze.crm_prd_info;