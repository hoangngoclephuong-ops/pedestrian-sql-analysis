
-- Classify each day as Weekend or Weekday

SELECT
    Day,
    CASE
        WHEN Day IN ('Saturday', 'Sunday') THEN 'Weekend'
        ELSE 'Weekday'
    END AS day_type,
    COUNT(*) AS observations
FROM pedestrian.main.pedestrian_counts
WHERE Year BETWEEN 2019 AND 2022
GROUP BY Day, day_type
ORDER BY Day;


-- Average weekend foot traffic by location and year

SELECT
    Year,
    Sensor_Name,
    AVG(Hourly_Counts) AS avg_weekend_traffic
FROM pedestrian.main.pedestrian_counts
WHERE Year BETWEEN 2019 AND 2022
  AND Day IN ('Saturday', 'Sunday')
GROUP BY
    Year,
    Sensor_Name
ORDER BY
    Sensor_Name,
    Year;


    -- Compare weekend traffic in 2019 vs 2022

SELECT
    Sensor_Name,

    AVG(CASE
        WHEN Year = 2019 THEN Hourly_Counts
    END) AS weekend_2019,

    AVG(CASE
        WHEN Year = 2022 THEN Hourly_Counts
    END) AS weekend_2022

FROM pedestrian.main.pedestrian_counts

WHERE Year IN (2019, 2022)
  AND Day IN ('Saturday', 'Sunday')

GROUP BY Sensor_Name

ORDER BY Sensor_Name;


--Calculate weekend traffic change from 2019 to 2022
-- Only compare locations that have observations in both years

WITH weekend_comparison AS (

    SELECT
        Sensor_Name,

        AVG(CASE
            WHEN Year = 2019 THEN Hourly_Counts
        END) AS weekend_2019,

        AVG(CASE
            WHEN Year = 2022 THEN Hourly_Counts
        END) AS weekend_2022

    FROM pedestrian.main.pedestrian_counts

    WHERE Year IN (2019, 2022)
      AND Day IN ('Saturday', 'Sunday')

    GROUP BY Sensor_Name
)

SELECT
    Sensor_Name,
    ROUND(weekend_2019, 2) AS weekend_2019,
    ROUND(weekend_2022, 2) AS weekend_2022,

    ROUND(
        ((weekend_2022 - weekend_2019) / weekend_2019) * 100,
        2
    ) AS change_percent

FROM weekend_comparison

WHERE weekend_2019 IS NOT NULL
  AND weekend_2022 IS NOT NULL

ORDER BY change_percent DESC;

-- Weekend traffic trend from 2019 to 2022

SELECT
    Sensor_Name,
    Year,
    ROUND(AVG(Hourly_Counts), 2) AS avg_weekend_traffic
FROM pedestrian.main.pedestrian_counts
WHERE Year BETWEEN 2019 AND 2022
  AND Day IN ('Saturday', 'Sunday')
GROUP BY
    Sensor_Name,
    Year
ORDER BY
   avg_weekend_traffic DESC;
   