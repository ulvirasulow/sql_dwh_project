-- silver checks

-- cust info
select cust_id, count(*) as dublicates
from silver.crm_cust_info
group by cust_id
having count(*) > 1 or cust_id is null;


select cst_firstname 
from silver.crm_cust_info
where cst_firstname != trim(cst_firstname);


select cst_lastname 
from silver.crm_cust_info
where cst_lastname != trim(cst_lastname);


select distinct cst_marital_status 
from silver.crm_cust_info;


select distinct cst_gndr 
from silver.crm_cust_info;


select * from silver.crm_cust_info;



-- prd info

-- prd_id
select prd_id, count(*) as dublicates
from silver.crm_prd_info
group by prd_id
having count(*) > 1 or prd_id is null;


-- prd_key
select prd_key, count(*) as dublicates
from silver.crm_prd_info
group by prd_key
having count(*) > 1 or prd_key is null;

select prd_key
from silver.crm_prd_info
where prd_key != trim(prd_key);

-- prd_nm
select prd_nm
from silver.crm_prd_info
where prd_nm != trim(prd_nm);


-- prd_cost
select prd_cost
from silver.crm_prd_info
where prd_cost < 0 or prd_cost is null;


-- prd_line
select prd_line
from silver.crm_prd_info
where prd_line is null;


-- prd_start_dt
select prd_start_dt
from silver.crm_prd_info
where prd_start_dt is null;


-- prd_end_dt
select prd_end_dt
from silver.crm_prd_info
where prd_end_dt is null;



select * from silver.crm_prd_info;


-- sls

select
sls_sales,
sls_price,
sls_quantity
from silver.crm_sales_details
where sls_sales != sls_price * sls_quantity
or sls_sales <= 0 or sls_price <= 0 or sls_quantity <= 0
or sls_sales is null or sls_price is null or sls_quantity is null;


-- erp

select *from silver.erp_cust_az12
where bdate > getdate() or bdate < '1900-01-01';

select distinct gen from silver.erp_cust_az12;



select * from silver.erp_loc_101;
select distinct cntry from silver.erp_loc_101;


select
*
from silver.erp_px_cat_g1v2
