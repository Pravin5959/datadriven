WITH camp_metrics AS (SELECT ad_campaign, 
       MIN(DATE(impression_time)) AS camp_start_date,
       MAX(DATE(impression_time)) AS camp_end_date,
       COUNT(DISTINCT impression_id) AS total_impression
FROM ad_impressions
GROUP BY ad_campaign),

camp_day_metrics AS (SELECT ad_campaign, 
       DATE(impression_time) AS camp_date,
       COUNT(DISTINCT impression_id) AS total_day_impression
FROM ad_impressions
GROUP BY ad_campaign, DATE(impression_time))

SELECT c.ad_campaign, 
       ROUND(((d.total_day_impression*100.0)/c.total_impression),3) AS first_day_pct,
       ROUND(((e.total_day_impression*100.0)/c.total_impression),3) AS last_day_pct
FROM camp_metrics c
INNER JOIN camp_day_metrics d
ON UPPER(c.ad_campaign) = UPPER(d.ad_campaign)
AND d.camp_date = c.camp_start_date
INNER JOIN camp_day_metrics e
ON UPPER(c.ad_campaign) = UPPER(e.ad_campaign)
AND e.camp_date = c.camp_end_date
GROUP BY c.ad_campaign
