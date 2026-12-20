# Source review: assignment requirements vs. documented execution

This review separates what the report says was required from what its screenshots show was executed. It is intentionally not presented as a full correctness sign-off.

## Main discrepancy

The assignment list in the submitted report asks for a particular set of 13 selection queries and three data-modification tasks. The execution section later documents a substantially different set of 13 selection queries and three different modification operations. The requirements and execution evidence therefore do not align.

| Item | Requirement listed in the report | Operation documented in the execution section | Assessment |
|---|---|---|---|
| SELECT 1 | Parts supplied for projects in Athens | Parts supplied by suppliers located in Paris | Different filter and join path |
| SELECT 2 | Projects for which delivery quantities are below 500 | Projects supported by parts with weight greater than 17 | Different measure and condition |
| SELECT 3 | Suppliers with deliveries above 400 | Suppliers that deliver to both projects J3 and J6 | Different predicate |
| SELECT 4 | Deliveries with quantity from 300 through 750 | Deliveries equal to the maximum quantity | Different range/aggregate condition |
| SELECT 5 | Distinct supplier status–city pairs | Distinct supplier name–status pairs | Different selected fields |
| SELECT 6 | Triples where supplier, part, and project are in one city | Parts not supplied to projects in London | Different task |
| SELECT 7 | Project identifiers/cities for projects not receiving every part | Triples where supplier, part, and project are not all in one city | Different task |
| SELECT 8 | Part-city to project-city pairs | Supplier-city to project-city pairs | Different source entity |
| SELECT 9 | Parts supplied for Athens projects or by Athens suppliers | Parts for same-city supplier/project deliveries or Oslo projects | Different predicate |
| SELECT 10 | Parts supplied to project J4 by London suppliers | Pairs of parts supplied by the same supplier | Different task |
| SELECT 11 | Projects supplied by more than one supplier | Parts associated with a project/part group whose average quantity exceeds 320 | Different grouping and output |
| SELECT 12 | Projects supplied with parts stored in the supplier's city | Suppliers that supply every project | Different task |
| SELECT 13 | Number of projects in each city | Part identifiers supplied to projects in Athens | Different aggregation and output |

## Modification-task discrepancy

The report's assignment list asks to:

1. Insert an `SPJ` delivery for supplier `S4` to project `J5`, using the part that `S4` supplies to `J3`, with quantity 500.
2. Change the city of suppliers who supply blue parts to Berlin.
3. Delete deliveries made by suppliers with status 10 when quantity is no more than 200.

The execution section instead shows:

1. Insert supplier `S10` into `S`.
2. Increase the status by 5 for suppliers that deliver to project `J1`.
3. Delete projects for which every part has a recorded delivery.

These are not equivalent operations. The separate SQL files preserve both groups without conflating them.

## Database-state caveat

The execution screenshots show a later state in which `S10` exists, supplier statuses have changed, and project `J4` is absent from the displayed project table. The report also includes query-result screenshots whose outputs appear consistent with that changed state. Because the original `.accdb` file could not be fully read with the available Access database reader, the exact order and complete contents of its saved objects could not be independently confirmed.

## Public-version handling

The public repository uses anonymized supplier labels and a clean baseline dataset from the methodical guide. It does not include the student's cover page, university/group identifiers, signatures, or the original `.accdb` binary. SQL screenshots were transcribed as query text where legible; the statements have not been independently re-run against the submitted database file.


## Portable baseline smoke-test observations

The included `tools/validate_select_queries.py` script runs the 13 SELECT statements against the bundled CSV baseline using SQLite. All 13 statements parse and execute on that baseline. The row counts are 3, 4, 1, 2, 5, 3, 23, 11, 6, 15, 5, 1, and 6 respectively. This is only a portable logic/syntax smoke test; the Microsoft Access engine has not been run in this environment.

One comparison is especially illustrative: the baseline includes both J3 and J4 in Athens, and the baseline SPJ data records deliveries of all six parts to J4. Query 13 therefore returns six part IDs in the bundled baseline. The submitted report's screenshot for query 13 shows only P3 and P6. The execution report also shows J4 missing from the project table and documents a deletion of projects supplied with every part. Taken together, these facts indicate that the screenshot output came from a changed or differently ordered database state, rather than the clean baseline reproduced here.
