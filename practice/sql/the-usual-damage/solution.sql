WITH spend_analytics AS (SELECT LEFT(bill_date, 7) AS ym,
       amount AS actual_amount,
       ABS(amount - AVG(amount) OVER(PARTITION BY 
         LEFT(bill_date, 7))) AS abs_diff
FROM cloud_costs)

SELECT ym,
       AVG(actual_amount) AS avg_amount,
       AVG(abs_diff) AS avg_abs_difference
FROM spend_analytics
GROUP BY ym
ORDER BY ym
