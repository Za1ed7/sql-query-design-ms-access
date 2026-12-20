"""Run a portable SQLite smoke test for the Access SELECT examples.

This checks the relational logic against the bundled CSV baseline. It is not
an execution test against the Microsoft Access ACE/Jet SQL engine.
"""

from __future__ import annotations

import csv
import re
import sqlite3
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
TABLES = ("S", "P", "J", "SPJ")
NUMERIC_FIELDS = {"STATUS", "WEIGHT", "QTY"}


def load_table(connection: sqlite3.Connection, table: str) -> None:
    csv_path = ROOT / "data" / f"{table}.csv"
    with csv_path.open("r", encoding="utf-8-sig", newline="") as handle:
        reader = csv.DictReader(handle)
        fields = reader.fieldnames
        if not fields:
            raise ValueError(f"Missing CSV header: {csv_path}")
        rows = list(reader)

    definitions = ", ".join(
        f'"{field}" {"INTEGER" if field in NUMERIC_FIELDS else "TEXT"}'
        for field in fields
    )
    placeholders = ", ".join("?" for _ in fields)
    columns = ", ".join(f'"{field}"' for field in fields)
    connection.execute(f'CREATE TABLE "{table}" ({definitions})')

    values = []
    for row in rows:
        converted = []
        for field in fields:
            value = row[field]
            converted.append(int(value) if field in NUMERIC_FIELDS else value)
        values.append(tuple(converted))
    connection.executemany(
        f'INSERT INTO "{table}" ({columns}) VALUES ({placeholders})', values
    )


def split_queries(sql_text: str) -> list[str]:
    without_block_comments = re.sub(r"/\*.*?\*/", "", sql_text, flags=re.S)
    without_line_comments = re.sub(r"--.*", "", without_block_comments)
    return [part.strip() for part in without_line_comments.split(";") if part.strip()]


def main() -> int:
    query_file = ROOT / "queries" / "01_report_select_queries.sql"
    if not query_file.is_file():
        print(f"Query file not found: {query_file}", file=sys.stderr)
        return 2

    try:
        with sqlite3.connect(":memory:") as connection:
            for table in TABLES:
                load_table(connection, table)
            queries = split_queries(query_file.read_text(encoding="utf-8"))
            if len(queries) != 13:
                raise ValueError(f"Expected 13 SELECT queries, found {len(queries)}")
            for index, query in enumerate(queries, start=1):
                cursor = connection.execute(query)
                rows = cursor.fetchall()
                print(f"Query {index:02d}: OK — {len(rows)} row(s)")
    except (OSError, sqlite3.Error, ValueError) as exc:
        print(f"Validation failed: {exc}", file=sys.stderr)
        return 1

    print("\nSQLite smoke test passed. This does not certify Access-engine compatibility.")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
