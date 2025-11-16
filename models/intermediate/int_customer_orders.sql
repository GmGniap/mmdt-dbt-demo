{{
    config(
        materialized='table'
    )
}}

with customers as (
    select * from {{ ref('stg_customers') }}
),

orders as (
    select * from {{ ref('stg_orders') }}
),

customer_orders as (
    select
        customer_id,
        min(order_date) as first_order_date,
        max(order_date) as most_recent_order_date,
        count(order_id) as number_of_orders,
        sum(case when order_status = 'completed' then 1 else 0 end) as completed_orders,
        sum(case when order_status = 'returned' then 1 else 0 end) as returned_orders
    from orders
    group by 1
)

select
    c.customer_id,
    c.first_name,
    c.last_name,
    co.first_order_date,
    co.most_recent_order_date,
    coalesce(co.number_of_orders, 0) as number_of_orders,
    coalesce(co.completed_orders, 0) as completed_orders,
    coalesce(co.returned_orders, 0) as returned_orders,
    case 
        when co.number_of_orders > 0 then 'Active'
        else 'Inactive'
    end as customer_status,
    case
        when co.number_of_orders >= 5 then 'Platinum'
        when co.number_of_orders >= 3 then 'Gold'
        when co.number_of_orders >= 1 then 'Silver'
        else 'New'
    end as customer_tier
from customers c
left join customer_orders co on c.customer_id = co.customer_id