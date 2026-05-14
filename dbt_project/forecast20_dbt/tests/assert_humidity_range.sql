select *
from {{ ref('fct_weather_observation') }}
where humidity_pct < 0
   or humidity_pct > 100