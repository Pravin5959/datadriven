WITH ad_analytics AS (SELECT ad_campaign,
       ROW_NUMBER() OVER(ORDER BY 
ROUND((SUM(CASE WHEN EXTRACT(MONTH FROM impression_time) 
      BETWEEN 7 AND 12 THEN clicked END)*1.0)/
SUM(CASE WHEN EXTRACT(MONTH FROM impression_time) 
      BETWEEN 1 AND 6 THEN clicked END),2)) AS rnk
FROM ad_impressions
GROUP BY ad_campaign)

SELECT ad_campaign
FROM ad_analytics 
WHERE rnk < 4
