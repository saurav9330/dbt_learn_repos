with part_supp as (
    select * from {{source('tpch','partsupp')}}
),

renamed as (
    select
    PS_PARTKEY as part_key,
    PS_SUPPKEY as supp_key,
    PS_AVAILQTY as avail_qnty,
    PS_SUPPLYCOST as supply_cost,
    PS_COMMENT as part_supp_comment
    from part_supp
)

select * from renamed