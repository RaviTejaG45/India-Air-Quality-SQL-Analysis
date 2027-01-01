# India Air Quality Analysis Using PostgreSQL

## Project Overview

This project focuses on analyzing air quality across Indian cities and monitoring stations using PostgreSQL.

The objective is to identify pollution patterns, compare air quality across locations, analyze AQI trends, and understand the distribution of unhealthy air-quality observations.

## Dataset

**Dataset:** Air Quality Data in India  
**Source:** Kaggle – Rohan Rao

The dataset contains five tables with approximately 3.43 million records.

| Table | Records | Description |
|---|---:|---|
| city_day | 29,531 | Daily city-level air quality |
| city_hour | 707,875 | Hourly city-level air quality |
| station_day | 108,035 | Daily station-level air quality |
| station_hour | 2,589,083 | Hourly station-level air quality |
| stations | 230 | Monitoring station information |

## Tools & Technologies

- PostgreSQL
- pgAdmin 4
- SQL
- GitHub

## Database Structure

- `city_day` – Daily air quality measurements by city.
- `city_hour` – Hourly air quality measurements by city.
- `station_day` – Daily air quality measurements by monitoring station.
- `station_hour` – Hourly air quality measurements by monitoring station.
- `stations` – Monitoring station details, including station name, city, state and status.

Station-level tables are connected to the `stations` table using `station_id`.

## SQL Analysis

1. City-level AQI analysis.
2. Average pollutant concentration analysis.
3. Yearly, monthly and seasonal AQI trends.
4. Unhealthy AQI days across cities.
5. Hourly and time-of-day pollution patterns.
6. State-level air quality comparisons.
7. Monitoring station performance analysis.
8. Daily and hourly AQI comparisons.
9. Month-over-month AQI trends.
10. Identification of continuously worsening AQI trends.
11. State ranking based on unhealthy AQI observations.

## SQL Concepts Used

- Aggregate Functions: COUNT(), AVG(), ROUND()
- Filtering: WHERE, HAVING, FILTER
- Grouping: GROUP BY
- Joins: INNER JOIN
- CTEs: WITH
- Window Functions: LAG(), AVG() OVER()
- Ranking: DENSE_RANK()
- Conditional Logic: CASE WHEN
- Date Functions: EXTRACT(), DATE_TRUNC()
- Set Operations: UNION ALL
- NULL handling and percentage calculations

## Repository Structure

```text
India-Air-Quality-SQL-Analysis/
│
├── README.md
│
└── sql/
    ├── 00_create_tables.sql
    ├── 01_city_level_analysis.sql
    ├── 02_time_based_analysis.sql
    ├── 03_station_level_analysis.sql
    └── 04_advanced_analysis.sql

## Objective

To use SQL-based analysis to explore Indian air quality data, identify pollution trends, and generate meaningful insights from city-level and station-level measurements.
