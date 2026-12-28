SELECT svc_name, MAX(amount) AS max_amount
FROM  cloud_costs
WHERE svc_name NOT IN (SELECT DISTINCT svc_name 
                       FROM cloud_costs 
                       WHERE LEFT(region,2) = 'ap')
      AND UPPER(provider) IN ('AWS', 'GCP')
GROUP BY svc_name
HAVING AVG(amount) >= 800
