with source as (
    select * from {{source('tpch','region')}}
),

renamed as (
    select 
R_REGIONKEY as region_key,
R_NAME as region_name,
R_COMMENT as region_comment

    from source
)

select * from renamed

