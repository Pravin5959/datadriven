WITH token_analysis AS (SELECT DATEDIFF(DAY, 
                               LAG(issued) OVER(ORDER BY issued), 
                               issued) AS consecutive_issue_diff,
       DATEDIFF(DAY, 
       LAG(expires) OVER(ORDER BY expires),
       expires) AS consecutive_expires_diff
FROM api_tokens
WHERE expires IS NOT NULL)

SELECT MAX(consecutive_issue_diff) AS max_issue_gap_days,
       MAX(consecutive_expires_diff) AS max_expire_gap_days
FROM token_analysis
