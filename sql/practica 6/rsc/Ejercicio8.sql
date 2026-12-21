SELECT SUBSTR(datecrash, 7, 4) AS anio,
       COUNT(*) AS accidentes,
       SUM(fatalities) AS muertos
FROM crash
GROUP BY SUBSTR(datecrash, 7, 4)
HAVING COUNT(*) >= 80
ORDER BY accidentes DESC;