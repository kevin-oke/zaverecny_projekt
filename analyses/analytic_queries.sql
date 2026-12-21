SELECT
    movement_month,
    total_movements
FROM bronze_reporting.rpt_monthly_movements
ORDER BY movement_month;

SELECT
    movement_type,
    movement_count,
    total_percent
FROM bronze_reporting.rpt_movement_type_share
ORDER BY total_percent DESC;

SELECT
    product_id,
    sku,
    category,
    units_sold,
    order_count
FROM bronze_reporting.rpt_top_products
ORDER BY units_sold DESC
LIMIT 10;

SELECT
    warehouse_id,
    warehouse_name,
    region,
    total_movements,
    total_quantity_moved
FROM bronze_reporting.rpt_warehouse_activity
ORDER BY total_movements DESC;

SELECT
    supplier_id,
    supplier_name,
    country_code,
    reliability_score,
    avg_delivery_days
FROM bronze_reporting.rpt_supplier_performance
ORDER BY reliability_score DESC;