SELECT 
    field1 AS grupo,
    field6 AS premios,
    RANK() OVER (ORDER BY field6 DESC) AS ranking
FROM kpop_group_debut_astrology;