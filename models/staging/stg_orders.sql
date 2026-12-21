with source as (
    select * from {{source('tpch','orders')}}
),

renamed as (
    select
O_ORDERKEY as order_key,
O_CUSTKEY as cust_key,
O_ORDERSTATUS as order_status,
O_TOTALPRICE as total_price,
O_ORDERDATE as order_date,
O_ORDERPRIORITY as order_priority,
O_CLERK as clerk,
O_SHIPPRIORITY as ship_priority,
O_COMMENT as order_comment,
year(O_ORDERDATE) as order_year,
month(O_ORDERDATE) as order_month,
day(O_ORDERDATE) as order_day

from source
)

select * from renamed