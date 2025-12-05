-- 7.	В результате сбоя в базе данных разъехалась информация между остатками и операциями по счетам. 
--      Напишите нормализацию (процедуру выравнивающую данные), которая найдет такие счета и восстановит остатки по счету.

CREATE OR REPLACE PROCEDURE normalize_saldo()
LANGUAGE plpgsql
AS $$
DECLARE
    rec_account RECORD;
    calculated_saldo NUMERIC;
BEGIN
    FOR rec_account IN
        SELECT
            accounts.id AS account_id,
            accounts.saldo AS old_saldo,
            COALESCE(
                SUM(
                    CASE 
                        WHEN records.dt = 1 THEN records.sum
                        ELSE -records.sum
                    END
                ),
                0
            ) AS new_saldo
        FROM accounts
        LEFT JOIN records 
            ON records.acc_ref = accounts.id
        GROUP BY accounts.id, accounts.saldo
        HAVING accounts.saldo IS DISTINCT FROM
               COALESCE(
                    SUM(
                        CASE 
                            WHEN records.dt = 1 THEN records.sum
                            ELSE -records.sum
                        END
                    ),
                    0
               )
    LOOP
        calculated_saldo := rec_account.new_saldo;
		RAISE NOTICE 'Аккаунт: %, Старый остаток: %, Новый остаток: %', rec_account.account_id, rec_account.old_saldo, calculated_saldo;

        UPDATE accounts
        SET saldo = calculated_saldo
        WHERE id = rec_account.account_id;

    END LOOP;
END;
$$;


-- CALL normalize_saldo();
