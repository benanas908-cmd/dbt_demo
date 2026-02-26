{% macro get_day(jour) %}


case
    when {{jour}} not in ('Sat','Sun') then 'weekend'
    else 'businessday'

end 



    
{% endmacro %}