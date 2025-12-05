-- 8.  Сформируйте выборку, которая вернет информацию о клиентах, которые полностью погасили кредит, 
--     но при этом не закрыли продукт.

SELECT
    clients.id AS client_id,
    clients.name,
    products.id AS product_id,
    accounts.id AS account_id,
    accounts.saldo
FROM clients
JOIN products     ON products.client_ref = clients.id
JOIN product_type ON product_type.id = products.product_type_id
JOIN accounts     ON accounts.product_ref = products.id
WHERE product_type.name = 'КРЕДИТ'
  AND products.close_date IS NULL
  AND accounts.saldo = 0
