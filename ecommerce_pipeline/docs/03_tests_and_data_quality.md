# Concept 3: Tests and Data Quality

## The Fundamentals
A critical responsibility of Data Engineers is ensuring data quality. dbt makes this incredibly easy with built-in testing. There are two types of tests in dbt:
1. **Generic (Schema) Tests**: Built-in tests defined in YAML files. The four core tests are:
   - `unique`: Ensures a column has no duplicate values.
   - `not_null`: Ensures a column has no Null values.
   - `accepted_values`: Ensures a column only contains specific values (e.g., 'completed', 'returned').
   - `relationships`: Ensures referential integrity (Foreign Key matches a Primary Key in another table).
2. **Singular (Data) Tests**: Custom SQL queries that fail if they return *any rows*. If the SQL returns 0 rows, the test passes.

## How They Work
When you run `dbt test`:
- For **Generic Tests**, dbt dynamically generates a SQL query checking the condition. For a `unique` test on `order_id`, it generates a query grouping by `order_id` and checking `HAVING count(*) > 1`.
- For **Singular Tests**, dbt just runs your custom SQL query.
If any query returns 1 or more rows, the test fails, and the pipeline alerts you. This prevents bad data from reaching reporting dashboards.

## Example in Our Project
- **Generic Tests**: In `models/staging/schema.yml`, we tested `stg_orders` to ensure `order_id` is automatically uniquely identified and never null. We also added an `accepted_values` test on `stg_payments.payment_method` to ensure we only get 'credit_card', 'bank_transfer', or 'gift_card'. We also added a `relationships` test to ensure every `customer_id` in orders exists in customers.
- **Singular Tests**: We wrote `assert_positive_revenue.sql` in the `/tests` folder. It selects rows where `daily_revenue < 0`. If dbt finds any rows where revenue is negative, the test safely fails!

## 🎓 Hands-On Assignment
**Goal:** Enforce an `accepted_values` test on your orders table to ensure data quality.
1. Open `models/staging/schema.yml`.
2. Find the `stg_orders` model.
3. Add an `accepted_values` test to the `status` column that only allows `'completed'` and `'returned'`.
4. Run `dbt test --select stg_orders`. 
5. *(Optional)* Temporarily add a bad row to `raw_orders.csv` with status `pending`, then run `dbt run` and `dbt test` to see how dbt cleanly catches the bad data and flags it!
