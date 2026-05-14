with stations as (

    select distinct
        source_name,
        station_code_source,
        station_name
    from {{ ref('stg_infoclimat_observations') }}

    union

    select distinct
        source_name,
        station_code_source,
        station_name
    from {{ ref('stg_weatherunderground_observations') }}

)

select
    row_number() over (order by source_name, station_code_source) as station_id,
    source_name,
    station_code_source,
    station_name
from stations