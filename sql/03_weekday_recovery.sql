--WEEKDAY RECOVERY ANALYSIS
-- Question:
-- Did Melbourne locations recover their weekday
-- pedestrian traffic after 2020?



--Average weekday traffic by location and year

SELECT
    Sensor_Name,
    Year,
    ROUND(AVG(Hourly_Counts), 2) AS avg_weekday_traffic
FROM pedestrian.main.pedestrian_counts
WHERE Year BETWEEN 2019 AND 2022
  AND Day NOT IN ('Saturday', 'Sunday')
GROUP BY
    Sensor_Name,
    Year
ORDER BY
   avg_weekday_traffic DESC;

SELECT
    Sensor_Name,
    Year,
    ROUND(AVG(Hourly_Counts), 2) AS avg_weekday_traffic
FROM pedestrian.main.pedestrian_counts
WHERE Year BETWEEN 2019 AND 2022
  AND Day  IN ('Saturday', 'Sunday')
GROUP BY
    Sensor_Name,
    Year
ORDER BY
   avg_weekday_traffic DESC;


   --  Compare weekday traffic from 2019 to 2022

SELECT
    Sensor_Name,

    ROUND(AVG(CASE
        WHEN Year = 2019 THEN Hourly_Counts
    END), 2) AS weekday_2019,

    ROUND(AVG(CASE
        WHEN Year = 2020 THEN Hourly_Counts
    END), 2) AS weekday_2020,

    ROUND(AVG(CASE
        WHEN Year = 2021 THEN Hourly_Counts
    END), 2) AS weekday_2021,

    ROUND(AVG(CASE
        WHEN Year = 2022 THEN Hourly_Counts
    END), 2) AS weekday_2022

FROM pedestrian.main.pedestrian_counts

WHERE Year BETWEEN 2019 AND 2022
  AND Day NOT IN ('Saturday', 'Sunday')

GROUP BY Sensor_Name

ORDER BY Sensor_Name;



--  Classify weekday recovery by 2022

WITH weekday_comparison AS (

    SELECT
        Sensor_Name,

        AVG(CASE
            WHEN Year = 2019 THEN Hourly_Counts
        END) AS weekday_2019,

        AVG(CASE
            WHEN Year = 2020 THEN Hourly_Counts
        END) AS weekday_2020,

        AVG(CASE
            WHEN Year = 2021 THEN Hourly_Counts
        END) AS weekday_2021,

        AVG(CASE
            WHEN Year = 2022 THEN Hourly_Counts
        END) AS weekday_2022

    FROM pedestrian.main.pedestrian_counts

    WHERE Year BETWEEN 2019 AND 2022
      AND Day NOT IN ('Saturday', 'Sunday')

    GROUP BY Sensor_Name
)

SELECT
    Sensor_Name,
    ROUND(weekday_2019, 2) AS weekday_2019,
    ROUND(weekday_2020, 2) AS weekday_2020,
    ROUND(weekday_2021, 2) AS weekday_2021,
    ROUND(weekday_2022, 2) AS weekday_2022,

    CASE
        WHEN weekday_2022 >= weekday_2019
            THEN 'Recovered'
        ELSE 'Not Recovered'
    END AS recovery_status

FROM weekday_comparison

WHERE weekday_2019 IS NOT NULL
  AND weekday_2022 IS NOT NULL

ORDER BY Sensor_Name;


-- Measure weekday recovery relative to 2019

WITH weekday_comparison AS (

    SELECT
        Sensor_Name,

        AVG(CASE WHEN Year = 2019 THEN Hourly_Counts END)
            AS weekday_2019,

        AVG(CASE WHEN Year = 2020 THEN Hourly_Counts END)
            AS weekday_2020,

        AVG(CASE WHEN Year = 2021 THEN Hourly_Counts END)
            AS weekday_2021,

        AVG(CASE WHEN Year = 2022 THEN Hourly_Counts END)
            AS weekday_2022

    FROM pedestrian.main.pedestrian_counts

    WHERE Year BETWEEN 2019 AND 2022
      AND Day NOT IN ('Saturday', 'Sunday')

    GROUP BY Sensor_Name
)

SELECT
    Sensor_Name,

    ROUND(weekday_2019, 2) AS weekday_2019,
    ROUND(weekday_2020, 2) AS weekday_2020,
    ROUND(weekday_2021, 2) AS weekday_2021,
    ROUND(weekday_2022, 2) AS weekday_2022,

    ROUND(
        ((weekday_2022 - weekday_2019) / weekday_2019) * 100,
        2
    ) AS change_vs_2019_percent,

    CASE
        WHEN weekday_2022 >= weekday_2019
            THEN 'Recovered'
        ELSE 'Not Recovered'
    END AS recovery_status

FROM weekday_comparison

WHERE weekday_2019 IS NOT NULL
  AND weekday_2022 IS NOT NULL

ORDER BY change_vs_2019_percent DESC;