select
prd_id,
prd_key,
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
prd_start_dt,
prd_end_dt
from bronze.crm_prd_info;



select distinct prd_line from bronze.crm_prd_info








select * from bronze.crm_prd_info;