WITH raw_payments as (
    SELECT
    id,
    order_id,
    payment_method,
    amount,
    {{ cents_to_dollars('amount') }} as amount_usd,
    'success' as payment_status
    FROM {{ source('external_jaffle_data', 'raw_payments') }}
)

SELECT * FROM raw_payments