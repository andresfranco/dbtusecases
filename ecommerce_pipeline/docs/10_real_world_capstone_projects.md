# 10. Real-World Capstone Projects

To truly master dbt and prove your skills to employers, you must be able to build data pipelines from scratch to solve business problems. 

Below are **three progressive real-world scenarios**. For each assignment, your objective is to create a brand new folder, run `dbt init`, generate some mock raw data (using Python or simple CSVs), and construct the required pipeline.

---

## Project 1: Streaming Service User Engagement
**The Scenario:** 
You are a Data Engineer at "StreamFlix." The data ingestion team drops a massive log file of raw video streams every night. The data analysts urgently need a trusted, fast-querying dashboard showing the daily total watched minutes per user.

**The Problem:**
Because millions of events occur daily, treating this as a simple view or rebuilding the table from scratch is far too slow and expensive on the data warehouse.

**Your Assignment:**
1. Initialize a new project called `streamflix_analytics`.
2. Mock a `raw_video_streams` seed file containing `user_id`, `video_id`, `stream_date`, and `stream_duration_ms` (in milliseconds).
3. **Staging:** Create a view that cleans the column names.
4. **Macros:** Write a custom Jinja macro `ms_to_minutes(column)` that converts milliseconds into minutes. Apply it to your staging model.
5. **Incremental:** Create your core model `fct_daily_user_engagement` materialized as `incremental`. Configure it to only process rows where `stream_date` is greater than or equal to the maximum date already in the table.
6. Test it by adding a new day of data to your raw CSV and running the model again!

---

## Project 2: Fintech Transaction Ledger
**The Scenario:**
You work at a digital bank named "NeoBank." The bank receives raw transaction feeds from three different internal payment microservices. 

**The Problem:**
Financial data is extremely sensitive. Missing records, duplicate transaction IDs, or corrupted currency values can result in compliance fines or lost money.

**Your Assignment:**
1. Initialize a new project called `neobank_ledger`.
2. Mock a `raw_transactions` seed file with `transaction_id`, `account_id`, `amount`, `status`, and `transaction_type`.
3. **Transform:** Create a robust staging model and a final `fct_transactions` table.
4. **Rigorous Generic Testing:** Define schema tests ensuring `transaction_id` is absolutely unique and never null. Ensure `status` only accepts `['cleared', 'pending', 'failed']`.
5. **Singular Testing:** Write custom SQL tests in the `/tests` folder to ensure that:
   - No `amount` is ever exactly 0.00 unless the `transaction_type` is 'refund'.
   - Every `account_id` in transactions exists in a mock `dim_accounts` table (Referential Integrity).
6. Deliberately introduce bad data into your CSV, run `dbt test`, and practice reading and fixing the failure logs.

---

## Project 3: Healthcare Provider Directory (SCD Type 2)
**The Scenario:**
A medical insurance network maintains a directory of doctors. Over time, doctors change their clinic locations, update their specialties, or alter their billing rates.

**The Problem:**
If a billing claim from 2023 is audited today, the system must know exactly which clinic the doctor belonged to *at the time the claim was filed*. If the database only stores their *current* clinic from an UPDATE statement, the historical audit fails.

**Your Assignment:**
1. Initialize a new project called `health_network`.
2. Mock a `raw_doctors` seed file with `doctor_id`, `name`, `specialty`, and `clinic_id`.
3. **Snapshots (SCD Type 2):** Create a snapshot model in the `snapshots/` folder configured to track changes on `specialty` and `clinic_id` using the `check` strategy.
4. **Transform:** Build a `dim_doctors_historical` model that selects from your snapshot table.
5. **Test History:** Run `dbt snapshot` to capture the initial state. Open your raw CSV, promote a doctor to "Head Surgeon", change their clinic, and save. Run `dbt snapshot` again.
6. Verify in DuckDB that your snapshot table properly created `dbt_valid_to` and `dbt_valid_from` timestamps preserving the historical record.

---

## Project 4: Snowflake Data Warehouse Migration
**The Scenario:**
Your company "CloudRetail" is migrating its entire legacy on-premise data warehouse to Snowflake. Your manager has tasked you with building the initial ELT pipeline on the new Snowflake architecture to prove it works.

**The Problem:**
You need to demonstrate that dbt can effectively orchestrate transformations inside Snowflake, utilizing Snowflake-specific concepts like virtual warehouses, databases, schemas, and secure roles.

**Your Assignment:**
1. Use your existing Snowflake trial account (or create a new one).
2. Create a new database `CLOUD_RETAIL_DB`, compute warehouse `RETAIL_WH`, and schema `RAW`.
3. Initialize a new project called `snowflake_migration` and configure `profiles.yml` to connect to your Snowflake instance.
4. **Mock Data:** Create simple seed files (`raw_customers.csv` and `raw_orders.csv`) and run `dbt seed` to load them into Snowflake.
5. **Transform:** Build staging models for customers and orders, and a final `fct_customer_orders` model that joins them.
6. **Verify:** Run your project, log into the Snowflake UI (Snowsight), and write a SQL query against your new database to verify that `fct_customer_orders` exists and contains the correct aggregated data. Bonus: Check the Snowflake "Query History" to see the exact SQL dbt generated behind the scenes!
