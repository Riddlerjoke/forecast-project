select *
from {{ ref('fct_weather_observation') }}
where temperature_c < -50
   or temperature_c > 60