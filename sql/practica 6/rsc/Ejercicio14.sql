SELECT name, population
FROM country
WHERE population > (
    SELECT AVG(population)
    FROM country
)