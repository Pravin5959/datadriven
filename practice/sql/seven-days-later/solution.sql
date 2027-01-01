WITH analytics AS(SELECT a.ad_campaign,
       a.user_id,
       a.impression_time,
       a.impression_id,
       a.clicked,
       COUNT(DISTINCT t.transaction_id)
       AS txn
FROM ad_impressions a
LEFT JOIN transactions t
ON a.user_id = t.user_id
AND t.transaction_date BETWEEN
DATE(a.impression_time) AND
DATEADD(day, 7, 
  DATE(a.impression_time))
WHERE a.user_id IS NOT NULL
GROUP BY a.ad_campaign,
       a.user_id,
       a.impression_time,
       a.impression_id,
       a.clicked)

SELECT ad_campaign,
 COUNT(DISTINCT impression_id) impressions,
 COUNT(DISTINCT CASE WHEN
   clicked = true THEN
   impression_id END) AS clicks,
 ROUND((COUNT(DISTINCT CASE WHEN
   clicked = true THEN
   impression_id END)*100)/COUNT(DISTINCT impression_id),2)
 AS ctr_pct,
 COUNT(DISTINCT CASE WHEN
   txn > 0 and clicked = true THEN
   user_id END) AS conversions,
   (COUNT(DISTINCT CASE WHEN
   txn > 0 and clicked = true THEN
   user_id END)*100)/ COUNT(DISTINCT CASE WHEN
   clicked = true THEN
   user_id END) AS conversion_rate_pct
FROM analytics
GROUP BY ad_campaign
HAVING COUNT(DISTINCT CASE WHEN
   clicked = true THEN
   impression_id END) > 3
