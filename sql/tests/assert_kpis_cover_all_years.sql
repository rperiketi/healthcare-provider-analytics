SELECT COUNT(*) AS n FROM mart_national_kpis 
    HAVING COUNT(*) <> 6
    OR COUNT(DISTINCT year) <> 6
    OR MIN(year) <> 2019
    OR MAX(year) <> 2024;
