# dbt Use Cases Project

This repository contains a dbt (data build tool) project along with a local DuckDB development database setup.

## Prerequisites

- Python 3.x
- dbt-duckdb (or relevant dbt adapter)

## Setup Instructions

1. **Create a virtual environment:**
   ```bash
   python -m venv venv
   source venv/bin/activate
   ```

2. **Install dependencies:**
   ```bash
   pip install -r requirements.txt
   ```
   *(Note: ensure you have dbt-core and dbt-duckdb installed)*

3. **Initialize your dbt project:**
   Navigate into the `ecommerce_pipeline` directory or run your dbt commands from the root as configured.

## Notes
- The `venv/` directory, `.env` files, and local `.duckdb` database files are intentionally ignored from git tracking for security and size considerations.
