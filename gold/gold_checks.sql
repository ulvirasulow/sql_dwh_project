-- gold checks

select prd_key, count(*) from(
select
pn.prd_id,
pn.cat_id,
pn.prd_key,
pn.prd_nm,
pn.prd_cost,
pn.prd_line,
pn.prd_start_dt,
pc.cat,
pc.subcat,
pc.maintenance
from silver.crm_prd_info pn
left join silver.erp_px_cat_g1v2 pc
	on pn.cat_id = pc.id
where pn.prd_end_dt is null
)t group by prd_key
having count(*) > 1


select distinct
ci.cst_gndr,
ca.gen,
case when ci.cst_gndr != 'qeyd edilmeyib' then ci.cst_gndr
	 else coalesce(ca.gen, 'teyin edilmeyib')
end as new_gender
from silver.crm_cust_info as ci
left join silver.erp_cust_az12 as ca
	on ci.cst_key = ca.cid
order by 1,2;

select distinct gender from gold.dim_customers;

select distinct gender from gold.dim_customers;

select * from gold.dim_products where product_cost<0;

select * from gold.fact_sales f
left join gold.dim_customers c
on c.customer_key = f.customer_key
left join gold.dim_products p
on p.product_key = f.product_key
where c.customer_key is null or p.product_key is null;