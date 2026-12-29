SELECT LEFT(bill_date, 7) AS month,
       COALESCE(SUM(CASE WHEN UPPER(TRIM(provider)) = 'AWS' THEN amount 
                    END),0) AS aws_total,
       COALESCE(SUM(CASE WHEN UPPER(TRIM(provider)) = 'GCP' THEN amount 
                    END),0) AS gcp_total,
       COALESCE(SUM(CASE WHEN UPPER(TRIM(provider)) = 'AZURE' THEN amount 
                    END),0) AS azure_total
FROM cloud_costs
GROUP BY LEFT(bill_date, 7)
ORDER BY month
