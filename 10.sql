-- 10.	Закройте возможность открытия (установите дату окончания действия) для типов продуктов, 
--     по счетам продуктов которых, не было движений более одного месяца.

UPDATE product_type
SET close_date = CURRENT_DATE
WHERE close_date IS NULL
  AND id IN (
        SELECT product_type.id
        FROM product_type
        JOIN products
               ON products.product_type_id = product_type.id
        JOIN accounts
               ON accounts.product_ref = products.id
        LEFT JOIN records
               ON records.acc_ref = accounts.id
              AND records.oper_date >= CURRENT_DATE - INTERVAL '1 month'
        GROUP BY product_type.id
        HAVING COUNT(records.id) = 0
  );


