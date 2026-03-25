# Concept 7: dbt Packages (Reusing Code)

## The Fundamentals
Just like Python has `pip` and Node has `npm`, dbt has a package manager! A **dbt package** is simply another dbt project that someone else wrote, containing useful macros, tests, and models that you can import into your own project. 

The most universally used package is `dbt-utils`, which contains macros for tasks like generating safe surrogate keys, pivoting columns, and un-pivoting data.

## How It Works
You create a `packages.yml` file in the root of your project and list the packages you want. Then, you run the command `dbt deps` (dependencies) in your terminal. dbt connects to the internet, downloads the packages into a hidden `dbt_packages` folder, and makes all their macros available to you.

## 🎓 Hands-On Assignment
**Goal:** Use the `dbt-utils` package to generate a Primary Key for the payments table.

1. **Create `packages.yml`**: In the root folder of our project (`ecommerce_pipeline`), create a file named `packages.yml` with this content:
   ```yaml
   packages:
     - package: dbt-labs/dbt_utils
       version: 1.1.1
   ```
2. **Install the Package**: Open your terminal, ensure your virtual environment is active, and run `dbt deps`.
3. **Use a Macro**: Open `models/staging/stg_payments.sql`. Add a new column to the `select` statement that uses the package's `generate_surrogate_key` macro:
   ```sql
   {{ dbt_utils.generate_surrogate_key(['order_id', 'payment_method']) }} as payment_surrogate_key,
   ```
4. **Test It**: Run `dbt run --select stg_payments` and preview the table to see your newly generated hashed key!
