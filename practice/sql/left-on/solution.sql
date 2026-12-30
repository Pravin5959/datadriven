SELECT flag_name,
       owner,
       CASE WHEN enabled = 1 THEN 'Yes'
            ELSE 'No'
       END AS enabled,
       TRUNC(DATEDIFF(DAY, created, DATE('2026-05-01'))/365) 
       AS years_since_creation
FROM feat_flags
WHERE DATEDIFF(DAY, created, DATE('2026-05-01')) > 730
