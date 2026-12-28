SELECT b.svc_name,
       b.region,
       b.amount AS actual_cost,
       c.amount AS budget,
       CASE WHEN b.amount > c.amount THEN 'over'
            WHEN b.amount < c.amount THEN 'under'
            ELSE 'on_target'
       END AS budget_flag
FROM cloud_costs b
INNER JOIN cost_allocs c
WHERE b.svc_name = c.svc_name
AND b.region = c.region
