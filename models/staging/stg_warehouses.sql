SELECT 
    warehouse_id,
    warehouse_name,
    region,
    capacity_units
    FROM {{source('bronze','warehouses')}}