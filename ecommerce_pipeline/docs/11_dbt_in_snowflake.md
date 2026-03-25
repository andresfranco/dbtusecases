# 11. Using dbt with Snowflake

Snowflake is a powerful, cloud-native data platform. Combining dbt with Snowflake is one of the most common and robust patterns in modern data engineering. dbt pushes down all transformations to Snowflake's compute engine, leveraging its massive scalability, zero-copy cloning, and separation of storage and compute.

## Key Concepts for Snowflake + dbt

### 1. Warehouses, Databases, and Schemas
In Snowflake, your architecture is divided into:
- **Warehouses**: The compute clusters that run your queries.
- **Databases**: The highest-level logical grouping of your data.
- **Schemas**: Groupings within a database.
When configuring a `profiles.yml` for Snowflake, you must define all three: `database`, `warehouse`, and `schema`.

### 2. Authentication
You can authenticate via:
- Base username & password.
- Key-pair authentication (more secure for production).
- Single Sign-On (SSO) or OAuth.

### 3. Role-Based Access Control (RBAC)
Snowflake uses roles to manage permissions. dbt needs an assigned `role`. It is best practice to create specific roles for dbt runs (e.g., `dbt_transformer`) rather than using the default `SYSADMIN` or `ACCOUNTADMIN`.

### 4. Snowflake Materializations
Snowflake supports standard dbt materializations (view, table, incremental, ephemeral). A major benefit with Snowflake is that building tables is exceptionally fast because of how Snowflake handles metadata and micro-partitions. You can also utilize dynamic tables (a relatively new Snowflake feature) directly through newer dbt adapters.

### 5. Zero-Copy Cloning
You can configure your dbt Continuous Integration (CI) pipelines to create zero-copy clones of production databases in Snowflake, allowing you to run your dbt models against an identical replica of prod data without duplicating storage costs.

---

## Your Assignment: Connect dbt to a Snowflake Trial

**Objective:** Create a free Snowflake trial, set up a basic data warehouse architecture, and hook up a new dbt project to it.

1. **Sign up for Snowflake:** Create a 30-day free trial on the [Snowflake website](https://signup.snowflake.com/).
2. **Setup the Warehouse:** In the Snowflake UI (Snowsight), run SQL to create:
   - A warehouse named `DBT_WH`.
   - A database named `ANALYTICS_DB`.
   - A schema named `RAW_DATA`.
   - A role named `DBT_ROLE` and grant it usage on the above objects.
3. **Initialize the dbt Project:** Open your terminal and run `dbt init snowflake_demo`. When prompted for the adapter, choose `snowflake`.
4. **Configure `profiles.yml`:** Enter your Snowflake account identifier, username, password, `DBT_ROLE`, `ANALYTICS_DB`, `DBT_WH`, and a default schema like `DEV`.
5. **Test the Connection:** Run `dbt debug` in your new project folder and ensure all checks (especially the Snowflake connection) pass successfully.
6. **Deploy a Model:** Create a simple `select 1 as id` model, run `dbt run`, and verify in Snowsight that the table was built in your `ANALYTICS_DB.DEV` schema!
