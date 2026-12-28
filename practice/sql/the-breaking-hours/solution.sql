WITH status_slot_aggregate AS (SELECT status, 
       CASE WHEN EXTRACT(HOUR FROM call_time) < 12 THEN 'Morning'
            WHEN EXTRACT(HOUR FROM call_time) BETWEEN 12 AND 15 THEN 'Early Afternoon'
            ELSE 'Late Afternoon' END
       AS time_segment,
       CASE WHEN EXTRACT(HOUR FROM call_time) < 12 THEN 12
            WHEN EXTRACT(HOUR FROM call_time) BETWEEN 12 AND 15 THEN 4
            ELSE 8 END
       AS time_hours,
       DENSE_RANK() OVER(ORDER BY ((COUNT(1)* 1.0) / (CASE WHEN EXTRACT(HOUR FROM call_time) < 12 THEN 12
            WHEN EXTRACT(HOUR FROM call_time) BETWEEN 12 AND 15 THEN 4
            ELSE 8 END)) DESC) AS rnk,
       COUNT(1) AS call_count
FROM api_calls
WHERE err_msg IS NOT NULL
GROUP BY status, CASE WHEN EXTRACT(HOUR FROM call_time) < 12 THEN 'Morning'
            WHEN EXTRACT(HOUR FROM call_time) BETWEEN 12 AND 15 THEN 'Early Afternoon'
            ELSE 'Late Afternoon' END,
            CASE WHEN EXTRACT(HOUR FROM call_time) < 12 THEN 12
            WHEN EXTRACT(HOUR FROM call_time) BETWEEN 12 AND 15 THEN 4
            ELSE 8 END)
            
SELECT * EXCEPT(time_hours, rnk), 
       ((call_count* 1.0) / time_hours) AS failures_per_hour
FROM status_slot_aggregate 
WHERE rnk <= 4
--QUALIFY DENSE_RANK() OVER(ORDER BY ((total_errors * 1.0) / time_hours) DESC) <= 4
