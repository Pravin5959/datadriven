SELECT *,  
       SUM(amt) OVER(PARTITION BY region 
                     ORDER BY period) AS running_balance
FROM
   (SELECT COALESCE(c.region, d.region) AS region, 
            COALESCE(c.period, d.period) AS period, 
            COALESCE(SUM(c.amount), 0) + COALESCE(d.amt, 0) AS amt    
    FROM cost_allocs c
    FULL OUTER JOIN (SELECT region,
                            LEFT(bill_date,7) AS period,
                            (SUM(amount) * (-1)) AS amt
                     FROM cloud_costs
                     GROUP BY region, LEFT(bill_date,7)) d
    ON c.region = d.region
    AND c.period = d.period
    GROUP BY COALESCE(c.region, d.region), COALESCE(c.period, d.period), d.amt)
