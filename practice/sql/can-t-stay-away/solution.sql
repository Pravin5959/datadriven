WITH avg_session AS (SELECT SUM(1)/COUNT(DISTINCT user_id) AS user_avg_session
                     FROM user_sessions)

SELECT user_id, COUNT(DISTINCT session_id) AS total_sessions
FROM user_sessions
GROUP BY user_id
HAVING COUNT(DISTINCT session_id) > (SELECT user_avg_session FROM avg_session)
