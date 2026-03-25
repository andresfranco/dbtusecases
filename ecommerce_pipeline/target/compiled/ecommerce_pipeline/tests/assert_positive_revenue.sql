-- Custom singular test to ensure no negative daily revenue
select
    order_date,
    daily_revenue
from "ecommerce"."main"."fct_daily_revenue"
where daily_revenue < 0