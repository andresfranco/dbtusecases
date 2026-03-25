
  
    
    

    create  table
      "ecommerce"."main"."fct_orders__dbt_tmp"
  
    as (
      with

orders as (
    select * from "ecommerce"."main"."stg_orders"
),

payments as (
    select * from "ecommerce"."main"."stg_payments"
),

order_payments as (
    select
        order_id,
        sum(case when payment_method = 'credit_card' then amount else 0 end) as credit_card_amount,
        sum(case when payment_method = 'gift_card' then amount else 0 end) as gift_card_amount,
        sum(amount) as total_amount
    from payments
    group by 1
),

final as (
    select
        orders.order_id,
        orders.customer_id,
        orders.order_date,
        orders.status,
        coalesce(order_payments.total_amount, 0) as amount
    from orders
    left join order_payments using (order_id)
)

select * from final
    );
  
  