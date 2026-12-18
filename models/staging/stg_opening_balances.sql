SELECT 
    opening_balance_id,
    product_id,
    warehouse_id,
    balance_date,
    opening_units
    FROM {{source('bronze','opening_balances')}}