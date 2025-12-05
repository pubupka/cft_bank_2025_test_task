-- 9.	Закройте продукты (установите дату закрытия равную текущей) типа «КРЕДИТ»,
--     у которых произошло полное погашение, но при этом не было повторной выдачи.

WITH credit_info AS (
    SELECT
        products.id AS product_id,
        (SELECT SUM(saldo) FROM accounts WHERE accounts.product_ref = products.id) AS total_saldo,
        (SELECT MAX(records.oper_date)
         FROM records 
         JOIN accounts ON accounts.id = records.acc_ref
         WHERE accounts.product_ref = products.id AND records.dt = 0) AS last_repayment_date
    FROM products
    JOIN product_type ON product_type.id = products.product_type_id
    WHERE product_type.name = 'КРЕДИТ'
      AND products.close_date IS NULL
)
UPDATE products
SET close_date = CURRENT_DATE
FROM credit_info
WHERE products.id = credit_info.product_id
  AND credit_info.total_saldo = 0
  AND credit_info.last_repayment_date IS NOT NULL
  AND NOT EXISTS (
        SELECT *
        FROM records
        JOIN accounts ON accounts.id = records.acc_ref
        WHERE accounts.product_ref = credit_info.product_id
          AND records.dt = 1
          AND records.oper_date > credit_info.last_repayment_date
      );
