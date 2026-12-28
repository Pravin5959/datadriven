WITH token_analysis AS (SELECT issued AS issued_date,
                               owner_id,
                               expires AS expiry_date,
                               token_id
FROM api_tokens
WHERE requests > 0 
      AND LOWER(scope) = 'write'
      AND LOWER(status) = 'active'
),

cohort_dates AS (SELECT
  DISTINCT issued_date
  FROM token_analysis 
  ORDER BY issued_date
  LIMIT 7
)

SELECT t.issued_date AS the_date,
       COUNT(DISTINCT t.owner_id) AS active_day0,
       COUNT(DISTINCT a.owner_id) AS active_day7
FROM token_analysis t
INNER JOIN cohort_dates c
ON t.issued_date = c.issued_date
LEFT JOIN token_analysis a
ON t.owner_id = a.owner_id
AND a.issued_date <= DATE_ADD(t.issued_date, 7)
AND (a.expiry_date IS NULL OR a.expiry_date 
          >= DATE_ADD(t.issued_date, 7))
GROUP BY t.issued_date
ORDER BY the_date
