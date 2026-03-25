
  
  create view "ecommerce"."main"."stg_customers__dbt_tmp" as (
    with

source as (
    select * from 'data/raw_customers.csv'
),

renamed as (
    select
        id as customer_id,
        first_name,
        last_name
    from source
)

select * from renamed
  );
