select
    customer_id,
    initcap(customer_name) as customer_name,
    upper(city)            as city,
    plan_type,
    load_ts
from {{ source('raw', 'customer') }}
