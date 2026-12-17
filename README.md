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

The pipeline models raw order-item transactions into an analytics-ready star schema (1 fact table + 4 dimension views):
The pipeline models raw order-item transactions into an analytics-ready star schema (1 fact table + 4 dimension views):

* **Fact Table:**
  * `fct_orders` — Order-item grain transaction table linking customers, products, and dates.
* **Dimensions (Views):**
  * `dim_calendar` — Calendar date spine for time-series and shipping-lag analysis.
  * `dim_customers` — Customer dimension attributes.
  * `dim_products` — Product catalog attributes.
  * *(Additional dimension view per `models/` directory)*

*(All marts enforce explicit schema contracts so breaking type or column changes fail early during build.)*[cite: 8]

---

## Data Quality & Testing (`22/22 Passing`)

Running `dbt build` executes 1 table model, 4 view models, and **17 automated data tests** (22/22 checks passing with zero errors or warnings)[cite: 1]:

* **15 Schema Tests:** Uniqueness (`unique`), non-null (`not_null`), and referential integrity (`relationships`) checks across primary and foreign keys (e.g., `fct_orders` → `dim_customers`, `dim_products`, and `dim_calendar`)[cite: 1].
* **2 Singular Business Logic Tests:**
  * `tests/assert_fct_orders_positive_sales.sql` — Ensures order sales values remain positive[cite: 1].
  * `tests/assert_fct_orders_valid_ship_dates.sql` — Validates chronological integrity of order and ship dates[cite: 1].

---

## Repository Structure

text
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

bash
# Install dependencies (if any are added)
dbt deps

# Run models and execute all 22 build & data quality checks
dbt build
