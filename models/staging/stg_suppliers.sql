SELECT 
    supplier_id,
    supplier_name,
    country_code,
    lead_time_days,
    reliability_score
    FROM {{source('bronze','suppliers')}}