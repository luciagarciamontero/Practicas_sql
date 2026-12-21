SELECT ci.name AS ciudad,
       co.name AS pais,
       ci.population
FROM city AS ci
INNER JOIN country AS co
ON ci.countrycode = co.code
WHERE ci.population > 8000000
ORDER BY ci.population DESC;