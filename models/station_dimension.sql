
{{
    config(
        materialized='view'
    )
}}


with cte_station as (

    select 

           start_station_name ,
            cast (start_station_id as float) as start_station_id ,
            start_lat,
            start_lng,
            end_station_name ,
            cast(end_station_id as float) as end_station_id,
            end_lat,
            end_lng

    from {{ source('demo_schema', 'bike') }}



)


select 
    *
from cte_station