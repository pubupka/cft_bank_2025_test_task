-- 4. Сформируйте отчет, который содержит все счета, относящиеся к продуктам типа ДЕПОЗИТ, 
--    принадлежащих клиентам, у которых нет открытых продуктов типа КРЕДИТ.

SELECT accounts.*
FROM accounts
JOIN products ON products.id = accounts.product_ref
JOIN product_type ON product_type.id = products.product_type_id
JOIN clients ON clients.id = products.client_ref
WHERE product_type.name = 'ДЕПОЗИТ'
  AND NOT EXISTS (
        SELECT *
        FROM products
        JOIN product_type ON product_type.id = products.product_type_id
        WHERE products.client_ref = clients.id
          AND product_type.name = 'КРЕДИТ'
          AND products.close_date IS NULL
      )
ORDER BY clients.id, accounts.id;
