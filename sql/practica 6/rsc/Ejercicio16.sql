WITH ciudades AS (
    SELECT countrycode,
           COUNT(*) AS num_ciudades
    FROM city
    GROUP BY countrycode
),
idiomas AS (
    SELECT countrycode,
           COUNT(*) AS num_idiomas
    FROM countrylanguage
    GROUP BY countrycode
)
SELECT c.name,
       ci.num_ciudades,
       i.num_idiomas
FROM country AS c
INNER JOIN ciudades AS ci
ON c.code = ci.countrycode
INNER JOIN idiomas AS i
ON c.code = i.countrycode
WHERE c.continent = 'South America'
ORDER BY ci.num_ciudades DESC;