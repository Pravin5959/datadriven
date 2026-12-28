WITH user_month_activity AS (
SELECT *,
COALESCE(session_month - ROW_NUMBER() OVER(PARTITION BY user_id 
           ORDER BY session_month)) AS month_diff
FROM(
SELECT DISTINCT user_id, 
       EXTRACT(MONTH FROM session_start) AS session_month
FROM user_sessions
WHERE LEFT(session_start, 7) BETWEEN '2026-01' AND '2026-06'))

SELECT user_id,
       MAX(streak_cnt) AS streak_length,
       DENSE_RANK() OVER(ORDER BY MAX(streak_cnt) DESC) AS standing
FROM
    (SELECT user_id, month_diff, COUNT(1) streak_cnt
    FROM user_month_activity
    GROUP BY user_id, month_diff)
GROUP BY user_id
ORDER BY standing, user_id
