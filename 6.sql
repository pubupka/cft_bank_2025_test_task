-- 6. Сформируйте выборку, в которую попадут клиенты,
--    у которых были операции по счетам за прошедший месяц от текущей даты.
--    Выведите клиента и сумму операций за день в разрезе даты.

SELECT
    clients.id AS client_id,
    clients.name AS client_name,
    records.oper_date,
    SUM(CASE WHEN records.dt = 1 THEN records.sum ELSE -records.sum END) AS daily_sum
FROM records
JOIN accounts ON accounts.id = records.acc_ref
JOIN products ON products.id = accounts.product_ref
JOIN clients ON clients.id = products.client_ref
WHERE records.oper_date BETWEEN (CURRENT_DATE - INTERVAL '1 month') AND CURRENT_DATE
GROUP BY clients.id, clients.name, records.oper_date
ORDER BY clients.id, records.oper_date;
