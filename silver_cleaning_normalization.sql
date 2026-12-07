-- silver cleaning and normalization

-- silver crm_cust_info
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
	where cust_id is not null)t
where last_flag = 1;


select count(*) from silver.crm_cust_info;


-- silver crm_prd_info
select 














select * from silver.crm_prd_info;


