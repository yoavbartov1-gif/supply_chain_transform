with source as (
    select * from {{ source('warehouse', 'raw_supply_chain') }}
),

renamed as (
    select
        -- Identifiers & Keys
        cast("Order Id" as bigint) as order_id,
        cast("Order Item Id" as bigint) as order_item_id,
        cast("Customer Id" as bigint) as customer_id,
        cast("Product Card Id" as bigint) as product_card_id,
        cast("Department Id" as bigint) as department_id,
        
        -- Dates (Parsed from VARCHAR)
        try_strptime("order date (DateOrders)", '%m/%d/%Y %H:%M') as ordered_at,
        try_strptime("shipping date (DateOrders)", '%m/%d/%Y %H:%M') as shipped_at,
        
        -- Dimensions & Status
        "Type" as transaction_type,
        "Shipping Mode" as shipping_mode,
        "Delivery Status" as delivery_status,
        "Late_delivery_risk" as late_delivery_risk,
        "Order Status" as order_status,
        "Market" as market,
        "Order Region" as order_region,
        "Order Country" as order_country,
        "Order City" as order_city,
        "Category Name" as category_name,
        "Product Name" as product_name,
        
        -- Metrics & Financials
        cast("Sales" as double) as sales_amount,
        cast("Order Item Total" as double) as order_item_total,
        cast("Order Item Quantity" as bigint) as order_item_quantity,
        cast("Order Item Product Price" as double) as product_price,
        cast("Benefit per order" as double) as benefit_per_order,
        cast("Order Item Profit Ratio" as double) as profit_ratio

    from source
)

select * from renamed
