SELECT product_id, product_name
FROM products
WHERE in_stock = 1 OR product_id IN 
          (SELECT product_id
           FROM transactions
           WHERE transaction_date BETWEEN DATEADD(day, -7, CURRENT_DATE) AND CURRENT_DATE)
