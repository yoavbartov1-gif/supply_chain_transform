with staging as (
    select distinct
        customer_id,
        first_value(market) over (partition by customer_id order by ordered_at) as market,
        first_value(order_region) over (partition by customer_id order by ordered_at) as order_region,
        first_value(order_country) over (partition by customer_id order by ordered_at) as order_country,
        first_value(order_city) over (partition by customer_id order by ordered_at) as order_city
    from {{ ref('stg_dataco__supply_chain') }}
    where customer_id is not null
)

select
    customer_id as customer_key,
    customer_id,
    market,
    order_region,
    order_country,
    order_city
from staging
