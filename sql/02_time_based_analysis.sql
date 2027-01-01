-- ============================================================
-- India Air Quality Analysis | Time-Based Analysis
-- Questions: Q6-Q11
-- Tables: city_day, city_hour
-- ============================================================

-- Q6: Average AQI by calendar month across all years
-- Business objective: Compare typical AQI levels across the months of a year.
-- Note: This groups January observations from all years together, and so on.
-- Concepts: TO_CHAR(), EXTRACT(), AVG(), GROUP BY
SELECT
    TO_CHAR(date, 'FMMonth') AS month_name,
    ROUND(AVG(aqi)::numeric, 2) AS avg_aqi
FROM city_day
WHERE aqi IS NOT NULL
GROUP BY EXTRACT(MONTH FROM date), TO_CHAR(date, 'FMMonth')
ORDER BY EXTRACT(MONTH FROM date);

-- Q7: Average PM2.5 and PM10 by city
-- Business objective: Compare particulate matter levels across cities.
-- Concepts: AVG(), GROUP BY, ORDER BY
SELECT
    city,
    ROUND(AVG(pm2_5)::numeric, 2) AS avg_pm2_5,
    ROUND(AVG(pm10)::numeric, 2) AS avg_pm10
FROM city_day
GROUP BY city
ORDER BY avg_pm2_5 DESC;

-- Q8: Average AQI by season
-- Business objective: Explore seasonal differences in average AQI.
-- Concepts: CASE WHEN, EXTRACT(), AVG(), GROUP BY
SELECT
    CASE
        WHEN EXTRACT(MONTH FROM date) IN (12, 1, 2) THEN 'Winter'
        WHEN EXTRACT(MONTH FROM date) IN (3, 4, 5) THEN 'Summer'
        WHEN EXTRACT(MONTH FROM date) IN (6, 7, 8, 9) THEN 'Monsoon'
        WHEN EXTRACT(MONTH FROM date) IN (10, 11) THEN 'Post-monsoon'
    END AS season,
    ROUND(AVG(aqi)::numeric, 2) AS avg_aqi
FROM city_day
GROUP BY season
ORDER BY avg_aqi DESC;

-- Q9: Top 10 cities by percentage of Poor and Very Poor AQI observations
-- Business objective: Identify cities with a high share of Poor/Very Poor AQI records.
-- Concepts: COUNT() FILTER, percentage calculation, GROUP BY
SELECT
    city,
    COUNT(*) AS total_categorized_records,
    COUNT(*) FILTER (WHERE aqi_bucket = 'Poor') AS poor_days,
    COUNT(*) FILTER (WHERE aqi_bucket = 'Very Poor') AS very_poor_days,
    ROUND(
        (
            COUNT(*) FILTER (WHERE aqi_bucket IN ('Poor', 'Very Poor'))
            * 100.0 / COUNT(*)
        )::numeric,
        2
    ) AS poor_day_percentage
FROM city_day
WHERE aqi_bucket IS NOT NULL
GROUP BY city
ORDER BY poor_day_percentage DESC
LIMIT 10;

-- Q10: Average AQI by hour of the day
-- Business objective: Identify hours associated with higher average AQI.
-- Concepts: EXTRACT(), AVG(), GROUP BY
SELECT
    EXTRACT(HOUR FROM datetime) AS hour_of_day,
    ROUND(AVG(aqi)::numeric, 2) AS avg_aqi
FROM city_hour
WHERE aqi IS NOT NULL
GROUP BY hour_of_day
ORDER BY avg_aqi DESC;

-- Q11: Average AQI by city and time of day
-- Business objective: Compare AQI across morning, afternoon, evening and night.
-- Concepts: CASE WHEN, EXTRACT(), AVG(), GROUP BY
SELECT
    city,
    CASE
        WHEN EXTRACT(HOUR FROM datetime) IN (5, 6, 7, 8, 9, 10, 11) THEN 'Morning'
        WHEN EXTRACT(HOUR FROM datetime) IN (12, 13, 14, 15, 16) THEN 'Afternoon'
        WHEN EXTRACT(HOUR FROM datetime) IN (17, 18, 19) THEN 'Evening'
        ELSE 'Night'
    END AS time_of_day,
    ROUND(AVG(aqi)::numeric, 2) AS avg_aqi
FROM city_hour
WHERE aqi IS NOT NULL
GROUP BY city, time_of_day
ORDER BY avg_aqi DESC;
