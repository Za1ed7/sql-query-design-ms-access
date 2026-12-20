/*
  Microsoft Access SQL.
  These are the 13 SELECT queries documented in the submitted report's
  execution screenshots. They are not the same as the requirement list;
  see ../docs/source-review.md.
  Run one query at a time in Access SQL View.
*/

-- 1. Parts supplied by suppliers located in Paris.
SELECT DISTINCT
    P.PN AS [Part ID],
    P.PNAME AS [Part Name],
    P.COLOR AS [Color],
    P.WEIGHT AS [Weight],
    P.CITY AS [Part City]
FROM
    (P INNER JOIN SPJ ON P.PN = SPJ.PN)
    INNER JOIN S ON S.SN = SPJ.SN
WHERE
    S.CITY = 'Париж';

-- 2. Projects supplied with parts whose weight is greater than 17.
SELECT DISTINCT
    J.JN AS [Project ID],
    J.JNAME AS [Project Name],
    J.CITY AS [Project City]
FROM
    (J INNER JOIN SPJ ON J.JN = SPJ.JN)
    INNER JOIN P ON P.PN = SPJ.PN
WHERE
    P.WEIGHT > 17;

-- 3. Suppliers that deliver to both project J3 and project J6.
SELECT DISTINCT
    SPJ1.SN AS [Supplier ID]
FROM
    SPJ AS SPJ1
    INNER JOIN SPJ AS SPJ2 ON SPJ1.SN = SPJ2.SN
WHERE
    SPJ1.JN = 'J3'
    AND SPJ2.JN = 'J6';

-- 4. Deliveries whose quantity equals the maximum delivery quantity.
SELECT
    SPJ.SN AS [Supplier ID],
    SPJ.PN AS [Part ID],
    SPJ.JN AS [Project ID],
    SPJ.QTY AS [Quantity]
FROM
    SPJ
WHERE
    SPJ.QTY = (SELECT MAX(QTY) FROM SPJ);

-- 5. Distinct supplier-name and supplier-status combinations.
SELECT DISTINCT
    S.SNAME AS [Supplier Name],
    S.STATUS AS [Supplier Status]
FROM
    S;

-- 6. Parts that are not supplied to any project located in London.
SELECT
    P.PN AS [Part ID],
    P.CITY AS [Part City]
FROM
    P
WHERE
    P.PN NOT IN (
        SELECT DISTINCT SPJ.PN
        FROM SPJ
        INNER JOIN J ON SPJ.JN = J.JN
        WHERE J.CITY = 'Лондон'
    );

-- 7. Delivery triples where supplier, part, and project are not all in one city.
SELECT DISTINCT
    SPJ.SN AS [Supplier ID],
    SPJ.PN AS [Part ID],
    SPJ.JN AS [Project ID]
FROM
    ((SPJ INNER JOIN S ON SPJ.SN = S.SN)
    INNER JOIN P ON SPJ.PN = P.PN)
    INNER JOIN J ON SPJ.JN = J.JN
WHERE
    NOT (S.CITY = P.CITY AND P.CITY = J.CITY);

-- 8. Supplier-city and project-city pairs connected by at least one delivery.
SELECT DISTINCT
    S.CITY AS [Supplier City],
    J.CITY AS [Project City]
FROM
    (SPJ INNER JOIN S ON SPJ.SN = S.SN)
    INNER JOIN J ON SPJ.JN = J.JN;

-- 9. Parts delivered where supplier and project share a city, or to Oslo projects.
SELECT DISTINCT
    SPJ.PN AS [Part ID]
FROM
    (SPJ INNER JOIN S ON SPJ.SN = S.SN)
    INNER JOIN J ON SPJ.JN = J.JN
WHERE
    S.CITY = J.CITY
    OR J.CITY = 'Осло';

-- 10. Pairs of different parts delivered by the same supplier.
SELECT DISTINCT
    SPJ1.PN AS [First Part],
    SPJ2.PN AS [Second Part]
FROM
    SPJ AS SPJ1
    INNER JOIN SPJ AS SPJ2 ON SPJ1.SN = SPJ2.SN
WHERE
    SPJ1.PN < SPJ2.PN;

-- 11. Parts for which at least one project/part group has average quantity > 320.
SELECT DISTINCT
    SPJ.PN AS [Part ID]
FROM
    SPJ
GROUP BY
    SPJ.PN,
    SPJ.JN
HAVING
    AVG(SPJ.QTY) > 320;

-- 12. Suppliers that deliver every project (relational division via double NOT EXISTS).
SELECT
    S.SN AS [Supplier ID],
    S.SNAME AS [Supplier Name]
FROM
    S
WHERE NOT EXISTS (
    SELECT *
    FROM J
    WHERE NOT EXISTS (
        SELECT *
        FROM SPJ
        WHERE SPJ.SN = S.SN
          AND SPJ.JN = J.JN
    )
);

-- 13. Part identifiers delivered to projects located in Athens.
SELECT DISTINCT
    SPJ.PN AS [Part ID]
FROM
    SPJ
    INNER JOIN J ON SPJ.JN = J.JN
WHERE
    J.CITY = 'Афины';
