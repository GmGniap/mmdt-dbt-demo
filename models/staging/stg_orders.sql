WITH raw_orders as (
    SELECT 
    id as order_id,
    user_id as customer_id,
    order_date,
    status as order_status
    FROM {{ source('external_jaffle_data', 'raw_orders') }}
)

SELECT * FROM raw_orders