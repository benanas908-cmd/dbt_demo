select 
    *
from {{ ref('trip_fact') }} as t
LEFT JOIN {{ ref('daily_weather') }} as d 
ON t.TRIP_DATE =d.date