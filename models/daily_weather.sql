
{{
    config(
        materialized='table'
    )
}}

with cte_weather as (

    select 
        humidity,
        pressure,
        temp,
        clouds,
        cast(time as date) as date,
        weather 

    from {{ source('demo_schema', 'WEATHER_TABLE') }}
    


),cte_group as(

select
   date,
   weather, 
  count(*) as nb_of_occurences_for_weather_type,
  round(avg(humidity),2),
  round(avg(pressure),2),
  round(avg(temp),2),
  round(avg(clouds),2),
  row_number() over (partition by date order by count(*) desc ) as ranking

from cte_weather
group by date,weather


)

select distinct 
    *
from cte_group
where ranking = 1
