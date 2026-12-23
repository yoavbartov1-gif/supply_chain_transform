# Supply Chain Analytics Transformation (`dbt` + `DuckDB`)

An end-to-end analytics engineering project that transforms raw **DataCo supply chain data** into a tested, contract-enforced **star schema** using **dbt** and **DuckDB**.

Built to demonstrate production-grade dimensional modeling, automated data quality gates, and reproducible local warehouse transformations.

---

## Architecture & Data Model

```mermaid
erDiagram
    fct_orders }o--|| dim_customers : "customer_key"
    fct_orders }o--|| dim_products : "product_key"
    fct_orders }o--|| dim_calendar : "date_key"
```

The pipeline models raw order-item transactions into an analytics-ready star schema (1 fact table + 3 dimension views):

* **Fact Table:**
  * fct_orders — Order-item grain transaction table linking customers, products, and dates.
* **Dimensions (Views):**
dim_calendar, dim_customers, and dim_products (enforced contracts via models/marts/schema.yml).

*(All marts enforce explicit schema contracts so breaking type or column changes fail early during build.)*

---

## Data Quality & Testing (20/20 Passing)

Running `dbt build` executes 1 table model, 3 view models, and **16 automated data tests** (20/20 checks passing with zero errors or warnings):

* **14 Schema Tests:** Uniqueness (`unique`), non-null (`not_null`), and referential integrity (`relationships`) checks across primary and foreign keys (e.g., `fct_orders` → `dim_customers`, `dim_products`, and `dim_calendar`).
* **2 Singular Business Logic Tests:**
  * `tests/assert_fct_orders_positive_sales.sql` — Ensures order sales values remain positive.
  * `tests/assert_fct_orders_valid_ship_dates.sql` — Validates chronological integrity of order and ship dates.

---

## Repository Structure

```text
supply_chain_transform/
├── analyses/
├── macros/
├── models/          # Star schema fact table & dimension views
├── seeds/
├── snapshots/
├── tests/           # Singular business logic assertions
├── .gitignore       # Excludes target/, dbt_packages/, logs/, and *.duckdb
└── dbt_project.yml  # Project configuration
```

---

## How to Run Locally

```bash
# Install dependencies (if any are added)
dbt deps

# Run models and execute all 20 build & data quality checks
dbt build
```
