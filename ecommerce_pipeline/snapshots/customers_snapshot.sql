{% snapshot customers_snapshot %}

{{
    config(
      target_schema='snapshots',
      unique_key='id',
      strategy='check',
      check_cols=['first_name', 'last_name']
    )
}}

select * from {{ source('ecommerce', 'raw_customers') }}

{% endsnapshot %}
