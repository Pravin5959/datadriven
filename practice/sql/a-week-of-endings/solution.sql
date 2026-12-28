SELECT DATE_SUB(DATE(built_at), DAYOFWEEK(DATE(built_at)) - 1) AS week_start,
       COALESCE(SUM(CASE WHEN status = 'success' THEN 1 END) ,0) AS success_count,
       COALESCE(SUM(CASE WHEN status = 'failed' THEN 1 END) ,0) AS failed_count,
       COALESCE(SUM(CASE WHEN status = 'canceled' THEN 1 END),0) AS canceled_count
FROM ci_builds
WHERE EXTRACT(YEAR FROM built_at) = '2026'
GROUP BY DATE_SUB(DATE(built_at), DAYOFWEEK(DATE(built_at)) - 1)
HAVING COALESCE(SUM(CASE WHEN status = 'success' THEN 1 END) ,0) > 0
       OR COALESCE(SUM(CASE WHEN status = 'failed' THEN 1 END) ,0) > 0
       OR COALESCE(SUM(CASE WHEN status = 'canceled' THEN 1 END),0) > 0
