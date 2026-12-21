WITH clasificacion AS (
    SELECT CASE
        WHEN runtime < 90 THEN 'Corta'
        WHEN runtime BETWEEN 90 AND 120 THEN 'Normal'
        ELSE 'Larga'
    END AS duracion
    FROM movies
    WHERE runtime IS NOT NULL
)
SELECT duracion, COUNT(*) AS peliculas
FROM clasificacion
GROUP BY duracion
ORDER BY peliculas DESC;