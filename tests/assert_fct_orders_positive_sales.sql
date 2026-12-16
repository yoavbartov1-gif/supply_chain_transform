select
    order_item_key,
    order_id,
    sales_amount,
    order_item_quantity
from {{ ref('fct_orders') }}
where sales_amount <= 0
   or order_item_quantity <= 0
