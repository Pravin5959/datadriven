SELECT CONCAT('Q', EXTRACT(QUARTER FROM bill_date)) AS quarter,
       SUM(amount) AS allocated_spend
FROM cloud_costs c
WHERE EXTRACT(YEAR FROM bill_date) = '2026' AND
      (SELECT COUNT(DISTINCT team_name)
       FROM cost_allocs a
       WHERE a.svc_name = c.svc_name) > 1
GROUP BY EXTRACT(QUARTER FROM bill_date)
