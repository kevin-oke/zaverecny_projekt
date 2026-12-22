SELECT
    purchase_order_id,
    supplier_id,
    status,
    ordered_at,
    expected_at,
    received_at
FROM {{ ref('stg_purchase_orders') }}