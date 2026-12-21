WITH medias AS (
    SELECT continent,
           ROUND(AVG(lifeexpectancy), 1) AS esperanza_media
    FROM country
    GROUP BY continent
)
SELECT c.name,
       c.continent,
       c.lifeexpectancy,
       m.esperanza_media
FROM country AS c
INNER JOIN medias AS m
ON c.continent = m.continent
WHERE c.continent = 'Africa'
AND c.lifeexpectancy > m.esperanza_media
ORDER BY c.lifeexpectancy DESC;