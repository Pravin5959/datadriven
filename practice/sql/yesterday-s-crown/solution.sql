WITH bill_aggregates AS (SELECT bill_date,
                        svc_name,
                        SUM(amount) AS svc_amount
                        FROM cloud_costs
                        WHERE acct_id IS NOT NULL
                        GROUP BY bill_date,
                                 svc_name),
svc_analytics AS (
  SELECT bill_date,
     svc_name,
     svc_amount,
     FIRST_VALUE(svc_name) OVER(PARTITION BY bill_date
     ORDER BY svc_amount DESC) AS top_service
  FROM bill_aggregates 
),

day_prior_day AS (
  SELECT DISTINCT bill_date,
         LAG(bill_date) OVER(ORDER BY bill_date) AS prior_day
  FROM cloud_costs
  WHERE acct_id IS NOT NULL
)   

SELECT d.bill_date,
       svc_name,
       total_amount,
       prior_date_total
FROM day_prior_day d
INNER JOIN (SELECT bill_date, 
                   top_service AS svc_name,
                   SUM(CASE WHEN top_service = svc_name THEN svc_amount ELSE 0 END) AS total_amount,
                   SUM(svc_amount) AS prior_date_total
                   FROM svc_analytics 
            GROUP BY bill_date, 
                   top_service) b 
ON d.prior_day = b.bill_date
WHERE d.bill_date <> d.prior_day
