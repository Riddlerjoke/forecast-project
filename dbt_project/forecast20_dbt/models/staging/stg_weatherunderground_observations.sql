select
    raw_id as source_record_id,
    source_name,
    station_code_source,
    station_name_source as station_name,
    observation_ts_source as observed_at_utc,
    cast(temperature as numeric) as temperature_c,
    cast(humidity as numeric) as humidity_pct,
    cast(pressure as numeric) as pressure_hpa,
    cast(wind_speed as numeric) as wind_speed_kmh,
    cast(wind_gust as numeric) as wind_gust_kmh,
    cast(wind_direction as numeric) as wind_direction_deg,
    cast(precipitation as numeric) as precip_mm,
    cast(solar_radiation as numeric) as solar_radiation_wm2,
    cast(uv_index as numeric) as uv_index,
    loaded_at
from raw.weatherunderground_observations