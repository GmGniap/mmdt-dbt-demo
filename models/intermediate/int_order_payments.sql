{{
    config(
        materialized='table'
    )
}}

with orders as (
    select * from {{ ref('stg_orders') }}
),

payments as (
    select * from {{ ref('int_payment_pivoted') }}
),

order_payments as (
    select
        o.order_id,
        o.customer_id,
        o.order_date,
        o.order_status,
        p.credit_card_amount,
        p.coupon_amount,
        p.bank_transfer_amount,
        p.gift_card_amount,
        p.total_amount as order_amount,
        case 
            when o.order_status = 'returned' then 0
            else p.total_amount 
        end as net_order_amount
    from orders o
    left join payments p on o.order_id = p.order_id
)

select * from order_payments