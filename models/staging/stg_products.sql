SELECT 
    product_id,
    supplier_id,
    sku,
    category,
    unit_cost,
    reorder_point
    FROM {{source('bronze','products')}}