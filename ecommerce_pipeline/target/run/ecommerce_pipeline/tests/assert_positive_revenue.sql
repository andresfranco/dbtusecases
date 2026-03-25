
    
    select
      count(*) as failures,
      count(*) != 0 as should_warn,
      count(*) != 0 as should_error
    from (
      
    
  -- Custom singular test to ensure no negative daily revenue
select
    order_date,
    daily_revenue
from "ecommerce"."main"."fct_daily_revenue"
where daily_revenue < 0
  
  
      
    ) dbt_internal_test