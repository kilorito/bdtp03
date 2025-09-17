WITH debut_por_anio AS (
    SELECT SUBSTR(field10, 1, 4) AS debut_year, COUNT(*) AS cantidad
    FROM kpop_group_debut_astrology
    GROUP BY debut_year
)
SELECT * 
FROM debut_por_anio
ORDER BY debut_year;