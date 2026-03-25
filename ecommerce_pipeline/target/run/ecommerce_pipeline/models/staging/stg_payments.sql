
  
  create view "ecommerce"."main"."stg_payments__dbt_tmp" as (
    with

source as (
    select * from 'data/raw_payments.csv'
),

renamed as (
    select
        id as payment_id,
        order_id,
        payment_method,
        amount
    from source
)

select * from renamed
  );
