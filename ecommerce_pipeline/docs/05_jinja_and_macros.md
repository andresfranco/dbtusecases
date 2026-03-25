# Concept 5: Jinja & Macros

## The Fundamentals
dbt does not just use plain SQL; it uses SQL combined with a templating language called **Jinja**. This allows you to write loops, `if` statements, and variables inside your SQL code!

A **Macro** in dbt is simply a reusable function written in Jinja. Macros allow you to write a piece of code once and reuse it across many different models, keeping your code DRY (Don't Repeat Yourself).

## How It Works
When you run `dbt run`, dbt first compiles the Jinja code into pure SQL, and then sends that pure SQL to your database (DuckDB).
You've already used Jinja macros without realizing it! The `{{ ref('model_name') }}` and `{{ source('source_name', 'table_name') }}` functions are built-in dbt macros.

## Example in Our Project
In our `ecommerce_pipeline`, we created a custom macro in `macros/cents_to_dollars.sql`:
```jinja
{% macro cents_to_dollars(column_name, scale=2) %}
    round(1.0 * {{ column_name }} / 100, {{ scale }})
{% endmacro %}
```
If your payment amounts were stored in cents (e.g., `1550` instead of `15.50`), you could use this macro in `stg_payments.sql` like this:
```sql
select
    id as payment_id,
    order_id,
    payment_method,
    {{ cents_to_dollars('amount') }} as amount_in_dollars
from source
```
When dbt compiles this model, it dynamically injects the `round(...)` logic. This is incredibly powerful for complex calculations used across 50 different tables!

## 🎓 Hands-On Assignment
**Goal:** Create a custom macro to calculate tax and apply it.
1. In the `macros/` folder, create a new file called `calculate_tax.sql`.
2. Write a macro that multiplies an amount by an arbitrary factor (e.g. 20% tax):
```jinja
{% macro calculate_tax(amount_column) %}
    {{ amount_column }} * 1.20
{% endmacro %}
```
3. Open `models/marts/fct_orders.sql`. Add `{{ calculate_tax('amount') }} as amount_with_tax` to the final `SELECT` statement.
4. Run `dbt run --select fct_orders` and check the table by using `dbt show --select fct_orders`!
