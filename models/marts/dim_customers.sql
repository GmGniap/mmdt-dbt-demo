{{
    config(
        materialized='table',
        unique_key='customer_id'
    )
}}

select
    customer_id,
    first_name,
    last_name,
    first_order_date,
    most_recent_order_date,
    number_of_orders,
    completed_orders,
    returned_orders,
    customer_status,
    customer_tier
from {{ ref('int_customer_orders') }}
