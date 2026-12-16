select
    order_item_key,
    order_id,
    ordered_at,
    shipped_at
from {{ ref('fct_orders') }}
where shipped_at < ordered_at
