SELECT
    CASE
        WHEN vote_average < 5 THEN 'mala'
        WHEN vote_average < 7 THEN 'regular'
        ELSE 'buena'
    END AS calificacion,
    COUNT(*) AS cantidad_peliculas
FROM movies
GROUP BY calificacion;