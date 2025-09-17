Análisis de la industria del K-pop con SQL
Este proyecto utiliza SQL para explorar un dataset de Kaggle llamado "K-pop Group Debut Astrology", que contiene información sobre varios grupos de K-pop, su año de debut, la compañía discográfica, y los premios que han ganado. El objetivo es aplicar técnicas avanzadas de SQL, como Common Table Expressions (CTEs) y Window Functions, para obtener insights de valor sobre la industria.

Estructura del repositorio
kpop_group_debut_astrology.csv: El dataset original utilizado para el análisis.

kpop_database.db: La base de datos SQLite con los datos del CSV.

consultas.sql: Un archivo que contiene todas las consultas SQL desarrolladas.

README.md: Este documento que describe el proyecto y los hallazgos principales.

Insights Clave
A través de la ejecución de las consultas SQL, se han obtenido los siguientes descubrimientos importantes:

1. El auge de los debuts por año
Utilizando una Common Table Expression (CTE), se analizó el número de grupos que debutaron cada año.

SQL

WITH debut_por_anio AS (
    SELECT SUBSTR(field10, 1, 4) AS debut_year, COUNT(*) AS cantidad
    FROM kpop_group_debut_astrology
    GROUP BY debut_year
)
SELECT * FROM debut_por_anio
ORDER BY debut_year;
Insight: La consulta muestra una tendencia creciente en el número de debuts de grupos de K-pop, especialmente notable en los últimos años. Este patrón sugiere una expansión acelerada de la industria y un aumento en la inversión para lanzar nuevos grupos al mercado.

2. Las compañías con más grupos
Se realizó un análisis para identificar qué compañías discográficas han debutado a la mayor cantidad de grupos.

SQL

SELECT field2 AS compania, COUNT(*) AS cantidad
FROM kpop_group_debut_astrology
GROUP BY field2
ORDER BY cantidad DESC;
Insight: La compañía YG Entertainment lidera la lista con la mayor cantidad de grupos, seguida de JYP Entertainment. Este hallazgo resalta el dominio de ciertas "Big Three" (o "Big Four") en la industria, que consistentemente producen y lanzan talento a gran escala.

3. Ranking de grupos por premios ganados
Una Window Function fue utilizada para clasificar a los grupos basándose en la cantidad de premios que han recibido.

SQL

SELECT 
    field1 AS grupo,
    field6 AS premios,
    RANK() OVER (ORDER BY field6 DESC) AS ranking
FROM kpop_group_debut_astrology;
Insight: El grupo EXO se posiciona en el primer lugar con 337 premios, seguido por Girls' Generation con 231. Este ranking no solo identifica a los grupos más exitosos, sino que también sirve como un indicador del éxito comercial y la aclamación de la crítica, lo que es invaluable para la toma de decisiones en la industria musical.