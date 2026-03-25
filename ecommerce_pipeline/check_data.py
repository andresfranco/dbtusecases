import duckdb

def main():
    # Connect to the DuckDB file
    con = duckdb.connect('ecommerce.duckdb')
    
    print("==================================================")
    print("🛍️  E-COMMERCE PIPELINE: FINAL MART TABLES")
    print("==================================================\n")

    print("[1] Customers Dimension (dim_customers)")
    # .show() prints a beautifully formatted table to the terminal
    con.sql("SELECT * FROM ecommerce.main.dim_customers LIMIT 5").show()

    print("\n[2] Fact Orders (fct_orders)")
    con.sql("SELECT * FROM ecommerce.main.fct_orders LIMIT 5").show()

    print("\n[3] Daily Revenue (fct_daily_revenue)")
    con.sql("SELECT * FROM ecommerce.main.fct_daily_revenue ORDER BY order_date DESC LIMIT 5").show()

    print("\n[4] Customers Snapshot (customers_snapshot - SCD Type 2)")
    con.sql("SELECT id, first_name, last_name, dbt_valid_from, dbt_valid_to FROM snapshots.customers_snapshot LIMIT 5").show()

    con.close()

if __name__ == "__main__":
    main()
