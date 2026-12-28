WITH page_analytics AS (SELECT user_id,
       event_type,
       event_timestamp,
       LAG(event_type) OVER w AS prev_event_type,
       LAG(event_timestamp) OVER w AS prev_event_timestamp
FROM event_data
WINDOW w AS (PARTITION BY user_id 
             ORDER BY event_timestamp)),
             
gap_analytics AS (SELECT user_id,
       prev_event_type AS browse_event,
       prev_event_timestamp AS browse_time,
       event_timestamp AS purchase_time,
       TIMESTAMPDIFF(SECOND, prev_event_timestamp ,
         event_timestamp) AS gap_seconds,
       ROW_NUMBER() OVER(ORDER BY
         TIMESTAMPDIFF(SECOND, prev_event_timestamp ,
         event_timestamp)) AS rnk,
       AVG(TIMESTAMPDIFF(SECOND, prev_event_timestamp ,
         event_timestamp)) OVER() AS avg_gap_seconds
FROM page_analytics
WHERE LOWER(event_type) = 'purchase'
AND COALESCE(prev_event_type, 'purchase') <> 'purchase')

SELECT * EXCEPT(rnk)
FROM gap_analytics
WHERE rnk < 4
