-- ============================================================
-- India Air Quality Analysis | Database Schema
-- Database: india_air_quality_analysis
-- Tool: PostgreSQL / pgAdmin 4
-- ============================================================

CREATE TABLE city_day (
    city VARCHAR(100),
    date DATE,
    pm2_5 DOUBLE PRECISION,
    pm10 DOUBLE PRECISION,
    no DOUBLE PRECISION,
    no2 DOUBLE PRECISION,
    nox DOUBLE PRECISION,
    nh3 DOUBLE PRECISION,
    co DOUBLE PRECISION,
    so2 DOUBLE PRECISION,
    o3 DOUBLE PRECISION,
    benzene DOUBLE PRECISION,
    toluene DOUBLE PRECISION,
    xylene DOUBLE PRECISION,
    aqi DOUBLE PRECISION,
    aqi_bucket VARCHAR(50)
);

CREATE TABLE city_hour (
    city VARCHAR(100),
    datetime TIMESTAMP,
    pm2_5 DOUBLE PRECISION,
    pm10 DOUBLE PRECISION,
    no DOUBLE PRECISION,
    no2 DOUBLE PRECISION,
    nox DOUBLE PRECISION,
    nh3 DOUBLE PRECISION,
    co DOUBLE PRECISION,
    so2 DOUBLE PRECISION,
    o3 DOUBLE PRECISION,
    benzene DOUBLE PRECISION,
    toluene DOUBLE PRECISION,
    xylene DOUBLE PRECISION,
    aqi DOUBLE PRECISION,
    aqi_bucket VARCHAR(50)
);

CREATE TABLE station_day (
    station_id VARCHAR(20),
    date DATE,
    pm2_5 DOUBLE PRECISION,
    pm10 DOUBLE PRECISION,
    no DOUBLE PRECISION,
    no2 DOUBLE PRECISION,
    nox DOUBLE PRECISION,
    nh3 DOUBLE PRECISION,
    co DOUBLE PRECISION,
    so2 DOUBLE PRECISION,
    o3 DOUBLE PRECISION,
    benzene DOUBLE PRECISION,
    toluene DOUBLE PRECISION,
    xylene DOUBLE PRECISION,
    aqi DOUBLE PRECISION,
    aqi_bucket VARCHAR(50)
);

CREATE TABLE station_hour (
    station_id VARCHAR(20),
    datetime TIMESTAMP,
    pm2_5 DOUBLE PRECISION,
    pm10 DOUBLE PRECISION,
    no DOUBLE PRECISION,
    no2 DOUBLE PRECISION,
    nox DOUBLE PRECISION,
    nh3 DOUBLE PRECISION,
    co DOUBLE PRECISION,
    so2 DOUBLE PRECISION,
    o3 DOUBLE PRECISION,
    benzene DOUBLE PRECISION,
    toluene DOUBLE PRECISION,
    xylene DOUBLE PRECISION,
    aqi DOUBLE PRECISION,
    aqi_bucket VARCHAR(50)
);

CREATE TABLE stations (
    station_id VARCHAR(20),
    station_name VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    status VARCHAR(50)
);
