# Concept 4: Documentation & Lineage

## The Fundamentals
A data warehouse is only as good as its documentation. If nobody knows what `fct_daily_revenue` means, nobody will use it. dbt solves this by allowing developers to write documentation right next to the code.

You define descriptions in your `schema.yml` files (the same place you define tests). dbt then takes these descriptions, parses your SQL files to understand the relationships (using `{{ ref() }}` and `{{ source() }}`), and builds a searchable website!

## How It Works
Using the command `dbt docs generate`, dbt compiles a `catalog.json` and `manifest.json` file containing all column types, statistics, relationships, descriptions, and raw SQL.
Using `dbt docs serve`, dbt starts a local web server displaying this information in a polished UI.

One of the most powerful features of dbt docs is the **Lineage Graph (DAG - Directed Acyclic Graph)**. It visually shows how data flows from sources through staging models to the final mart models.

## Example in Our Project
In our `ecommerce_pipeline` project:
- We added `description` fields to `models/staging/schema.yml` and `models/marts/schema.yml`. For example, `fct_orders` has the description "Fact table containing all orders and total payments."
- When we ran `dbt docs generate`, it packaged these descriptions into a web catalog.
- If you run `dbt docs serve` (make sure your python virtual environment is activated!), you can explore a web page that documents every column in `dim_customers` and provides a beautiful flow chart of your data pipeline from `raw_customers.csv` all the way to `fct_daily_revenue`.

## 🎓 Hands-On Assignment
**Goal:** Add descriptions to undocumented columns and regenerate docs.
1. Open `models/staging/schema.yml`.
2. Find `stg_payments` and add a `description` property under the `payment_method` column.
3. Run `dbt docs generate` to update the catalog.
4. Run `dbt docs serve` and view your newly documented column in the browser!
