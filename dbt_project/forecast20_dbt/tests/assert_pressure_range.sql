select *
from {{ ref('fct_weather_observation') }}
where pressure_hpa < 850
   or pressure_hpa > 1100