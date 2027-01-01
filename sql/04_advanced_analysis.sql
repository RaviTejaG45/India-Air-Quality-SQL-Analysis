-- ============================================================
-- India Air Quality Analysis | Advanced SQL Analysis
-- Questions: Q16-Q20
-- ============================================================

-- Q16: Rank monitoring stations within each state using daily and hourly AQI averages
-- Business objective: Compare station performance within each state using an
-- equal-weight average of each station's daily and hourly AQI averages.
-- Tables: station_day, station_hour, stations
-- Concepts: CTEs, JOINs, AVG(), DENSE_RANK()
WITH daily_aqi AS (
    SELECT
        station_id,
        ROUND(AVG(aqi)::numeric, 2) AS avg_aqi
    FROM station_day
    GROUP BY station_id
),
hourly_aqi AS (
    SELECT
        station_id,
        ROUND(AVG(aqi)::numeric, 2) AS avg_aqi
    FROM station_hour
    GROUP BY station_id
),
combined_aqi AS (
    SELECT
        s.state,
        s.station_id,
        s.station_name,
        (dq.avg_aqi + hq.avg_aqi) / 2.0 AS combined_avg
    FROM daily_aqi AS dq
    JOIN hourly_aqi AS hq
        ON dq.station_id = hq.station_id
    JOIN stations AS s
        ON s.station_id = dq.station_id
),
ranked_stations AS (
    SELECT
        *,
        DENSE_RANK() OVER (
            PARTITION BY state
            ORDER BY combined_avg DESC
        ) AS station_rank
    FROM combined_aqi
)
SELECT *
FROM ranked_stations
ORDER BY state, station_rank;

-- Q17: Month-over-month AQI change by city
-- Business objective: Track whether city-level AQI is improving or worsening
-- compared with the previous available monthly observation.
-- Table: city_day
-- Concepts: DATE_TRUNC(), CTE, LAG(), window functions
WITH monthly_avg_aqi AS (
    SELECT
        city,
        DATE_TRUNC('month', date) AS month,
        ROUND(AVG(aqi)::numeric, 2) AS avg_aqi
    FROM city_day
    GROUP BY city, DATE_TRUNC('month', date)
)
SELECT
    city,
    month,
    avg_aqi,
    LAG(avg_aqi) OVER (
        PARTITION BY city
        ORDER BY month
    ) AS previous_month_aqi,
    ROUND(
        (
            avg_aqi - LAG(avg_aqi) OVER (
                PARTITION BY city
                ORDER BY month
            )
        )::numeric,
        2
    ) AS aqi_change
FROM monthly_avg_aqi
ORDER BY city, month;

-- Q18: Stations with average AQI above their state average
-- Business objective: Identify stations performing worse than the average
-- of station-level averages within their state.
-- Tables: station_day, stations
-- Concepts: CTEs, JOIN, AVG(), window AVG() OVER (PARTITION BY)
WITH avg_station_aqi AS (
    SELECT
        sd.station_id,
        s.station_name,
        s.state,
        ROUND(AVG(sd.aqi)::numeric, 2) AS avg_aqi
    FROM station_day AS sd
    JOIN stations AS s
        ON sd.station_id = s.station_id
    GROUP BY sd.station_id, s.station_name, s.state
),
state_avg_aqi AS (
    SELECT
        *,
        AVG(avg_aqi) OVER (PARTITION BY state) AS state_avg_aqi
    FROM avg_station_aqi
)
SELECT *
FROM state_avg_aqi
WHERE avg_aqi > state_avg_aqi
ORDER BY state, avg_aqi DESC;

-- Q19: Cities with three consecutive increasing monthly AQI observations
-- Business objective: Identify cities where AQI has increased across three
-- consecutive available monthly observations.
-- Table: city_day
-- Concepts: CTEs, DATE_TRUNC(), LAG(), window functions
WITH monthly_avg_aqi AS (
    SELECT
        city,
        DATE_TRUNC('month', date) AS month,
        ROUND(AVG(aqi)::numeric, 2) AS avg_aqi
    FROM city_day
    GROUP BY city, DATE_TRUNC('month', date)
),
aqi_trends AS (
    SELECT
        *,
        LAG(avg_aqi, 1) OVER (
            PARTITION BY city
            ORDER BY month
        ) AS previous_month_aqi,
        LAG(avg_aqi, 2) OVER (
            PARTITION BY city
            ORDER BY month
        ) AS two_months_ago_aqi
    FROM monthly_avg_aqi
)
SELECT
    city,
    month,
    two_months_ago_aqi,
    previous_month_aqi,
    avg_aqi
FROM aqi_trends
WHERE avg_aqi > previous_month_aqi
  AND previous_month_aqi > two_months_ago_aqi
ORDER BY city, month;

-- Q20: Rank states by percentage of unhealthy station-day AQI observations
-- Business objective: Compare states by the share of categorized observations
-- that fall into Poor, Very Poor or Severe AQI categories.
-- Tables: stations, station_day
-- Concepts: JOIN, CTEs, COUNT() FILTER, percentage calculation, DENSE_RANK()
WITH state_counts AS (
    SELECT
        s.state,
        COUNT(*) FILTER (WHERE sd.aqi_bucket IS NOT NULL) AS total_days,
        COUNT(*) FILTER (WHERE sd.aqi_bucket = 'Poor') AS poor_days,
        COUNT(*) FILTER (WHERE sd.aqi_bucket = 'Very Poor') AS very_poor_days,
        COUNT(*) FILTER (WHERE sd.aqi_bucket = 'Severe') AS severe_days
    FROM stations AS s
    JOIN station_day AS sd
        ON s.station_id = sd.station_id
    GROUP BY s.state
),
state_percentages AS (
    SELECT
        *,
        poor_days + very_poor_days + severe_days AS unhealthy_days,
        ROUND(
            (
                (poor_days + very_poor_days + severe_days) * 100.0
                / NULLIF(total_days, 0)
            )::numeric,
            2
        ) AS unhealthy_percentage
    FROM state_counts
)
SELECT
    *,
    DENSE_RANK() OVER (
        ORDER BY unhealthy_percentage DESC
    ) AS state_rank
FROM state_percentages
ORDER BY state_rank, state;
