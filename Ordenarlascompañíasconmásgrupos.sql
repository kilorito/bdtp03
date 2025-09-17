SELECT field2 AS compania, COUNT(*) AS cantidad
FROM kpop_group_debut_astrology
GROUP BY field2
ORDER BY cantidad DESC;