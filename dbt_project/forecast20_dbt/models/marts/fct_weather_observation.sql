with infoclimat as (
    select
        source_name,
        station_code_source,
        observed_at_utc,
        temperature_c,
        humidity_pct,
        pressure_hpa,
        wind_speed_kmh,
        wind_gust_kmh,
        wind_direction_deg,
        precip_mm,
        dew_point_c,
        cast(null as numeric) as solar_radiation_wm2,
        cast(null as numeric) as uv_index,
        loaded_at
    from {{ ref('stg_infoclimat_observations') }}
),

wu as (
    select
        source_name,
        station_code_source,
        observed_at_utc,
        temperature_c,
        humidity_pct,
        pressure_hpa,
        wind_speed_kmh,
        wind_gust_kmh,
        wind_direction_deg,
        precip_mm,
        cast(null as numeric) as dew_point_c,
        solar_radiation_wm2,
        uv_index,
        loaded_at
    from {{ ref('stg_weatherunderground_observations') }}
),

all_obs as (
    select * from infoclimat
    union all
    select * from wu
)

select
    row_number() over (
        order by ao.source_name, ao.station_code_source, ao.observed_at_utc
    ) as observation_id,
    ds.station_id,
    ao.source_name,
    ao.station_code_source,
    ao.observed_at_utc,
    ao.temperature_c,
    ao.humidity_pct,
    ao.pressure_hpa,
    ao.wind_speed_kmh,
    ao.wind_gust_kmh,
    ao.wind_direction_deg,
    ao.precip_mm,
    ao.dew_point_c,
    ao.solar_radiation_wm2,
    ao.uv_index,
    case
        when ao.temperature_c between -50 and 60
         and ao.humidity_pct between 0 and 100
         and ao.pressure_hpa between 850 and 1100
        then true
        else false
    end as is_valid,
    ao.loaded_at
from all_obs ao
left join {{ ref('dim_station') }} ds
    on ao.source_name = ds.source_name
   and ao.station_code_source = ds.station_code_source