WITH monthly_movements AS (
    SELECT
        DATE_TRUNC('month', movement_at)::DATE AS movement_month,
        COUNT(*) AS total_movements,
        SUM(quantity_change) AS net_quantity_change
    FROM {{ ref('fact_inventory_movement') }}
    GROUP BY DATE_TRUNC('month', movement_at)::DATE
)

SELECT
    movement_month,
    total_movements,
    net_quantity_change
FROM monthly_movements