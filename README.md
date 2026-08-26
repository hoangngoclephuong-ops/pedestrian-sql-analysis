# Melbourne Pedestrian Traffic Analysis

## Project Overview

This project analyses Melbourne pedestrian sensor data to understand how
pedestrian activity changed between 2019 and 2022, with a particular
focus on the difference between weekend and weekday recovery after 2020.

The analysis was completed using **SQL and DuckDB**.

## Business Question

> Which Melbourne locations became better or worse places to trade at
> weekends, and did any recover their weekday trade after 2020?

Pedestrian traffic is used as a proxy for potential customer activity.
Higher pedestrian counts do not necessarily mean higher sales or
profitability, but they can indicate changes in activity around a
location.

## Dataset

The project uses Melbourne pedestrian counting system data containing
hourly pedestrian observations from sensors across Melbourne.

Key fields used: - `Sensor_ID` - `Sensor_Name` - `Year` - `Month` -
`Mdate` - `Day` - `Time` - `Hourly_Counts`

The raw dataset covers observations from 2009 to 2022. Raw CSV and
DuckDB database files are excluded from GitHub using `.gitignore`.

## Data Validation

Before the main analysis, the dataset was explored for record counts,
unique IDs, available years, sensor coverage, date/time structure, and
repeated observations.

The `ID` field was used to check record uniqueness. Repeated sensor-time
combinations were not automatically treated as duplicates because they
could have unique IDs and different pedestrian counts.

## Analysis Approach

### 1. Weekend Traffic

Weekend traffic was defined as:

``` sql
Day IN ('Saturday', 'Sunday')
```

Average hourly pedestrian traffic for each sensor was compared between
2019 and 2022.

### 2. Weekday Traffic

Weekday traffic was defined as:

``` sql
Day NOT IN ('Saturday', 'Sunday')
```

Average weekday pedestrian counts were calculated for 2019--2022. The
2019 level was treated as the pre-2020 baseline. A location was
considered fully recovered when 2022 weekday traffic was equal to or
greater than 2019.

### 3. Location Classification

  Weekend change   Weekday change   Location profile
  ---------------- ---------------- ----------------------
  \>= 0%           \>= 0%           Growth overall
  \>= 0%           \< 0%            Weekend-led recovery
  \< 0%            \>= 0%           Weekday-led recovery
  \< 0%            \< 0%            Still below baseline

## Key Findings

### Strongest Overall Growth

-   **Waterfront City:** weekend **+128.35%**, weekday **+58.59%**
-   **Swanston St - RMIT Building 80:** weekend **+72.72%**, weekday
    **+51.99%**
-   **La Trobe St (North):** weekend **+19.42%**, weekday **0.00%**

### Weekend-Led Recovery

  Location                                   Weekend change   Weekday change
  ---------------------------------------- ---------------- ----------------
  Southbank                                         +22.26%          -15.20%
  Lincoln-Swanston (West)                           +20.78%          -28.11%
  Melbourne Convention Exhibition Centre            +16.67%          -14.45%
  Webb Bridge                                       +13.13%          -35.12%
  Victoria Point                                     +3.63%          -73.46%
  New Quay                                           +3.36%          -18.60%

### Weekday Recovery

Only three comparable locations reached or exceeded their 2019 weekday
level by 2022:

-   Waterfront City: **+58.59%**
-   Swanston St - RMIT Building 80: **+51.99%**
-   La Trobe St (North): **0.00%**

### Still Below the 2019 Baseline

  Location                       Weekend change   Weekday change
  ---------------------------- ---------------- ----------------
  Melbourne Central                     -11.73%          -27.76%
  Princes Bridge                        -17.73%          -37.08%
  Bourke Street Mall (North)            -31.51%          -47.56%
  Bourke Street Mall (South)            -32.41%          -49.68%
  Bourke St Bridge                      -33.72%          -71.57%
  Birrarung Marr                        -54.89%          -41.50%

## Business Interpretation

Melbourne's pedestrian recovery was geographically uneven. Some
locations experienced strong weekend growth despite weaker weekday
activity, suggesting a shift toward weekend-oriented pedestrian
activity.

Many traditional CBD locations remained below their 2019 pedestrian
levels in 2022, particularly during weekdays. This suggests post-2020
recovery should be evaluated by both **location and day of week**,
rather than overall city traffic alone.

## Key Findings

### 1. Weekend and weekday recovery differed across Melbourne

<img width="885" height="529" alt="Screenshot 2026-08-26 at 19 21 02" src="https://github.com/user-attachments/assets/5d971309-a743-402b-9e2b-9cf8198224c6" />



Most locations remained below their 2019 baseline by 2022. However,
several locations showed weekend-led recovery, while Waterfront City and
Swanston St - RMIT Building 80 grew on both weekends and weekdays.

### 2. Waterfront City followed a different recovery path from the CBD

<img width="471" height="266" alt="Screenshot 2026-08-26 at 19 19 14" src="https://github.com/user-attachments/assets/34c0db95-1ec2-4551-8916-8c8ce18eb3b1" />



Town Hall (West) experienced a major decline in 2020 and remained below
its pre-pandemic pedestrian traffic level in 2022. Waterfront City,
although operating at a much lower absolute volume, showed strong
recovery by 2022.

### 3. Waterfront City's daily traffic pattern also changed

<img width="673" height="297" alt="Screenshot 2026-08-26 at 19 20 20" src="https://github.com/user-attachments/assets/4bce8825-ebec-4f80-b8d6-00634eea9d7d" />


The hourly distribution changed between 2019 and 2022. The 2019 profile
contained sharper peaks, including a strong evening peak around 20:00,
while 2022 showed a broader afternoon and early-evening pattern.

## Limitations

Pedestrian traffic is not the same as retail sales or profitability.

Potential limitations include: - sensor installation and removal -
sensor renaming or relocation - differences in sensor coverage over
time - public events - construction and road changes - changes in
working patterns after 2020 - seasonal effects

The final comparison includes only locations with observations in both
2019 and 2022 under the same `Sensor_Name`.

## Tools

-   SQL
-   DuckDB
-   Visual Studio Code
-   Git
-   GitHub

## Project Structure

``` text
Data project/
├── charts/
│   ├── weekend_weekday_change.png
│   ├── annual_trend.png
│   └── hourly_profile.png
├── data/
├── sql/
├── README.md
└── pedestrian.duckdb
```

## Main Conclusion

Melbourne's pedestrian recovery by 2022 was not uniform. A small number
of locations exceeded their 2019 pedestrian levels across both weekends
and weekdays, while several locations demonstrated a clear **weekend-led
recovery**.

Most analysed locations remained below their 2019 baseline, particularly
for weekday pedestrian activity. The pattern depended strongly on
**where people were going and whether they were travelling on weekdays
or weekends**.
