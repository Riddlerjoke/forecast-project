CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS staging;
CREATE SCHEMA IF NOT EXISTS mart;

CREATE TABLE IF NOT EXISTS raw.infoclimat_observations (
    raw_id SERIAL PRIMARY KEY,
    source_name TEXT,
    station_code_source TEXT,
    station_name_source TEXT,
    observation_ts_source TIMESTAMP,
    temperature NUMERIC,
    humidity NUMERIC,
    pressure NUMERIC,
    wind_speed NUMERIC,
    wind_gust NUMERIC,
    wind_direction NUMERIC,
    precipitation NUMERIC,
    dew_point NUMERIC,
    extracted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    loaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS raw.weatherunderground_observations (
    raw_id SERIAL PRIMARY KEY,
    source_name TEXT,
    station_code_source TEXT,
    station_name_source TEXT,
    observation_ts_source TIMESTAMP,
    temperature NUMERIC,
    humidity NUMERIC,
    pressure NUMERIC,
    wind_speed NUMERIC,
    wind_gust NUMERIC,
    wind_direction NUMERIC,
    precipitation NUMERIC,
    solar_radiation NUMERIC,
    uv_index NUMERIC,
    extracted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    loaded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);