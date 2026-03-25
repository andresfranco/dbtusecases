# Concept 2: Sources and Seeds

## The Fundamentals

### Sources
Before dbt can transform data, the raw data needs to exist somewhere in your warehouse (or Data Lake). **Sources** in dbt allow you to define and name these raw, loaded tables in a YML file. This lets you reference them using the `{{ source() }}` function instead of hardcoding database schema names.

### Seeds
**Seeds** are CSV files in your dbt project that you version control along with your SQL. When you run `dbt seed`, dbt actually reads the CSV and creates a physical table in the warehouse for you. Seeds are strictly for small, static mapping tables (e.g., zip codes, country codes, employee IDs) and should *never* be used to load raw application data.

## How They Work
1. **Sources**: You define a source in a `.yml` file with its name and location. When you write `select * from {{ source('ecommerce', 'raw_customers') }}`, dbt compiles it into the exact database location (like `prod_db.ecommerce_schema.raw_customers`). If the physical database name changes from `prod_db` to `new_db`, you only change the `.yml` file once, instead of updating 50 SQL models.
2. **Seeds**: You place a CSV file in the `/seeds` directory. When running `dbt seed`, dbt infers the column types, generates a `CREATE TABLE` and `INSERT INTO` statement, and pushes the data to your database. You can then reference it in models using `{{ ref('seed_name') }}`.

## Example in Our Project
- **Sources**: In `models/staging/src_ecommerce.yml`, we mapped the `ecommerce` source to our local CSV files (`raw_customers.csv`, `raw_orders.csv`). Inside `stg_customers.sql`, we used `{{ source('ecommerce', 'raw_customers') }}` to select from it.
- **Seeds**: We added a `country_codes.csv` file to our `seeds/` folder. While we didn't explicitly join it in a model, you can reference it anywhere by selecting from `{{ ref('country_codes') }}` to map a country ID to its full string name!

## 🎓 Hands-On Assignment
**Goal:** Add a new static mapping table using seeds.
1. Create a new file `ecommerce_pipeline/seeds/currency_exchange.csv` with columns: `currency,rate`.
2. Add a few rows (e.g., `USD,1.0`, `EUR,0.95`).
3. Run `dbt seed` in your terminal.
4. Try writing a quick query using `dbt show --select "select * from {{ ref('currency_exchange') }}"` to see your new seed table!
