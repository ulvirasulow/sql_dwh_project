/*select cust_id, count(*) from(
select
ci.cust_id,
ci.cst_key,
ci.cst_firstname,
ci.cst_lastname,
ci.cst_marital_status,
ci.cst_gndr,
ci.cst_create_date,
ca.BDATE,
ca.GEN,
loc.CNTRY
from silver.crm_cust_info as ci
left join silver.erp_cust_az12 as ca
	on ci.cst_key = ca.cid
left join silver.erp_loc_101 as loc
	on ci.cst_key = loc.CID
) as t
group by cust_id
having count(*) >1*/


create view gold.dim_customers as
select
	row_number() over (order by cust_id) as customer_key,
	ci.cust_id as customer_id,
	ci.cst_key as customer_number,
	ci.cst_firstname as first_name,
	ci.cst_lastname as last_name,
	loc.CNTRY as country,
	ci.cst_marital_status as marital_status,
	case when ci.cst_gndr != 'qeyd edilmeyib' then ci.cst_gndr
		 else coalesce(ca.gen, 'teyin edilmeyib')
	end as gender,
	ca.BDATE as birth_date,
	ci.cst_create_date as create_date
from silver.crm_cust_info as ci
left join silver.erp_cust_az12 as ca
	on ci.cst_key = ca.cid
left join silver.erp_loc_101 as loc
	on ci.cst_key = loc.CID



create view gold.dim_products as
select
row_number() over (order by pn.prd_start_dt, pn.prd_key) as product_key,
pn.prd_id		as product_id,
pn.prd_key		as product_number,
pn.prd_nm		as product_name,
pn.cat_id		as category_id,
pc.cat			as category,
pc.subcat		as subcategory,
pc.maintenance,
pn.prd_cost		as product_cost,
pn.prd_line		as product_line,
pn.prd_start_dt as start_date
from silver.crm_prd_info pn
left join silver.erp_px_cat_g1v2 pc
	on pn.cat_id = pc.id
where pn.prd_end_dt is null


create view gold.fact_sales as
select
sd.sls_ord_num		as order_number,
pn.product_key		as product_key,
dc.customer_key		as customer_key,
sd.sls_order_dt		as order_date,
sd.sls_ship_dt		as ship_date,
sd.sls_due_dt		as due_date,
sd.sls_sales		as sales,
sd.sls_quantity		as quantity,
sd.sls_price		as price
from silver.crm_sales_details as sd
 left join gold.dim_products as pn
 on sd.sls_prd_key = pn.product_number
 left join gold.dim_customers as dc
 on sd.sls_cust_id = dc.customer_id;