# Concept 1: Models & Materializations

## The Fundamentals
In dbt, a **model** is simply a `SELECT` statement written in SQL. You don't write `CREATE TABLE` or `INSERT INTO` statements. Your only job is to write the business logic that transforms data from its raw state to its final state.

**Materializations** tell dbt *how* to build that SQL into the database. There are four main types:
1. **View (`view`)**: Builds the model as a SQL view (`CREATE VIEW`). Good for simple transformations that don't take long to query.
2. **Table (`table`)**: Builds the model as a physical table (`CREATE TABLE`). Faster to query, but takes longer to build. Good for heavy, downstream BI aggregations.
3. **Incremental (`incremental`)**: Instead of rebuilding a table from scratch every run, this inserts or updates *only* the new records. Crucial for massive event streams or daily sales data.
4. **Ephemeral (`ephemeral`)**: Doesn't build anything in the database directly. It acts like a Common Table Expression (CTE) and injects the SQL into downstream models.

## How They Work
When you run `dbt run`, dbt reads your `SELECT` statement and wraps it in the appropriate Data Definition Language (DDL). 

For example, if you have a model `stg_customers.sql` materialized as a view, dbt compiles it into:
```sql
CREATE VIEW stg_customers AS (
    -- your select statement here
);
```

Under the hood, dbt also understands the dependency graph using the `{{ ref('model_name') }}` function. It knows that `dim_customers` depends on `stg_customers`, so it always builds `stg_customers` first!

## Example in Our Project
In our `ecommerce_pipeline` project, we used different materializations:
- **Views**: Our staging models (`stg_customers`, `stg_orders`, `stg_payments`) are configured as views in `dbt_project.yml`. They clean data fast without storing it permanently.
- **Tables**: `fct_orders` and `dim_customers` are tables. This ensures that when dashboarding tools query them, the results are instantly available without recalculating everything.
- **Incremental**: `fct_daily_revenue` is an incremental model. As days go by, running `dbt run` only processes new daily orders, appending them to the table rather than scanning the entire historical dataset.

## 🎓 Hands-On Assignment
**Goal:** Create a new staging model and build it.
1. Create a dummy file `ecommerce_pipeline/data/raw_products.csv` with columns: `id,name,price`.
2. Update `models/staging/src_ecommerce.yml` to define `raw_products` as a new table under the `ecommerce` source.
3. Create a new `models/staging/stg_products.sql` file that selects from `{{ source('ecommerce', 'raw_products') }}`.
4. Run `dbt run --select stg_products` in your terminal to build it as a view into DuckDB!
