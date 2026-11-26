USE animalclinic;

-- 1. IN
SELECT animalId, animalName
FROM animalinfo
WHERE animalId IN (
    SELECT animalId FROM events
    WHERE eventType = 'diagnostic'
);

-- 2. EXISTS
SELECT *
FROM animalinfo AS a
WHERE EXISTS (
    SELECT 1
    FROM events AS e
    INNER JOIN vetinfo AS v
    ON e.vetId = v.vetId
    WHERE e.animalId = a.animalId
    AND v.vetName = 'Alan Moos'
);

-- 3. GROUP BY and HAVING
SELECT vetName
FROM vetinfo
WHERE vetId IN (
    SELECT vetId
    FROM events
    GROUP BY vetId
    HAVING COUNT(*) > 3
);

-- 4. ANY
SELECT *
FROM animalinfo
WHERE animalId = ANY (
    SELECT animalId
    FROM events
    WHERE eventType = 'surgery'
);

-- 5. UNION
SELECT animalId FROM animalinfo
UNION
SELECT animalId FROM events;

-- 6. UNION ALL
SELECT animalId FROM animalinfo
UNION ALL
SELECT animalId FROM events;

-- 7. EXISTS
SELECT *
FROM vetinfo AS v
WHERE EXISTS (
    SELECT 1
    FROM events AS e
    INNER JOIN animalinfo AS a
    ON e.animalId = a.animalId
    WHERE e.vetId = v.vetId
    AND a.death IS NOT NULL
);

-- 8. CONCAT and UNION
SELECT CONCAT(vetName) AS FullName
FROM vetinfo
UNION
SELECT CONCAT(ownerName)
FROM ownerinfo;

-- 9. UNION and categories
SELECT animalName, 'Patient' AS Category
FROM animalinfo
WHERE death IS NULL
UNION
SELECT animalName, 'Deceased' AS Category
FROM animalinfo
WHERE death IS NOT NULL;

-- 10. UNION and ORDER BY
SELECT vetName AS FullName
FROM vetinfo
UNION
SELECT ownerName
FROM ownerinfo
ORDER BY FullName;