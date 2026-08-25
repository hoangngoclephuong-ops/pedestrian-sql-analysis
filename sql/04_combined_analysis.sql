--COMBINED ANALYSIS
-- Question:
-- How did weekend and weekday pedestrian traffic change between 2019 and 2022?

-- Combine weekend and weekday performance

WITH weekend AS (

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
),

weekday AS (

    SELECT
        Sensor_Name,

        AVG(CASE
            WHEN Year = 2019 THEN Hourly_Counts
        END) AS weekday_2019,

        AVG(CASE
            WHEN Year = 2022 THEN Hourly_Counts
        END) AS weekday_2022

    FROM pedestrian.main.pedestrian_counts

    WHERE Year IN (2019, 2022)
      AND Day NOT IN ('Saturday', 'Sunday')

    GROUP BY Sensor_Name
)

SELECT
    w.Sensor_Name,

    ROUND(w.weekend_2019, 2) AS weekend_2019,
    ROUND(w.weekend_2022, 2) AS weekend_2022,

    ROUND(
        ((w.weekend_2022 - w.weekend_2019)
        / w.weekend_2019) * 100,
        2
    ) AS weekend_change_percent,

    ROUND(d.weekday_2019, 2) AS weekday_2019,
    ROUND(d.weekday_2022, 2) AS weekday_2022,

    ROUND(
        ((d.weekday_2022 - d.weekday_2019)
        / d.weekday_2019) * 100,
        2
    ) AS weekday_change_percent

FROM weekend w

JOIN weekday d
    ON w.Sensor_Name = d.Sensor_Name

WHERE w.weekend_2019 IS NOT NULL
  AND w.weekend_2022 IS NOT NULL
  AND d.weekday_2019 IS NOT NULL
  AND d.weekday_2022 IS NOT NULL

ORDER BY weekend_change_percent DESC;


-- Classify each location by weekend and weekday recovery pattern

WITH weekend AS (

    SELECT
        Sensor_Name,

        AVG(CASE WHEN Year = 2019 THEN Hourly_Counts END) AS weekend_2019,
        AVG(CASE WHEN Year = 2022 THEN Hourly_Counts END) AS weekend_2022

    FROM pedestrian.main.pedestrian_counts
    WHERE Year IN (2019, 2022)
      AND Day IN ('Saturday', 'Sunday')
    GROUP BY Sensor_Name
),

weekday AS (

    SELECT
        Sensor_Name,

        AVG(CASE WHEN Year = 2019 THEN Hourly_Counts END) AS weekday_2019,
        AVG(CASE WHEN Year = 2022 THEN Hourly_Counts END) AS weekday_2022

    FROM pedestrian.main.pedestrian_counts
    WHERE Year IN (2019, 2022)
      AND Day NOT IN ('Saturday', 'Sunday')
    GROUP BY Sensor_Name
),

combined AS (

    SELECT
        w.Sensor_Name,

        ((w.weekend_2022 - w.weekend_2019)
        / w.weekend_2019) * 100 AS weekend_change_percent,

        ((d.weekday_2022 - d.weekday_2019)
        / d.weekday_2019) * 100 AS weekday_change_percent

    FROM weekend w
    JOIN weekday d
        ON w.Sensor_Name = d.Sensor_Name

    WHERE w.weekend_2019 IS NOT NULL
      AND w.weekend_2022 IS NOT NULL
      AND d.weekday_2019 IS NOT NULL
      AND d.weekday_2022 IS NOT NULL
)

SELECT
    Sensor_Name,

    ROUND(weekend_change_percent, 2) AS weekend_change_percent,
    ROUND(weekday_change_percent, 2) AS weekday_change_percent,

    CASE
        WHEN weekend_change_percent >= 0
         AND weekday_change_percent >= 0
            THEN 'Growth overall'

        WHEN weekend_change_percent >= 0
         AND weekday_change_percent < 0
            THEN 'Weekend-led recovery'

        WHEN weekend_change_percent < 0
         AND weekday_change_percent >= 0
            THEN 'Weekday-led recovery'

        ELSE 'Still below baseline'
    END AS location_profile

FROM combined

ORDER BY weekend_change_percent DESC;