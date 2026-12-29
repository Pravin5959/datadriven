WITH cpu_analytics AS (SELECT region,
       AVG(cpu_pct) AS avg_cpu,
       DENSE_RANK() OVER(ORDER BY AVG(cpu_pct) DESC) AS avg_cpu_usage
FROM infra_nodes
GROUP BY region)

SELECT region, 
       ROUND(avg_cpu, 2) AS avg_cpu
FROM cpu_analytics 
WHERE avg_cpu_usage < 4
ORDER BY avg_cpu DESC
