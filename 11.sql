-- 11.	В модель данных добавьте сумму договора по продукту. 
--      Заполните поле для всех продуктов суммой максимальной дебетовой операции по счету для продукта типа «КРЕДИТ», 
--      и суммой максимальной кредитовой операции по счету продукта для продукта типа «ДЕПОЗИТ» или «КАРТА».

ALTER TABLE products
ADD COLUMN contract_sum NUMERIC(10, 2);

UPDATE products
SET contract_sum = (
        SELECT MAX(records.sum)
        FROM accounts
        JOIN records
            ON records.acc_ref = accounts.id
        WHERE accounts.product_ref = products.id
          AND records.dt = 1
    )
	
WHERE product_type_id = (
        SELECT id FROM product_type WHERE name = 'КРЕДИТ'
    );

UPDATE products
SET contract_sum = (
        SELECT MAX(records.sum)
        FROM accounts
        JOIN records
            ON records.acc_ref = accounts.id
        WHERE accounts.product_ref = products.id
          AND records.dt = 0
    )
	
WHERE product_type_id IN (
        SELECT id 
        FROM product_type 
        WHERE name IN ('ДЕПОЗИТ', 'КАРТА')
    );
