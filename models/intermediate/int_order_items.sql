with orders as (
    select * from {{ref("stg_orders")}}
),

lineitem as (
    select * from {{ref("stg_lineitems")}}
),

order_items as (
    select o.order_key,cust_key,order_status,order_priority,order_date,order_year,order_month,line_number,part_key,quantity,extended_price,discount,net_revenue,ship_date,ship_mode,
    return_flag,days_late
    from orders o
    inner join lineitem l
    on o.order_key=l.order_key

)

select * from order_items
