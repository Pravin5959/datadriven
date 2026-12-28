SELECT user_id,
       COUNT(query_id) AS query_count,
       ROW_NUMBER() OVER(ORDER BY COUNT(query_id) DESC, CAST(user_id AS STRING)) AS rnk
FROM search_queries
GROUP BY user_id
ORDER BY rnk, CAST(user_id AS STRING)
