-- Наполняемость групп, включая группы без детей.
SELECT g.group_number,
       COUNT(c.id_child) AS child_count
FROM kinder_group AS g
LEFT JOIN child AS c ON c.id_group = g.group_id
GROUP BY g.group_id, g.group_number
ORDER BY g.group_number;

-- Присутствия, отсутствия и пропущенные записи за два дня.
WITH dates AS (
    SELECT day::date AS work_date
    FROM generate_series(
        TIMESTAMP '2026-11-02',
        TIMESTAMP '2026-11-03',
        INTERVAL '1 day'
    ) AS series(day)
)
SELECT d.work_date,
       COUNT(a.id_attendance) FILTER (WHERE a.status) AS present_count,
       COUNT(a.id_attendance) FILTER (WHERE NOT a.status) AS absent_count,
       COUNT(c.id_child) FILTER (WHERE a.id_attendance IS NULL) AS missing_count
FROM dates AS d
LEFT JOIN child AS c ON TRUE
LEFT JOIN attendance AS a
    ON a.id_child = c.id_child AND a.attendance_date = d.work_date
GROUP BY d.work_date
ORDER BY d.work_date;

-- Состояние оплаты с учётом нескольких платежей и договоров без платежей.
WITH totals AS (
    SELECT c.number_contract,
           c.sum AS amount_due,
           COALESCE(SUM(p.paying_sum), 0) AS amount_paid
    FROM contract AS c
    LEFT JOIN paying AS p ON p.id_contract = c.id_contract
    GROUP BY c.id_contract, c.number_contract, c.sum
)
SELECT number_contract,
       amount_due,
       amount_paid,
       GREATEST(amount_due - amount_paid, 0) AS outstanding_balance,
       CASE
           WHEN amount_paid >= amount_due THEN 'Оплачено'
           WHEN amount_paid = 0 THEN 'Ожидает оплаты'
           ELSE 'Оплачено частично'
       END AS payment_status
FROM totals
ORDER BY number_contract;
