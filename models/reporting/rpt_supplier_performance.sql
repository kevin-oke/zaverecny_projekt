WITH supplier_orders AS (
    SELECT
        supplier_id,
        COUNT(*) AS order_count,
        AVG(
            CASE
                WHEN received_at IS NOT NULL
                THEN received_at - ordered_at
            END
        ) AS avg_delivery_days
    FROM {{ ref('stg_purchase_orders') }}
    GROUP BY supplier_id
)

SELECT
    suppliers.supplier_id,
    suppliers.supplier_name,
    suppliers.country_code,
    suppliers.reliability_score,
    orders.order_count,
    ROUND(orders.avg_delivery_days, 2) AS avg_delivery_days
FROM {{ ref('dim_supplier') }} AS suppliers
LEFT JOIN supplier_orders AS orders
    ON suppliers.supplier_id = orders.supplier_id