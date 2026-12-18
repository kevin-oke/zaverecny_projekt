SELECT 
    purchase_order_id,
    supplier_id,
    warehouse_id,
    ordered_at,
    expected_at,
    received_at,
    status
    FROM {{source('bronze','purchase_orders')}}