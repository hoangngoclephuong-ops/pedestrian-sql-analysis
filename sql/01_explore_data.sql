-- Preview the data
ATTACH 'pedestrian.duckdb' AS pedestrian;

SELECT *
FROM pedestrian.main.pedestrian_counts
LIMIT 10;
-- How many rows are there?
SELECT COUNT(*) AS total_rows
FROM pedestrian.main.pedestrian_counts;

--What are the columns and data types?
DESCRIBE pedestrian.main.pedestrian_counts;

--What years does the dataset cover?

SELECT
    MIN(Year) AS first_year,
    MAX(Year) AS last_year
FROM pedestrian.main.pedestrian_counts;

SELECT
    COUNT(*) AS total_rows,

    COUNT(*) - COUNT(ID) AS missing_id,

    COUNT(*) - COUNT(Date_Time) AS missing_datetime,

    COUNT(*) - COUNT(Sensor_ID) AS missing_sensor_id,

    COUNT(*) - COUNT(Sensor_Name) AS missing_sensor_name,

    COUNT(*) - COUNT(Hourly_Counts) AS missing_counts

FROM pedestrian.main.pedestrian_counts;

SELECT
    MIN(Hourly_Counts) AS minimum_count,
    MAX(Hourly_Counts) AS maximum_count,
    AVG(Hourly_Counts) AS average_count
FROM pedestrian.main.pedestrian_counts;

--Which year had the highest pedestrian traffic?
SELECT
    Year,
    SUM(Hourly_Counts) AS total_counts
FROM pedestrian.main.pedestrian_counts
GROUP BY Year
ORDER BY total_counts DESC
LIMIT 1;

--Which month has the highest average pedestrian count?
SELECT
    Month,
    AVG(Hourly_Counts) AS average_count
FROM pedestrian.main.pedestrian_counts
GROUP BY Month
ORDER BY average_count DESC
LIMIT 1;

--  available years and number of records per year
SELECT
    Year,
    COUNT(*) AS number_of_records
FROM pedestrian.main.pedestrian_counts
GROUP BY Year
ORDER BY Year;

-- Check day values
SELECT
    Day,
    COUNT(*) AS number_of_records
FROM pedestrian.main.pedestrian_counts
GROUP BY Day
ORDER BY number_of_records DESC;

--sensor coverage by year
SELECT
year,
    count(DISTINCT Sensor_ID) AS number_of_sensors,
    SUM(Hourly_Counts) AS total_counts
FROM pedestrian.main.pedestrian_counts
GROUP BY Year
ORDER BY Year;

-- Check possible duplicate sensor observations
SELECT
    Sensor_ID,
    Date_Time,
    COUNT(*) AS occurrences
FROM pedestrian.main.pedestrian_counts
GROUP BY Sensor_ID, Date_Time
HAVING COUNT(*) > 1
ORDER BY occurrences DESC;

SELECT
    Year,
    COUNT(*) AS number_of_records
FROM pedestrian.main.pedestrian_counts
GROUP BY Year
ORDER BY Year;


SELECT
    Day,
    COUNT(*) AS number_of_records
FROM pedestrian.main.pedestrian_counts
GROUP BY Day
ORDER BY Day;


SELECT COUNT(*) AS duplicate_groups
FROM (
    SELECT
        Sensor_ID,
        Date_Time
    FROM pedestrian.main.pedestrian_counts
    GROUP BY Sensor_ID, Date_Time
    HAVING COUNT(*) > 1
) AS duplicates;


SELECT
    SUM(occurrences - 1) AS extra_duplicate_rows
FROM (
    SELECT
        Sensor_ID,
        Date_Time,
        COUNT(*) AS occurrences
    FROM pedestrian.main.pedestrian_counts
    GROUP BY Sensor_ID, Date_Time
    HAVING COUNT(*) > 1
) AS duplicates;