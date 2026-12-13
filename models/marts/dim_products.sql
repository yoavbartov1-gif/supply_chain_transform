with staging as (
    select distinct
        product_card_id,
        category_name,
        product_name,
        product_price,
        department_id
    from {{ ref('stg_dataco__supply_chain') }}
    where product_card_id is not null
)

select
    product_card_id as product_key,
    product_card_id,
    product_name,
    category_name,
    department_id,
    product_price
from staging
