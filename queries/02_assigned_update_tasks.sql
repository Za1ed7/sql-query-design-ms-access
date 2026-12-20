/*
  These statements correspond to the three UPDATE/INSERT/DELETE tasks listed
  in the assignment section of the submitted report. They were NOT the three
  mutation statements shown as executed in the report.

  IMPORTANT: Back up the database before running any statement below.
  Verify the SELECT preview first, then execute each mutation separately.
*/

-- A. Preview the part supplied by S4 to J3 before inserting the same part for J5.
SELECT SN, PN, JN, QTY
FROM SPJ
WHERE SN = 'S4' AND JN = 'J3';

-- A. Insert the S4 -> J5 delivery for the part used by S4 on J3, quantity 500.
INSERT INTO SPJ (SN, PN, JN, QTY)
SELECT 'S4', SPJ.PN, 'J5', 500
FROM SPJ
WHERE SPJ.SN = 'S4' AND SPJ.JN = 'J3';

-- B. Preview suppliers that supply blue parts.
SELECT DISTINCT SPJ.SN
FROM SPJ
INNER JOIN P ON SPJ.PN = P.PN
WHERE P.COLOR = 'Синий';

-- B. Change those suppliers' city to Berlin.
UPDATE S
SET CITY = 'Берлин'
WHERE SN IN (
    SELECT DISTINCT SPJ.SN
    FROM SPJ
    INNER JOIN P ON SPJ.PN = P.PN
    WHERE P.COLOR = 'Синий'
);

-- C. Preview deliveries by status-10 suppliers with quantity <= 200.
SELECT SPJ.*
FROM SPJ
WHERE SPJ.QTY <= 200
  AND SPJ.SN IN (SELECT S.SN FROM S WHERE S.STATUS = 10);

-- C. Delete those deliveries only after confirming the preview.
DELETE FROM SPJ
WHERE QTY <= 200
  AND SN IN (SELECT S.SN FROM S WHERE S.STATUS = 10);
