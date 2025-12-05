-- 5. Сформируйте выборку, которая содержит средние движения по счетам в рамках одного дня в разрезе типа продукта.

WITH daily_movement AS (
    SELECT
        accounts.id,
        product_type.name as product_type,
        records.oper_date,
        SUM(CASE WHEN records.dt = 1 THEN records.sum ELSE -records.sum END) AS daily_sum
    FROM records
    JOIN accounts ON accounts.id = records.acc_ref
    JOIN products ON products.id = accounts.product_ref
    JOIN product_type ON product_type.id = products.product_type_id
    GROUP BY accounts.id, product_type.name, records.oper_date
)
SELECT
    product_type,
    oper_date,
    AVG(daily_sum) AS avg_daily_movement
FROM daily_movement
GROUP BY product_type, oper_date
ORDER BY product_type, oper_date;
