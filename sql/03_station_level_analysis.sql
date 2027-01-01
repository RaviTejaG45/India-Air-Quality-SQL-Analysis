-- ============================================================
-- India Air Quality Analysis | Station-Level Analysis
-- Questions: Q12-Q15
-- Tables: stations, station_day, station_hour
-- ============================================================

-- Q12: Top 10 states by average station-level daily AQI
-- Business objective: Compare average daily AQI across states.
-- Concepts: INNER JOIN, AVG(), GROUP BY, ORDER BY, LIMIT
SELECT
    s.state,
    ROUND(AVG(sd.aqi)::numeric, 2) AS avg_aqi
FROM stations AS s
JOIN station_day AS sd
    ON s.station_id = sd.station_id
WHERE sd.aqi IS NOT NULL
GROUP BY s.state
ORDER BY avg_aqi DESC
LIMIT 10;

-- Q13: Top 10 monitoring stations by average daily AQI
-- Business objective: Identify stations with the highest average daily AQI.
-- Concepts: INNER JOIN, AVG(), GROUP BY, ORDER BY, LIMIT
SELECT
    s.station_name,
    s.city,
    s.state,
    ROUND(AVG(sd.aqi)::numeric, 2) AS avg_aqi
FROM stations AS s
JOIN station_day AS sd
    ON s.station_id = sd.station_id
WHERE sd.aqi IS NOT NULL
GROUP BY s.station_id, s.station_name, s.city, s.state
ORDER BY avg_aqi DESC
LIMIT 10;

-- Q14: Top 10 monitoring stations by average hourly AQI
-- Business objective: Identify stations with the highest average hourly AQI.
-- Concepts: INNER JOIN, AVG(), GROUP BY, ORDER BY, LIMIT
SELECT
    s.station_name,
    s.city,
    s.state,
    ROUND(AVG(sh.aqi)::numeric, 2) AS avg_aqi
FROM stations AS s
JOIN station_hour AS sh
    ON s.station_id = sh.station_id
WHERE sh.aqi IS NOT NULL
GROUP BY s.station_id, s.station_name, s.city, s.state
ORDER BY avg_aqi DESC
LIMIT 10;

-- Q15: Not included in the queries received so far.
-- Planned question: Identify the stations with the highest average AQI for each hour.
-- Add the completed query here when available.
