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

The project contains five tables:

- `city_day` – Daily air quality measurements by city.
- `city_hour` – Hourly air quality measurements by city.
- `station_day` – Daily air quality measurements by monitoring station.
- `station_hour` – Hourly air quality measurements by monitoring station.
- `stations` – Monitoring station details, including station name, city, state and status.

### Table Relationships

- `stations.station_id` connects with `station_day.station_id`.
- `stations.station_id` connects with `station_hour.station_id`.
- City-level tables contain city-based air quality measurements.

## SQL Analysis

The project covers the following business analysis areas:

1. Identifying cities with the highest and lowest average AQI.
2. Analyzing average pollutant concentrations.
3. Comparing yearly AQI averages.
4. Analyzing AQI distribution across categories.
5. Identifying monthly and seasonal AQI patterns.
6. Comparing PM2.5 and PM10 concentrations across cities.
7. Calculating unhealthy AQI day percentages by city.
8. Analyzing hourly AQI patterns.
9. Comparing air quality across different times of the day.
10. Identifying states with higher average AQI.
11. Finding highly polluted monitoring stations.
12. Comparing daily and hourly station AQI.
13. Analyzing monthly AQI changes by city.
14. Identifying stations performing worse than their state average.
15. Detecting cities with continuously worsening monthly AQI.
16. Ranking states by unhealthy AQI observations.

## SQL Concepts Used

- **Aggregate Functions:** `COUNT()`, `AVG()`, `ROUND()`, `MAX()`, `MIN()`
- **Filtering:** `WHERE`, `HAVING`, `FILTER`
- **Grouping and Sorting:** `GROUP BY`, `ORDER BY`
- **Joins:** `INNER JOIN`
- **Common Table Expressions:** `WITH`, multiple CTEs
- **Window Functions:** `LAG()`, `AVG() OVER()`
- **Ranking Functions:** `DENSE_RANK()`
- **Conditional Logic:** `CASE WHEN`
- **Date Functions:** `EXTRACT()`, `DATE_TRUNC()`
- **Set Operations:** `UNION ALL`
- **Data Handling:** NULL handling and percentage calculations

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
