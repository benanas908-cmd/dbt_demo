select 
    * 
from {{ source('demo_schema', 'bike') }}

limit 10
