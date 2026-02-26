{{
    config(
        materialized='table'
    )
}}

with cte as (
    select 
        cast(started_at as timestamp) as started_at,
        cast(cast(started_at as timestamp) as date) as date_started_date,
        date_part(hours,cast(started_at as timestamp)) as hours_of_started_at,
        {{get_day('dayname(cast(cast(started_at as timestamp) as date)) ')}} as day_name,

        date_part(month,cast(started_at as timestamp)) as month_started_at,

      {{saison('date_part(month,cast(started_at as timestamp)) ')}} as saison 


    from {{source('demo_schema','bike')}}


)


select 
    *
from cte 