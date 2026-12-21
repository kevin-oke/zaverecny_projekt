WITH product_sales AS (
    SELECT
        product_id,
        SUM(ABS(quantity_change)) AS units_sold,
        COUNT(*) AS order_count
    FROM {{ ref('fact_inventory_movement') }}
    WHERE movement_type = 'sale'
    GROUP BY product_id
)

SELECT
    products.product_id,
    products.sku,
    products.category,
    sales.units_sold,
    sales.order_count
FROM product_sales AS sales
LEFT JOIN {{ ref('dim_product') }} AS products
    ON sales.product_id = products.product_id