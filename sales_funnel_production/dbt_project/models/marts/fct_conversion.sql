
WITH stage_counts AS (
    SELECT 
        stage,
        COUNT(DISTINCT user_id) AS users
    FROM {{ ref('stg_funnel') }}
    GROUP BY stage
)

SELECT 
    stage,
    users,
    users / LAG(users) OVER (ORDER BY stage) AS conversion_rate,
    1 - (users / LAG(users) OVER (ORDER BY stage)) AS drop_off_rate
FROM stage_counts
