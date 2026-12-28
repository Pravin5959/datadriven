WITH user_spends AS (SELECT user_id,  
       EXTRACT(QUARTER FROM transaction_date) AS quarter,
       SUM(total_amount) AS total_spend
FROM transactions
WHERE EXTRACT(QUARTER FROM transaction_date) IN (3, 4)
GROUP BY user_id,  
       EXTRACT(QUARTER FROM transaction_date))

SELECT user_id, 
       ROUND(((SUM(CASE WHEN quarter = 4 THEN total_spend END) - 
       SUM(CASE WHEN quarter = 3 THEN total_spend END)) /
       SUM(CASE WHEN quarter = 3 THEN total_spend END))*100) AS
       growth_pct
FROM user_spends
GROUP BY user_id
HAVING COUNT(1) > 1
