-- silver checks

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