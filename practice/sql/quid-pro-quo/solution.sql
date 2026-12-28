WITH ordered_reviewer AS (SELECT DISTINCT repo_name, reviewer
FROM code_reviews
WHERE reviewer IS NOT NULL)

SELECT DISTINCT a.repo_name, 
       a.reviewer AS first_engineer,
       b.reviewer AS second_engineer
FROM ordered_reviewer a
CROSS JOIN ordered_reviewer b
WHERE a.repo_name = b.repo_name AND a.reviewer < b.reviewer
