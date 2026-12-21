with source as(
    select * from {{source('tpch','nation')}}
),

renamed as (
    select
N_NATIONKEY as nation_key,
N_NAME as nation_name,
N_REGIONKEY as region_key,
N_COMMENT as nation_comments

from source
)

select * from renamed