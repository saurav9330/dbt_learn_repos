with customers as (
    select * from {{ref("stg_customers")}}

),

nations as (
    select * from {{ref("stg_nation")}}
),

region as (
    select * from {{ref("stg_region")}}
),

final as (
    select c.cust_key,c.customer_name,c.customer_address,c.phone_number,c.market_segment,c.account_balance,
    case
    when c.account_balance >=5000 then 'High value'
    when c.account_balance>=1000 then 'Mid value'
    else 'Low value' end as customer_tier,
    r.region_name,n.nation_name
    from customers c 
    inner join nations n on c.nation_key=n.nation_key
    inner join region r on r.region_key=n.region_key
)

select * from final