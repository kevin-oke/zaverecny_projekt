SELECT 
    movement_id,
    product_id,
    warehouse_id,
    movement_at,
    movement_type,
    quantity_change,
    purchase_order_line_id AS order_line_id,
    transfer_id
    FROM {{source('bronze','inventory_movements')}}