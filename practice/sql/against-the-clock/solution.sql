SELECT job_id, job_name, TIMESTAMPDIFF(MINUTE, started, ended) AS minutes_elapsed
FROM batch_jobs
WHERE (ended IS NULL OR ended > current_timestamp) OR 
      TIMESTAMPDIFF(MINUTE, started, ended) < 0
