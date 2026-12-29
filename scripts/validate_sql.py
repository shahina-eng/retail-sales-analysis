#!/usr/bin/env python3
"""Import the repository CSV into SQLite, execute SQL files, and verify dataset baseline."""

from __future__ import annotations

import csv
import sqlite3
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
CSV_PATH = ROOT / "Superstore_Sales.csv"
SQL_DIR = ROOT / "sql"
TABLE = "superstore_sales"


def quote_identifier(value: str) -> str:
    return '"' + value.replace('"', '""') + '"'


def import_csv(connection: sqlite3.Connection) -> int:
    if not CSV_PATH.exists():
        raise FileNotFoundError(f"Dataset not found: {CSV_PATH}")

    with CSV_PATH.open("r", encoding="utf-8-sig", newline="") as handle:
        reader = csv.DictReader(handle)
        if not reader.fieldnames:
            raise ValueError("CSV has no header row.")

        headers = reader.fieldnames
        columns = ", ".join(f"{quote_identifier(h)} TEXT" for h in headers)
        connection.execute(f"CREATE TABLE {quote_identifier(TABLE)} ({columns})")

        placeholders = ", ".join("?" for _ in headers)
        column_list = ", ".join(quote_identifier(h) for h in headers)
        insert_sql = (
            f"INSERT INTO {quote_identifier(TABLE)} ({column_list}) "
            f"VALUES ({placeholders})"
        )

        count = 0
        batch = []
        for row in reader:
            batch.append([row.get(h) for h in headers])
            if len(batch) >= 1000:
                connection.executemany(insert_sql, batch)
                count += len(batch)
                batch.clear()

        if batch:
            connection.executemany(insert_sql, batch)
            count += len(batch)

    connection.commit()
    return count


def execute_sql_file(connection: sqlite3.Connection, path: Path) -> None:
    print(f"\nRunning {path.relative_to(ROOT)}")
    source = path.read_text(encoding="utf-8")
    statement_buffer = ""

    for line in source.splitlines():
        if not statement_buffer.strip() and line.lstrip().startswith("--"):
            continue
        statement_buffer += line + "\n"
        if sqlite3.complete_statement(statement_buffer):
            statement = statement_buffer.strip()
            statement_buffer = ""
            if not statement or statement.startswith("--"):
                continue

            cursor = connection.execute(statement)
            if cursor.description:
                rows = cursor.fetchall()
                print(f"Returned {len(rows)} row(s).")
                for row in rows[:12]:
                    print("  ", tuple(row))
                if len(rows) > 12:
                    print(f"  ... {len(rows) - 12} additional row(s)")

    if statement_buffer.strip():
        raise ValueError(f"Incomplete SQL statement at end of {path.name}")


def verify_baseline(connection: sqlite3.Connection, imported_rows: int) -> None:
    row = connection.execute(
        f"""
        SELECT
            COUNT(*) AS line_count,
            COUNT(DISTINCT "Order ID") AS order_count,
            COUNT(DISTINCT "Customer ID") AS customer_count,
            ROUND(SUM(CAST("Sales" AS REAL)), 2) AS total_sales,
            ROUND(SUM(CAST("Profit" AS REAL)), 2) AS total_profit
        FROM {quote_identifier(TABLE)}
        """
    ).fetchone()

    expected = (10194, 5111, 804, 2326534.35, 292296.81)
    actual = (
        row["line_count"],
        row["order_count"],
        row["customer_count"],
        row["total_sales"],
        row["total_profit"],
    )

    if imported_rows != expected[0] or actual != expected:
        raise AssertionError(
            f"Dataset baseline mismatch. Expected {expected}; received {actual}; "
            f"CSV importer counted {imported_rows} rows."
        )

    print("\nDataset baseline checks passed:")
    print(f"  Transaction lines: {row['line_count']:,}")
    print(f"  Distinct orders:   {row['order_count']:,}")
    print(f"  Distinct customers:{row['customer_count']:>6,}")
    print(f"  Total sales:       {row['total_sales']:,.2f}")
    print(f"  Total profit:      {row['total_profit']:,.2f}")


def main() -> int:
    if not CSV_PATH.exists():
        print(f"ERROR: {CSV_PATH} is missing.", file=sys.stderr)
        return 1

    sql_files = sorted(SQL_DIR.glob("*.sql"))
    if not sql_files:
        print("ERROR: No SQL files found.", file=sys.stderr)
        return 1

    with sqlite3.connect(":memory:") as connection:
        connection.row_factory = sqlite3.Row
        row_count = import_csv(connection)

        for sql_file in sql_files:
            execute_sql_file(connection, sql_file)

        verify_baseline(connection, row_count)

    print("\nAll SQL files executed and dataset checks passed.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
