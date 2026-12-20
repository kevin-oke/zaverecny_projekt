SELECT DISTINCT
    movement_type
FROM {{ ref('stg_inventory_movements') }}