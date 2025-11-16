{{
    config(
        materialized='table'
    )
}}

with payments as (
    select * from {{ ref('stg_payments') }}
),

pivoted as (
    select
        order_id,
        sum(case when payment_method = 'credit_card' then amount_usd else 0 end) as credit_card_amount,
        sum(case when payment_method = 'coupon' then amount_usd else 0 end) as coupon_amount,
        sum(case when payment_method = 'bank_transfer' then amount_usd else 0 end) as bank_transfer_amount,
        sum(case when payment_method = 'gift_card' then amount_usd else 0 end) as gift_card_amount,
        sum(amount_usd) as total_amount
    from payments
    where payment_status = 'success'
    group by 1
)

select * from pivoted