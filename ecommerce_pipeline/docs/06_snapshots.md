# Concept 6: Snapshots (SCD Type 2)

## The Fundamentals
Imagine a customer named "Michael Scott" gets married and changes his name to "Michael Halpert". In a normal transactional database, the raw record is updated directly, and the old name is lost forever. If you want to know what his name was *when he made an order last year*, you can't!

This is where Slowly Changing Dimensions (SCD) come in. **SCD Type 2** solves this by keeping a historical log of every change over time. dbt automates this complex process using **Snapshots**.

## How It Works
You define a snapshot using a `select` statement and configure how dbt should detect changes.
dbt tracks a unique key (like `customer_id`) and checks specific columns for updates. If a change is detected, dbt doesn't overwrite the old row! Instead, it:
1. "Closes" the old record by setting a `dbt_valid_to` timestamp.
2. "Opens" a new record by inserting the new row with a `dbt_valid_from` timestamp.

## Example in Our Project
In `snapshots/customers_snapshot.sql`, we wrote:
```jinja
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
```
When we ran `dbt snapshot`, dbt created a snapshot table with `dbt_valid_from` and `dbt_valid_to` tracking columns.

**Try it yourself in this project:**
1. Open your code editor and go to `ecommerce_pipeline/data/raw_customers.csv`.
2. Change the row for Michael to "Michael Halpert".
3. Save the file.
4. Run `source ../venv/bin/activate && dbt snapshot` in the terminal inside your `ecommerce_pipeline` directory.
If you query `customers_snapshot` using DuckDB CLI, you will see *two* rows for Michael: the old one (which is now properly expired) and the new active one!

## 🎓 Hands-On Assignment
**Goal:** Snapshot a changing product catalog.
1. Create `ecommerce_pipeline/data/raw_products.csv` with columns `id,name,price` and add a row `1,Laptop,1000`.
2. Update `models/staging/src_ecommerce.yml` to define this source.
3. Create `snapshots/products_snapshot.sql` tracking `id` and checking for changes in the `price` column.
4. Run `dbt snapshot` once.
5. Change the raw CSV price to `1200` and save it.
6. Run `dbt snapshot` again. Look at the snapshot table `duckdb_pipeline.snapshots.products_snapshot` to see the preserved SCD history!
