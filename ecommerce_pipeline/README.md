# Ecommerce Pipeline (dbt Project)

Welcome to the **Ecommerce Pipeline** dbt project!

## 🎯 Objective
The primary objective of this project is to model and transform raw e-commerce data (customers, orders, and payments) into clean, ready-to-analyze dimensional models. This enables the Data and Analytics teams to quickly query business-critical metrics—such as daily revenue, user order history, and payment statuses—without having to join raw, unstructured tables.

## 🏗️ Architecture
This project follows dbt's architectural best practices (modular data modeling), split into two main layers:

1. **Staging (`models/staging/`)**
   - **Purpose:** To clean, standardize, and rename raw source data (`raw_customers`, `raw_orders`, `raw_payments`).
   - **Materialization:** `view`
   - **Models:** `stg_customers`, `stg_orders`, `stg_payments`

2. **Marts (`models/marts/`)**
   - **Purpose:** To build business-specific Fact and Dimension tables ready for BI/Reporting consumption.
   - **Materialization:** `table` (and `incremental` for large fact tables)
   - **Models:** 
     - `dim_customers`: Customer dimensional data, aggregated with total orders and lifetime value.
     - `fct_orders`: Detailed fact table at the order level containing payment statuses and amounts.
     - `fct_daily_revenue`: An incremental model tracking daily revenue and performance over time.

## 🚀 Getting Started

Ensure you have activated your virtual environment and installed the dependencies (`dbt-duckdb`) from the root directory.

1. **Verify Connection:**
   ```bash
   dbt debug
   ```

2. **Run all models:**
   ```bash
   dbt run
   ```
   *To run a specific model (e.g., just the marts layer): `dbt run --select marts`*

3. **Test the data:**
   We enforce data quality using dbt tests (uniqueness, not-null constraints, and referential integrity).
   ```bash
   dbt test
   ```

4. **Generate and view documentation:**
   ```bash
   dbt docs generate
   dbt docs serve
   ```

## 🛠️ Infrastructure
This project is configured to run against **DuckDB** locally (`ecommerce.duckdb`) for fast, zero-dependency data modeling and testing.
