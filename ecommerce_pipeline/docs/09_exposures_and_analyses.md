# Concept 9: Analyses and Exposures

## The Fundamentals
As a Data Engineer, you don't just build tables; you serve them to Business Intelligence (BI) tools.
- **Analyses**: The `analyses/` folder is for SQL scripts that you want dbt to compile (so you can use Jinja and `{{ ref() }}`) but *not* build into the database. Think of it as a workspace for analytical queries or ad-hoc tasks.
- **Exposures**: Once a table (like `fct_daily_revenue`) is used by a Tableau Dashboard or PowerBI, how do you document that dependency? You use an **Exposure** in `schema.yml`. It explicitly tells dbt docs that a downstream tool relies on this data.

## How It Works
Exposures are simply YAML definitions. By defining an exposure, your DAG (Lineage Graph) in the dbt docs will visualize an icon pointing outward to your BI Dashboard. If someone later tries to delete or change the table, they can look at the docs and immediately see: "WARNING: This powers the CEO's Revenue Dashboard!"

## 🎓 Hands-On Assignment
**Goal:** Document an exposure for a daily revenue dashboard.

1. **Open your Marta Schema**: Go to `models/marts/schema.yml`.
2. **Add the Exposure**: At the bottom of the file (outside the `models:` structure, flush with the left margin), add:
   ```yaml
   exposures:
     - name: executive_revenue_dashboard
       type: dashboard
       url: https://our-bi-tool.com/dashboards/revenue
       description: The daily rev dashboard used by the executive team.
       owner:
         name: Data Team
         email: data@company.com
       depends_on:
         - ref('fct_daily_revenue')
   ```
3. **Generate Docs**: Run `dbt docs generate` and then `dbt docs serve` in your terminal.
4. **Verify**: Open `fct_daily_revenue` in the web documentation and click the Lineage Graph. You will see a new orange "Exposure" node hanging off your table!
