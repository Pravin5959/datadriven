SELECT DISTINCT username
FROM users u
INNER JOIN transactions t
ON u.user_id = t.user_id
INNER JOIN user_sessions s
ON u.user_id = s.user_id
ORDER BY username
