/*
  Microsoft Access SQL statements shown in the report's execution section.
  They differ from the assigned mutation tasks in 02_assigned_update_tasks.sql.
  Work only on a backup copy.
*/

-- 1. Insert supplier S10.
INSERT INTO S (SN, SNAME, STATUS, CITY)
VALUES ('S10', 'Поставщик 10', 15, 'Нью-Йорк');

-- 2. Increase status by 5 for suppliers delivering to project J1.
UPDATE S
SET STATUS = STATUS + 5
WHERE SN IN (
    SELECT SPJ.SN
    FROM SPJ
    WHERE SPJ.JN = 'J1'
);

-- 3. Delete projects for which every part has at least one recorded delivery.
-- This is destructive and was not one of the three tasks listed in the report.
DELETE FROM J
WHERE NOT EXISTS (
    SELECT *
    FROM P
    WHERE NOT EXISTS (
        SELECT *
        FROM SPJ
        WHERE SPJ.JN = J.JN
          AND SPJ.PN = P.PN
    )
);
