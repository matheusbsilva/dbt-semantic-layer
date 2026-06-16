"""Load the raw Northwind CSVs into the `raw` schema of the local DuckDB warehouse.

The CSVs live in ``data/raw/`` (committed to the repo). If any are missing they
are downloaded from the public GitHub mirror of the Northwind dataset.

Run with:  uv run python scripts/load_raw.py
"""

from __future__ import annotations

import urllib.request
from pathlib import Path

import duckdb

PROJECT_ROOT = Path(__file__).resolve().parents[1]
RAW_DIR = PROJECT_ROOT / "data" / "raw"
DB_PATH = PROJECT_ROOT / "northwind.duckdb"

GITHUB_BASE = (
    "https://raw.githubusercontent.com/graphql-compose/graphql-compose-examples/"
    "master/examples/northwind/data/csv"
)

# Source tables -> landed verbatim into the `raw` schema (no transformation here).
TABLES = [
    "categories",
    "customers",
    "employees",
    "employee_territories",
    "order_details",
    "orders",
    "products",
    "shippers",
    "suppliers",
    "territories",
]


def ensure_csv(table: str) -> Path:
    """Return the local CSV path, downloading it from GitHub if absent."""
    csv_path = RAW_DIR / f"{table}.csv"
    if not csv_path.exists():
        RAW_DIR.mkdir(parents=True, exist_ok=True)
        url = f"{GITHUB_BASE}/{table}.csv"
        print(f"  downloading {table}.csv from {url}")
        urllib.request.urlretrieve(url, csv_path)
    return csv_path


def main() -> None:
    con = duckdb.connect(str(DB_PATH))
    con.execute("CREATE SCHEMA IF NOT EXISTS raw;")

    for table in TABLES:
        csv_path = ensure_csv(table)
        # read_csv_auto is built into DuckDB (no extension needed). The source data
        # encodes missing values as the literal token NULL, so declare it as nullstr.
        con.execute(
            f"""
            CREATE OR REPLACE TABLE raw.{table} AS
            SELECT * FROM read_csv_auto(
                '{csv_path.as_posix()}',
                header = true,
                nullstr = 'NULL',
                all_varchar = true
            );
            """
        )
        (n,) = con.execute(f"SELECT count(*) FROM raw.{table}").fetchone()
        print(f"  loaded raw.{table:<22} {n:>6} rows")

    con.close()
    print(f"\nDone. Warehouse: {DB_PATH}")


if __name__ == "__main__":
    main()
