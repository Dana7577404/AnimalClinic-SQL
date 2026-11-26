USE animalclinic;

SELECT animalinfo.animalName, ownerinfo.ownerName
FROM animalinfo
INNER JOIN ownerinfo
ON animalinfo.ownerId = ownerinfo.ownerId;

-- 2. Diagnostic
SELECT animalinfo.animalName, events.eventRemark
FROM animalinfo
INNER JOIN events
ON animalinfo.animalId = events.animalId
AND events.eventType = 'diagnostic';

-- 3. Three tables
SELECT events.eventId, animalinfo.animalName,
       ownerinfo.ownerName, events.eventType
FROM animalinfo
INNER JOIN ownerinfo
ON animalinfo.ownerId = ownerinfo.ownerId
INNER JOIN events
ON animalinfo.animalId = events.animalId
ORDER BY events.eventId;

-- 4. JOIN without INNER JOIN
SELECT animalinfo.animalName, animalinfo.species,
       events.eventRemark, events.eventDate
FROM animalinfo, events
WHERE animalinfo.animalId = events.animalId
AND eventType = 'litter';

-- 5. Age
SELECT animalName,
       YEAR(eventDate) - YEAR(birth) AS Age
FROM animalinfo, events
WHERE animalinfo.animalId = events.animalId
AND eventType = 'litter'
ORDER BY animalName;

-- 6. Four tables
SELECT animalName, ownerName, vetName, eventRemark
FROM animalinfo, ownerinfo, vetinfo, events
WHERE animalinfo.animalId = events.animalId
AND events.vetId = vetinfo.vetId
AND animalinfo.ownerId = ownerinfo.ownerId
AND eventType = 'surgery';

-- 7. CROSS JOIN
SELECT animalinfo.animalName, events.eventRemark
FROM animalinfo CROSS JOIN events
WHERE animalinfo.animalId = events.animalId
AND eventType = 'checkup';

-- 8. SELF JOIN
SELECT p1.animalName, p1.gender, p1.species,
       p2.animalName, p2.gender, p2.species
FROM animalinfo AS p1, animalinfo AS p2
WHERE p1.species = p2.species
AND p1.gender = 'f'
AND p2.gender = 'm';

-- 9. LEFT JOIN
SELECT animalName, species, eventRemark, eventDate
FROM animalinfo
LEFT JOIN events
ON animalinfo.animalId = events.animalId
AND eventType = 'litter';

-- 10. RIGHT JOIN
SELECT animalName, species, eventType
FROM animalinfo
RIGHT JOIN events
ON animalinfo.animalId = events.animalId;