WITH jobs_anlytics AS (SELECT *, 
    LAG(ended) OVER w AS prev_end,
    ROW_NUMBER() OVER w AS gap_rnk
FROM batch_jobs
WHERE ended IS NOT NULL
WINDOW w AS (ORDER BY started, ended)),

parallel_exec AS (
  SELECT (gap_rnk - (CASE WHEN prev_end BETWEEN started 
                    AND ended THEN 1 ELSE 0 END)) AS seq,
         COUNT(1) AS max_parallel_batch
  FROM jobs_anlytics
  GROUP BY gap_rnk - (CASE WHEN prev_end BETWEEN started 
                    AND ended THEN 1 ELSE 0 END)
)

SELECT MAX(max_parallel_batch) AS min_workers
FROM parallel_exec
