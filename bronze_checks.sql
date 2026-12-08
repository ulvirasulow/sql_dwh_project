-- bronze checks

-- crm_cust_info

-- cust_id
select cust_id, count(*) as dublicates
from bronze.crm_cust_info
group by cust_id
having count(*) > 1 or cust_id is null;


--cust_key
select cst_key
from bronze.crm_cust_info
where cst_key != trim(cst_key);


-- cst_marital_status 
select distinct cst_marital_status 
from bronze.crm_cust_info;


-- cst_lastname
select cst_lastname 
from bronze.crm_cust_info
where cst_lastname != trim(cst_lastname);


-- cst_firstname
select cst_firstname 
from bronze.crm_cust_info
where cst_firstname  != trim(cst_firstname );


-- cst_gndr
select distinct cst_gndr 
from bronze.crm_cust_info;

select * from bronze.crm_cust_info;


--********************************************************************
--********************************************************************


-- crm_prd_info

-- prd_id
select prd_id, count(*) as dublicates
from bronze.crm_prd_info
group by prd_id
having count(*) > 1 or prd_id is null;


-- prd_key
select prd_key, count(*) as dublicates
from bronze.crm_prd_info
group by prd_key
having count(*) > 1 or prd_key is null;

select prd_key
from bronze.crm_prd_info
where prd_key != trim(prd_key);

-- prd_nm
select prd_nm
from bronze.crm_prd_info
where prd_nm != trim(prd_nm);


-- prd_cost
select prd_cost
from bronze.crm_prd_info
where prd_cost < 0 or prd_cost is null;


-- prd_line
select prd_line
from bronze.crm_prd_info
where prd_line is null;


-- prd_start_dt
select prd_start_dt
from bronze.crm_prd_info
where prd_start_dt is null;


-- prd_end_dt
select prd_end_dt
from bronze.crm_prd_info
where prd_end_dt is null;



select * from bronze.crm_prd_info;


--sales details

select nullif(sls_ship_dt, 0) as sls_ship_dt 
from bronze.crm_sales_details
where sls_ship_dt <= 0
or sls_ship_dt != 8
or sls_ship_dt > 20500101
or sls_ship_dt < 19000101;



select
sls_sales,
sls_price,
sls_quantity,
from bronze.crm_sales_details
where sls_sales != sls_price * sls_quantity
or sls_sales <= 0 or sls_price <= 0 or sls_quantity <= 0
or sls_sales is null or sls_price is null or sls_quantity is null;



select * from bronze.erp_cust_az12
where bdate > getdate() or bdate < '1920-01-01';


select
cid
from bronze.erp_loc_101;

select distinct cntry from bronze.erp_loc_101;


-- erp_px_cat_g1v2 table no need any transformation
select
id,
cat,
subcat,
maintenance
from bronze.erp_px_cat_g1v2

