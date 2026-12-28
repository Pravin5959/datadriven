SELECT pipe_name,
       start_at,
       CASE WHEN rows_out < 1 THEN NULL 
            ELSE ROUND((rows_out * 1.0)/rows_in, 4) 
       END AS throughput_ratio
FROM data_pipes
ORDER BY pipe_name, start_at
