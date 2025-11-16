WITH raw_customer as (
    SELECT
    id as customer_id,
    first_name,
    last_name
    FROM {{ source('external_jaffle_data', 'raw_customers') }}
)

SELECT * FROM raw_customer