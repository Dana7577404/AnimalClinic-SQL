USE animalclinic;

SELECT animalName, species, birth
FROM animalinfo;

SELECT * FROM animalinfo
WHERE species = 'dog';

SELECT * FROM animalinfo
ORDER BY animalName ASC;

SELECT * FROM events
LIMIT 5;

SELECT DISTINCT species
FROM animalinfo;

SELECT animalName AS Name,
       species AS AnimalType,
       birth AS Birthday
FROM animalinfo;

SELECT * FROM animalinfo
WHERE species = 'dog' AND gender = 'm';

SELECT * FROM animalinfo
WHERE species = 'dog' OR species = 'cat';

SELECT * FROM animalinfo
WHERE NOT species = 'dog';

SELECT * FROM animalinfo
WHERE birth BETWEEN '2015-01-01' AND '2020-12-31';

SELECT * FROM animalinfo
WHERE species IN ('cat', 'dog', 'bird');

SELECT * FROM animalinfo
WHERE death IS NULL;

SELECT * FROM animalinfo
WHERE death IS NOT NULL;

SELECT * FROM animalinfo
WHERE animalName LIKE 'b%';

SELECT * FROM animalinfo
WHERE animalName RLIKE '^b';

SELECT COUNT(*) AS TotalAnimals
FROM animalinfo;

SELECT species, COUNT(*) AS Total
FROM animalinfo
GROUP BY species;

SELECT species, COUNT(*) AS Total
FROM animalinfo
GROUP BY species
HAVING COUNT(*) > 1;

SELECT MIN(birth) AS Oldest,
       MAX(birth) AS Youngest
FROM animalinfo;

SELECT animalName, YEAR(birth) AS BirthYear
FROM animalinfo;

SELECT animalName, MONTH(birth) AS BirthMonth
FROM animalinfo;

SELECT animalName, DAY(birth) AS BirthDay
FROM animalinfo;

SELECT CURDATE() AS Today;

SELECT NOW() AS CurrentDateTime;

SELECT animalName,
       TIMESTAMPDIFF(YEAR, birth, IFNULL(death, CURDATE())) AS Age
FROM animalinfo;

SELECT animalName,
       DATEDIFF(IFNULL(death, CURDATE()), birth) AS AgeInDays
FROM animalinfo;

SELECT AVG(TIMESTAMPDIFF(YEAR, birth, IFNULL(death, CURDATE()))) AS AverageAge
FROM animalinfo;

SELECT ROUND(AVG(TIMESTAMPDIFF(YEAR, birth, IFNULL(death, CURDATE()))), 2) AS AverageAge
FROM animalinfo;

SELECT SUM(TIMESTAMPDIFF(YEAR, birth, IFNULL(death, CURDATE()))) AS TotalAge
FROM animalinfo;

SELECT species,
       AVG(TIMESTAMPDIFF(YEAR, birth, IFNULL(death, CURDATE()))) AS AverageAge
FROM animalinfo
GROUP BY species;

SELECT animalName, birth
FROM animalinfo
WHERE MONTH(birth) = MONTH(DATE_ADD(NOW(), INTERVAL 1 MONTH));

SELECT animalName, birth,
       MONTHNAME(birth) AS BirthMonth
FROM animalinfo;


SELECT animalName, birth,
       DAYNAME(birth) AS BirthDay
FROM animalinfo;

SELECT TIME(NOW()) AS CurrentTime;

SELECT (4+1)*5 AS Result;

SELECT SIN(PI()/4) AS Result;

SELECT SQRT(625) AS Result;

SELECT CURRENT_DATE() AS Today;

SELECT YEAR(CURDATE()) AS CurrentYear;

SELECT MONTH(CURRENT_DATE()) AS CurrentMonth;

SELECT animalName, birth, CURDATE(),
       (YEAR(CURRENT_DATE) - YEAR(birth)) AS AGE
FROM animalinfo;

SELECT animalName, birth, CURRENT_DATE,
       (YEAR(CURRENT_DATE) - YEAR(birth)) -
       (RIGHT(CURRENT_DATE, 5) < RIGHT(birth, 5)) AS age
FROM animalinfo;

SELECT animalName, birth, CURRENT_DATE,
       (YEAR(CURRENT_DATE) - YEAR(birth)) -
       (RIGHT(CURRENT_DATE, 5) < RIGHT(birth, 5)) AS age
FROM animalinfo
ORDER BY animalName;

SELECT animalName, YEAR(death) - YEAR(birth) AS Age
FROM animalinfo
WHERE death IS NOT NULL;

SELECT animalName, MONTHNAME(birth) AS Month
FROM animalinfo
WHERE MONTH(birth) = 8;

SELECT species, gender, COUNT(*) AS Total
FROM animalinfo
GROUP BY species, gender;

SELECT species, gender, COUNT(*) AS Total
FROM animalinfo
GROUP BY species, gender
HAVING COUNT(*) > 1;

SELECT species, COUNT(*) AS Total
FROM animalinfo
GROUP BY species
ORDER BY species;

SELECT species, COUNT(*) AS Total
FROM animalinfo
WHERE death IS NULL
GROUP BY species;

SELECT ownerId, COUNT(*) AS Total
FROM animalinfo
GROUP BY ownerId;