{% macro saison(month) %}

CASE 
    WHEN {{month}} in (12,1,2) then 'winter'
    WHEN {{month}} in (3,4,5) then 'spring'
    WHEN {{month}} in (6,7,8) then 'summer'
    else 'autumn'

END 

{% endmacro %}