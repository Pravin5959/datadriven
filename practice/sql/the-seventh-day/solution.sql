WITH verified_users AS (SELECT user_id,
                               signup_date
FROM users
WHERE account_status NOT IN ('pending_verification'))

SELECT LEFT(signup_date, 7) AS cohort_month,
COUNT(DISTINCT v.user_id) AS total_signups,
COUNT(DISTINCT CASE WHEN 
               DATE(p.viewed_at) >= DATE_ADD(v.signup_date, 7)
      THEN v.user_id END) AS retained_users,
ROUND(((COUNT(DISTINCT CASE WHEN 
               DATE(p.viewed_at) >= DATE_ADD(v.signup_date, 7)
      THEN v.user_id END)*1.0)/COUNT(DISTINCT v.user_id))*100,1)
AS retention_pct
FROM verified_users v
LEFT JOIN page_views p
ON p.user_id = v.user_id
GROUP BY LEFT(signup_date, 7)
