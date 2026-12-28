WITH health_analytics AS (SELECT svc_name,
       EXTRACT(YEAR FROM checked) AS check_year,
       COUNT(1) AS check_count,
       MAX(LEFT(checked,7)) AS last_trouble_month,
       DENSE_RANK() OVER(PARTITION BY svc_name
         ORDER BY COUNT(1) DESC) AS rnk
FROM svc_health
WHERE LOWER(status) <> 'healthy'
GROUP BY svc_name,
         EXTRACT(YEAR FROM checked))

SELECT * EXCEPT(rnk)
FROM health_analytics
WHERE rnk = 1
