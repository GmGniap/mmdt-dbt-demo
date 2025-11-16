{{
    config(
        materialized='table',
        unique_key='order_id'
    )
}}

select
    order_id,
    customer_id,
    order_date,
    order_status,
    credit_card_amount,
    coupon_amount,
    bank_transfer_amount,
    gift_card_amount,
    order_amount,
    net_order_amount
from {{ ref('int_order_payments') }}
