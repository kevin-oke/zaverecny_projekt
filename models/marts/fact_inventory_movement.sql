WITH inventory_movements AS (
    SELECT
        movement_id,
        product_id,
        warehouse_id,
        movement_at,
        movement_type,
        quantity_change,
        purchase_order_line_id,
        transfer_id
    FROM {{ ref('stg_inventory_movements') }}
),

purchase_order_lines AS (
    SELECT
        purchase_order_line_id,
        purchase_order_id,
        product_id,
        unit_cost
    FROM {{ ref('stg_purchase_ol') }}
),

purchase_orders AS (
    SELECT
        purchase_order_id,
        supplier_id
    FROM {{ ref('stg_purchase_orders') }}
)

SELECT
    m.movement_id,
    dates.date_id,
    m.product_id,
    m.warehouse_id,
    m.movement_at,
    m.movement_type,
    m.quantity_change,
    m.purchase_order_line_id,
    m.transfer_id,
    ol.purchase_order_id,
    ol.unit_cost,
    orders.supplier_id,

    ROW_NUMBER() OVER (
        PARTITION BY m.product_id, m.warehouse_id
        ORDER BY m.movement_at, m.movement_id
    ) AS movement_sequence,

    LAG(m.quantity_change) OVER (
        PARTITION BY m.product_id, m.warehouse_id
        ORDER BY m.movement_at, m.movement_id
    ) AS previous_quantity_change

FROM inventory_movements AS m

LEFT JOIN purchase_order_lines AS ol
    ON m.purchase_order_line_id = ol.purchase_order_line_id

LEFT JOIN purchase_orders AS orders
    ON ol.purchase_order_id = orders.purchase_order_id

LEFT JOIN {{ ref('dim_date') }} AS dates
    ON m.movement_at = dates.full_date