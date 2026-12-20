# SQL Query Design with Microsoft Access

A portfolio-ready academic case study demonstrating relational query patterns in Microsoft Access SQL using a supplier–parts–projects database.

## What this project covers

- Single-table selection and `DISTINCT` results.
- Multi-table `INNER JOIN` queries.
- Self-joins for supplier and project relationships.
- Scalar subqueries (`MAX`).
- Set exclusion with `NOT IN`.
- Grouping and aggregate filtering with `GROUP BY` and `HAVING`.
- Relational division using nested `NOT EXISTS` (suppliers that cover every project).
- Insert, update, and delete examples, separated by provenance.

## Repository structure

```text
.
├── data/
│   ├── S.csv
│   ├── P.csv
│   ├── J.csv
│   └── SPJ.csv
├── queries/
│   ├── 01_report_select_queries.sql
│   ├── 02_assigned_update_tasks.sql
│   └── 03_report_update_examples.sql
└── docs/
    ├── data-model.md
    └── source-review.md
```

## Data model

| Table | Purpose | Primary key |
|---|---|---|
| `S` | Suppliers | `SN` |
| `P` | Parts | `PN` |
| `J` | Projects | `JN` |
| `SPJ` | Supplier/part/project deliveries | (`SN`, `PN`, `JN`) |

`SPJ` references `S`, `P`, and `J`. The four CSV files are a clean, anonymized baseline transcribed from the sample tables in the laboratory methodical guide. They are not represented as a byte-for-byte export of the uploaded `.accdb` file.

## Run in Microsoft Access

1. Create a blank Access database.
2. Import each CSV file as a table named exactly `S`, `P`, `J`, and `SPJ`.
3. Set the key fields listed in `docs/data-model.md` and create the relationships if you want referential-integrity checks.
4. Open **Create → Query Design**, close the table picker, then switch to **View → SQL View**.
5. Copy and run one `SELECT` statement at a time from `queries/01_report_select_queries.sql`.
6. Treat the two mutation files as examples only. Back up the database before running any `INSERT`, `UPDATE`, or `DELETE` statement.
7. Optionally run `python tools/validate_select_queries.py` to perform a portable SQLite smoke test against the bundled CSV baseline.

The validation script checks SQL parsing and relational logic in SQLite only; it is not a substitute for testing in Microsoft Access. The queries in `01_report_select_queries.sql` are transcribed from the SQL screenshots in the submitted report. They represent the queries that the report documents as executed, not a claim that they match the assignment list. Read `docs/source-review.md` before using them as evidence of assignment completion.

## Important scope and validation notes

- The assignment requirements listed in the submitted report do not match the query descriptions and SQL screenshots documented later in that report. This discrepancy is recorded explicitly in `docs/source-review.md`.
- The report also shows a later database state: a supplier `S10` has been added, supplier statuses have changed, and a project has been deleted. Those changes make some screenshots unsuitable as a clean baseline for reproducing the original sample database.
- The original Access database is not included. The uploaded `.accdb` file could not be fully inspected with the available database readers, so this repository does not claim that its internal tables or saved queries were independently verified.
- SQL dialect: Microsoft Access (ACE/Jet) SQL. Minor syntax differences may be needed in SQLite, PostgreSQL, or MySQL.
- The bundled SQLite smoke test returns 13 successful query executions on the clean CSV baseline. It is intentionally labelled as a smoke test, not Access-engine validation.
- This is an academic demonstration, not a production supplier-management system.

## Source material

Prepared from a laboratory methodical guide titled *Формирование запросов на языке SQL* and a submitted Lab 11 report. Student identifiers, university cover-page details, signatures, and the original binary database have been excluded from this public version.
