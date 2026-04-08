
SELECT 
    source,
    SUM(revenue) AS total_revenue,
    COUNT(DISTINCT user_id) AS customers
FROM {{ ref('stg_funnel') }}
GROUP BY source
