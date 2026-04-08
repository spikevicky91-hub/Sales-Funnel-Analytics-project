
SELECT 
    region,
    COUNT(DISTINCT user_id) AS users,
    SUM(revenue) AS revenue
FROM {{ ref('stg_funnel') }}
GROUP BY region
