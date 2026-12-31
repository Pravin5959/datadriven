WITH launched_products AS
(SELECT product_name, 
        category,
        MIN(transaction_date)
        AS min_txn_date
FROM transactions t
INNER JOIN products p
ON t.product_id = p.product_id
GROUP BY product_name,
         category
HAVING MIN(transaction_date)
       >= DATE('2025-12-16')),
       
category_sales AS 
(SELECT category,
       transaction_date,
       SUM(total_amount) AS
       amount
FROM transactions t
INNER JOIN products p
ON t.product_id = p.product_id
GROUP BY category,
         transaction_date
)

SELECT *,
  ROUND((((post_entry_sales -
    pre_entry_sales)
  /pre_entry_sales) * 100),2)
  AS pct_change
FROM
(SELECT l.product_name,
       l.category,
COALESCE((SELECT SUM(c.amount)
 FROM category_sales c
 WHERE l.category = c.category
AND c.transaction_date BETWEEN
DATEADD(day, -30, 
  l.min_txn_date) AND
  DATEADD(day, -1,
    l.min_txn_date)),0) AS 
    pre_entry_sales,
COALESCE((SELECT SUM(s.amount)
 FROM category_sales s
 WHERE l.category = s.category
AND s.transaction_date BETWEEN
  l.min_txn_date AND
  DATEADD(day, 29,
    l.min_txn_date)),0) AS
    post_entry_sales
FROM launched_products l)
