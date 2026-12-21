WITH movement_type_totals AS (
    SELECT
        movement_type,
        COUNT(*) AS movement_count
    FROM {{ ref('fact_inventory_movement') }}
    GROUP BY movement_type
),

movement_type_percentages AS (
    SELECT
        movement_type,
        movement_count,
        ROUND(movement_count * 100.0 / SUM(movement_count) OVER (), 2) AS total_percent
    FROM movement_type_totals
)

SELECT
    movement_type,
    movement_count,
    total_percent
FROM movement_type_percentages