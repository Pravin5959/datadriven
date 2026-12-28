WITH cost_analytics AS (SELECT LOWER(team_name) AS team_name,
       period,
       SUM(amount) AS monthly_cost,
       ROW_NUMBER() OVER(PARTITION BY LOWER(team_name)
                         ORDER BY SUM(amount) DESC) AS rnk
FROM cost_allocs
GROUP BY LOWER(team_name),
         period
)

SELECT team_name,
       monthly_cost
FROM cost_analytics
WHERE rnk < 4
