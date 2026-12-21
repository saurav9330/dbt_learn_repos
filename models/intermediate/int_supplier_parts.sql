with partsupp as (
    select * from {{ref("stg_part_supp")}}
),

nation as (
    select * from {{ref("stg_nation")}}
),

region as (
    select * from {{ref("stg_region")}}
),

supplier as (
    select * from {{ref("stg_supplier")}}
),
enriched as (
select p.part_key,p.supp_key,p.avail_qnty,p.supply_cost , s.supplier_name,s.supp_actual_balance, n.nation_name,n.region_key
from partsupp p
left join supplier s on p.supp_key=s.supp_key
left join nation n on s.nation_key=n.nation_key
left join region r on r.REGION_KEY=n.region_key
)

select * from enriched