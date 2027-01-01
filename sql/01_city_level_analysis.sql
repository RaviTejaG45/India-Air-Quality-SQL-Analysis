-- ============================================================
-- India Air Quality Analysis | City-Level Analysis
-- Questions: Q1-Q5
-- Main table: city_day
-- ============================================================

-- Q1: Top 10 cities by average AQI
-- Business objective: Identify cities with the highest average AQI.
-- Concepts: AVG(), GROUP BY, ORDER BY, LIMIT
SELECT
    city,
    ROUND(AVG(aqi)::numeric, 2) AS avg_aqi
FROM city_day
GROUP BY city
ORDER BY avg_aqi DESC
LIMIT 10;

-- Q2: 10 cities with the lowest average AQI
-- Business objective: Identify cities with the lowest average AQI.
-- Concepts: WHERE, AVG(), GROUP BY, ORDER BY, LIMIT
SELECT
    city,
    ROUND(AVG(aqi)::numeric, 2) AS avg_aqi
FROM city_day
WHERE aqi IS NOT NULL
GROUP BY city
ORDER BY avg_aqi ASC
LIMIT 10;

-- Q3: Average AQI by year
-- Business objective: Compare average AQI across years.
-- Concepts: EXTRACT(), AVG(), GROUP BY
SELECT
    EXTRACT(YEAR FROM date) AS year,
    ROUND(AVG(aqi)::numeric, 2) AS avg_aqi
FROM city_day
WHERE aqi IS NOT NULL
GROUP BY year
ORDER BY year;

-- Q4: Average concentration of each pollutant
-- Business objective: Compare average recorded concentrations across pollutants.
-- Concepts: AVG(), ROUND(), UNION ALL
SELECT 'PM2.5' AS pollutant, ROUND(AVG(pm2_5)::numeric, 2) AS avg_concentration FROM city_day
UNION ALL
SELECT 'PM10', ROUND(AVG(pm10)::numeric, 2) FROM city_day
UNION ALL
SELECT 'NO', ROUND(AVG(no)::numeric, 2) FROM city_day
UNION ALL
SELECT 'NO2', ROUND(AVG(no2)::numeric, 2) FROM city_day
UNION ALL
SELECT 'NOx', ROUND(AVG(nox)::numeric, 2) FROM city_day
UNION ALL
SELECT 'NH3', ROUND(AVG(nh3)::numeric, 2) FROM city_day
UNION ALL
SELECT 'CO', ROUND(AVG(co)::numeric, 2) FROM city_day
UNION ALL
SELECT 'SO2', ROUND(AVG(so2)::numeric, 2) FROM city_day
UNION ALL
SELECT 'O3', ROUND(AVG(o3)::numeric, 2) FROM city_day
UNION ALL
SELECT 'Benzene', ROUND(AVG(benzene)::numeric, 2) FROM city_day
UNION ALL
SELECT 'Toluene', ROUND(AVG(toluene)::numeric, 2) FROM city_day
UNION ALL
SELECT 'Xylene', ROUND(AVG(xylene)::numeric, 2) FROM city_day
ORDER BY avg_concentration DESC;

-- Q5: Number of records in each AQI category
-- Business objective: Understand the distribution of recorded AQI categories.
-- Concepts: COUNT(), GROUP BY, ORDER BY, NULL filtering
SELECT
    aqi_bucket,
    COUNT(*) AS records
FROM city_day
WHERE aqi_bucket IS NOT NULL
GROUP BY aqi_bucket
ORDER BY records DESC;
