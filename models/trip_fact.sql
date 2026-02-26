{{
    config(
        materialized='table'
    )
}}

with cte_trip as (

select 
    RIDE_ID,
    RIDEABLE_TYPE,
    cast(cast(STARTED_AT as timestamp) as date) as trip_date,
    START_STATION_ID,
    cast(cast(ended_at as timestamp) as date) as end_trip_date,
    END_STATION_ID,
    MEMBER_CASUAL,
    datediff(minute,cast(started_at as timestamp),cast(ended_at as timestamp)) as trip_duration_in_minutes


from {{ source('demo_schema', 'bike') }}

)

select 

    *
from cte_trip