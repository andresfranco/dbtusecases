
  
    
    

    create  table
      "ecommerce"."main"."fct_daily_revenue"
  
    as (
      

with

orders as (
    select * from "ecommerce"."main"."fct_orders"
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


    );
  
  
  