SELECT DISTINCT region,
                FIRST_VALUE(svc_name) OVER(PARTITION BY region ORDER BY amount DESC) AS most_expensive,
                FIRST_VALUE(svc_name) OVER(PARTITION BY region ORDER BY amount) AS cheapest
FROM (SELECT region, svc_name, amount FROM cloud_costs
      UNION
      SELECT region, svc_name, amount FROM cost_allocs)
WHERE amount IS NOT NULL
