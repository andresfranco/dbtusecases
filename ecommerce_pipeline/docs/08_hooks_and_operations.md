# Concept 8: Hooks and Operations

## The Fundamentals
Sometimes you need to run SQL that isn't a simple `SELECT` transformation model. For example, you might need to run a `GRANT SELECT` permission to a reporting user after a table is built, or you might want to create a special index on a physical table to speed up BI queries.

dbt gives you **Hooks** to execute arbitrary SQL commands at different points in your pipeline:
- `pre-hook`: SQL run *before* the model runs.
- `post-hook`: SQL run *after* the model succeeds.
- `on-run-start` / `on-run-end`: SQL run at the very beginning or end of your `dbt run` command execution.

## How It Works
Hooks are defined either directly in your model's `.sql` file inside the `{{ config(...) }}` block, or globally in your `dbt_project.yml`. They execute the raw string against the database exactly as formatted.

## 🎓 Hands-On Assignment
**Goal:** Add a `post-hook` to create an index on `dim_customers`.
(DuckDB supports standard index creation).

1. **Open the Model**: Open `models/marts/dim_customers.sql`.
2. **Add the Config block**: At the very top of the file, add a config block with a `post-hook`:
   ```jinja
   {{
       config(
           materialized='table',
           post_hook="CREATE INDEX IF NOT EXISTS customer_name_idx ON {{ this }} (last_name);"
       )
   }}
   ```
   *Note: `{{ this }}` is a special built-in variable that resolves to the actual database/schema/table name of the current model!*
3. **Run the Model**: Run `dbt run --select dim_customers`. 
4. **Verify**: The execution logs will show that immediately after creating the table, dbt fired the `CREATE INDEX` command to make queries searching by `last_name` much faster!
