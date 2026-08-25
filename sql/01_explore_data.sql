-- Preview the data
ATTACH 'pedestrian.duckdb' AS pedestrian;

SELECT *
FROM pedestrian.main.pedestrian_counts
LIMIT 10;