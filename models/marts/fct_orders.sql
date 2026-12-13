with staging as (
    select * from {{ ref('stg_dataco__supply_chain') }}
)

select
    order_item_id as order_item_key,
    order_id,
    customer_id as customer_key,
    product_card_id as product_key,
    
    -- Dates & Status
    ordered_at,
    shipped_at,
    transaction_type,
    shipping_mode,
    delivery_status,
    late_delivery_risk,
    order_status,
    
    -- Metrics & Financials
    sales_amount,
    order_item_total,
    order_item_quantity,
    product_price,
    benefit_per_order,
    profit_ratio

from staging
