with quality_base as (

    select
        source_name,
        station_code_source,

        count(*) as records_total,

        sum(case when is_valid then 1 else 0 end) as records_valid,

        sum(case when not is_valid then 1 else 0 end) as records_invalid,

        avg(
            extract(epoch from (loaded_at - observed_at_utc)) / 60.0
        ) as avg_latency_min,

        max(
            extract(epoch from (loaded_at - observed_at_utc)) / 60.0
        ) as max_latency_min

    from {{ ref('fct_weather_observation') }}

    group by source_name, station_code_source

)

select
    row_number() over (order by source_name, station_code_source) as quality_id,

    source_name,
    station_code_source,

    records_total,
    records_valid,
    records_invalid,

    case
        when records_total = 0 then 0
        else round((records_invalid::numeric / records_total::numeric) * 100, 2)
    end as error_rate_pct,

    round(avg_latency_min::numeric, 2) as avg_latency_min,
    round(max_latency_min::numeric, 2) as max_latency_min

from quality_base