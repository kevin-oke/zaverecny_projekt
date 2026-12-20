WITH date_limits AS (
    SELECT
        MIN(movement_at) AS min_date,
        MAX(movement_at) AS max_date
    FROM {{ ref('stg_inventory_movements') }}
),

calendar_dates AS (
    SELECT
        generate_series(
            min_date,
            max_date,
            INTERVAL '1 day'
        )::DATE AS full_date
    FROM date_limits
)

SELECT
    TO_CHAR(full_date, 'YYYYMMDD')::INTEGER AS date_id,
    full_date,
    EXTRACT(DAY FROM full_date)::INTEGER AS day,
    EXTRACT(MONTH FROM full_date)::INTEGER AS month,
    EXTRACT(YEAR FROM full_date)::INTEGER AS year,
    EXTRACT(QUARTER FROM full_date)::INTEGER AS quarter,
    TO_CHAR(full_date, 'FMMonth') AS month_name,
    TO_CHAR(full_date, 'FMDay') AS day_name
FROM calendar_dates