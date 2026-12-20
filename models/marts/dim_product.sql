SELECT
    product_id,
    sku,
    category,
    reorder_point,
    unit_cost
FROM {{ ref('stg_products') }}