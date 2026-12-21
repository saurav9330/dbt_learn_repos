with source as (
    select * from {{source('tpch','supplier')}}
),

renamed as (
    select
    S_SUPPKEY as supp_key,
S_NAME as supplier_name,
S_ADDRESS as supplier_address,
S_NATIONKEY as nation_key,
S_PHONE as supplier_phone,
S_ACCTBAL as supp_actual_balance,
S_COMMENT as supplier_comment
from source
)

select * from renamed