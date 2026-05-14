select
    station_id,
    observed_at_utc,
    count(*) as nb_records
from {{ ref('fct_weather_observation') }}
group by station_id, observed_at_utc
having count(*) > 1