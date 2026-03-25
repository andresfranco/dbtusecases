{{
    config(
        materialized='incremental',
        unique_key='order_date'
    )
}}

with

orders as (
    select * from {{ ref('fct_orders') }}
),

daily_revenue as (
    select
        order_date,
        sum(amount) as daily_revenue,
        count(order_id) as total_orders
    from orders
    where status = 'completed'
    group by 1
)

select * from daily_revenue

{% if is_incremental() %}

  -- this filter will only be applied on an incremental run
  where CAST(order_date AS DATE) >= (select max(CAST(order_date AS DATE)) from {{ this }})

{% endif %}
