SELECT
    warehouse_id,
    warehouse_name,
    region,
    capacity_units
FROM {{ ref('stg_warehouses') }}