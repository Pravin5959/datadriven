WITH mdl_analytics AS (SELECT mdl_name,
       accuracy,
       ROW_NUMBER() OVER(PARTITION BY mdl_name
                         ORDER BY accuracy) AS rnk,
       COUNT(1) OVER(PARTITION BY mdl_name) AS cnt
FROM ml_models
WHERE accuracy IS NOT NULL)

SELECT mdl_name,
       AVG(accuracy) AS median_accuracy
FROM mdl_analytics
WHERE CASE WHEN cnt%2 = 0 THEN ((cnt/2+1) = rnk OR cnt/2 = rnk)
           ELSE (cnt+1)/2 = rnk
      END
GROUP BY mdl_name
ORDER BY mdl_name
