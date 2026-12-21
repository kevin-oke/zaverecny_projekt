WITH warehouse_movements AS (
    SELECT
        warehouse_id,
        COUNT(*) AS total_movements,
        SUM(ABS(quantity_change)) AS total_quantity_moved
    FROM {{ ref('fact_inventory_movement') }}
    GROUP BY warehouse_id
)

SELECT
    warehouses.warehouse_id,
    warehouses.warehouse_name,
    warehouses.region,
    movements.total_movements,
    movements.total_quantity_moved
FROM warehouse_movements AS movements
LEFT JOIN {{ ref('dim_warehouse') }} AS warehouses
    ON movements.warehouse_id = warehouses.warehouse_id