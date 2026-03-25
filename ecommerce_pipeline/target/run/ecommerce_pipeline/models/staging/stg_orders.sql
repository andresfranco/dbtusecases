
  
  create view "ecommerce"."main"."stg_orders__dbt_tmp" as (
    with

source as (
    select * from 'data/raw_orders.csv'
),

renamed as (
    select
        id as order_id,
        user_id as customer_id,
        order_date,
        status
    from source
)

select * from renamed
  );
