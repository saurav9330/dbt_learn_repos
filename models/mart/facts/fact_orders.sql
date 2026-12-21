{{config(
    materialized='incremental',
    unique_key='order_key',
    incremental_strategy='merge'
)}}

with order_item as (
    select * from {{ref("int_order_items")}}

{%if is_incremental()%}

when order_date > (select max(order_date) from {{this}})
{%endif%}
)

select * from order_item