SELECT 
    purchase_order_line_id AS order_line_id,
    purchase_order_id,
    product_id,
    quantity_ordered,
    quantity_received,
    unit_cost
    FROM {{source('bronze','purchase_ol')}}