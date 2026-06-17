# dbt-semantic-layer

A dbt + DuckDB project for testing the **dbt Semantic Layer on dbt-core 1.12 (beta)**.

This repository is built in two steps:

1. **Dimensional modeling** (this step) — a clean `raw → staging → intermediate → marts`
   pipeline producing a Kimball star schema.
2. **Semantic models & metrics** (next step) — `semantic_models` and `metrics` on top of
   the marts, validated with MetricFlow.

## Dataset

[**Northwind**](https://raw.githubusercontent.com/graphql-compose/graphql-compose-examples/master/examples/northwind/data/csv/) —
the classic multi-table sales/orders sample dataset (orders, order line items, products,
categories, suppliers, customers, employees, shippers, territories). Real, public, and
richer than the usual "jaffle shop" example. The CSVs are committed under `data/raw/`.

## Stack

- **dbt-core** `1.12.0b3` (beta) with the **dbt-duckdb** `1.10.1` adapter
- **DuckDB** as the local warehouse (single file `northwind.duckdb`)
- **uv** for Python dependency management
- `dbt_utils` sourced via git (dbt Hub is not used)

## Project layout

```
data/raw/                     committed Northwind CSVs
scripts/load_raw.py           loads the CSVs into the `raw` schema of northwind.duckdb
models/
  staging/northwind/          stg_northwind__*  (views, 1:1 with sources, cleaned/typed)
  intermediate/               int_*  (views, joins & revenue calcs)
  marts/                      dim_* and fct_*  (tables, the star schema)
macros/generate_schema_name.sql   use schema names (raw/staging/intermediate/marts) verbatim
```

### Star schema (marts)

| Model             | Grain                     | Notes                                            |
|-------------------|---------------------------|--------------------------------------------------|
| `dim_date`        | one row per calendar day  | conformed date dimension                         |
| `dim_customer`    | one row per customer      |                                                  |
| `dim_product`     | one row per product       | enriched with category & supplier                |
| `dim_employee`    | one row per employee      | resolved manager name (self-join)                |
| `dim_shipper`     | one row per shipper       |                                                  |
| `fct_order_items` | one row per order line    | measures: quantity, gross/discount/net amount    |
| `fct_orders`      | one row per order         | measures: order_total, freight, days_to_ship, is_late |

The DuckDB warehouse uses four schemas: `raw`, `staging`, `intermediate`, `marts`.

## Setup & run

```bash
# 1. Install dependencies (creates .venv)
uv sync

# 2. Load the raw CSVs into the `raw` schema of northwind.duckdb
uv run python scripts/load_raw.py

# 3. Install the dbt_utils package (sourced from git)
uv run dbt deps --profiles-dir .

# 4. Build all models and run all tests
uv run dbt build --profiles-dir .
```

Inspect the results directly with DuckDB:

```bash
uv run python -c "import duckdb; c=duckdb.connect('northwind.duckdb'); \
print(c.sql('select sum(net_amount) as net_revenue from marts.fct_order_items'))"
```

> Note: `profiles.yml` lives in the repo root, so dbt is invoked with `--profiles-dir .`.

## Environment notes

This project was developed in a sandbox whose network is restricted to PyPI and GitHub.
Consequently: data is loaded from local CSVs (not over `httpfs`), and `dbt_utils` is
installed from git rather than dbt Hub.
