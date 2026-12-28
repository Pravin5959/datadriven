WITH critical_analytics AS (SELECT *,
       SUM(CASE WHEN LOWER(TRIM(severity)) = 'critical' THEN 1
           ELSE 0 END) OVER(PARTITION BY svc_name) 
       AS critical_alerts
FROM alert_events)

SELECT *
FROM critical_analytics 
WHERE critical_alerts = (SELECT MAX(critical_alerts)
FROM critical_analytics 
)
