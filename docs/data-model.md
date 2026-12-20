# Relational data model

The exercise models deliveries of parts from suppliers to projects through four related tables.

## Tables and fields

### `S` — suppliers

| Field | Type | Meaning |
|---|---|---|
| `SN` | Text | Supplier identifier; primary key |
| `SNAME` | Text | Anonymized supplier label |
| `STATUS` | Integer | Supplier status value |
| `CITY` | Text | Supplier city |

### `P` — parts

| Field | Type | Meaning |
|---|---|---|
| `PN` | Text | Part identifier; primary key |
| `PNAME` | Text | Part name |
| `COLOR` | Text | Part color |
| `WEIGHT` | Integer | Part weight |
| `CITY` | Text | Part storage city |

### `J` — projects

| Field | Type | Meaning |
|---|---|---|
| `JN` | Text | Project identifier; primary key |
| `JNAME` | Text | Project name |
| `CITY` | Text | Project city |

### `SPJ` — deliveries

| Field | Type | Meaning |
|---|---|---|
| `SN` | Text | Supplier foreign key |
| `PN` | Text | Part foreign key |
| `JN` | Text | Project foreign key |
| `QTY` | Integer | Delivered quantity |

Composite primary key: (`SN`, `PN`, `JN`). Foreign keys: `SN → S.SN`, `PN → P.PN`, `JN → J.JN`.

## Relationship view

```text
S (1) ─────< SPJ >───── (1) P
                |
                |
               (1)
                J
```

Each `SPJ` record links one supplier, one part, and one project. A supplier may deliver multiple parts to multiple projects; a part may appear in multiple deliveries; and a project may receive multiple parts from multiple suppliers.

## Reproduction note

The CSV seed set is a sanitized baseline based on the sample tables in the methodical guide. Supplier names are replaced with generic labels. The completed report's screenshots show a changed database state, so their outputs should not be assumed to match these baseline CSVs exactly.
