BEGIN;

INSERT INTO job_title VALUES (1, 'Воспитатель', 8, 500);
INSERT INTO employee VALUES (1, 1, 'DEMO-PHONE-1', 'DEMO-EMPLOYEE-1', DATE '2025-09-01');
INSERT INTO age_category VALUES (1, 4, 6);
INSERT INTO kinder_group VALUES
    (1, 'Группа 1', 1, 1),
    (2, 'Группа 2', 1, 1),
    (3, 'Группа 3', 1, 1);

INSERT INTO child (id_child, fio, date_birth, sex, birth_certificate, id_group) VALUES
    (1, 'Участник 1', DATE '2021-06-01', TRUE, 'DEMO-CHILD-1', 1),
    (2, 'Участник 2', DATE '2021-08-01', FALSE, 'DEMO-CHILD-2', 1),
    (3, 'Участник 3', DATE '2021-10-01', TRUE, 'DEMO-CHILD-3', 2);

INSERT INTO attendance (id_attendance, id_child, attendance_date, status, time_in, time_out) VALUES
    (1, 1, DATE '2026-11-02', TRUE, TIME '08:00', TIME '17:00'),
    (2, 2, DATE '2026-11-02', FALSE, NULL, NULL),
    (3, 1, DATE '2026-11-03', TRUE, TIME '08:15', TIME '16:45');

INSERT INTO parent (id_parent, inn, contact_data, passport) VALUES
    (1, 'DEMO-TAX-1', 'demo1@example.com', 'DEMO-PARENT-1'),
    (2, 'DEMO-TAX-2', 'demo2@example.com', 'DEMO-PARENT-2'),
    (3, 'DEMO-TAX-3', 'demo3@example.com', 'DEMO-PARENT-3');

INSERT INTO contract (id_contract, id_child, id_parent, sum, number_contract, status) VALUES
    (1, 1, 1, 5000, 101, TRUE),
    (2, 2, 2, 5000, 102, TRUE),
    (3, 3, 3, 5000, 103, TRUE);

INSERT INTO paying (id_paying, id_parent, id_contract, paying_sum, date_paying) VALUES
    (1, 1, 1, 5000, DATE '2026-11-02'),
    (2, 2, 2, 1000, DATE '2026-11-02'),
    (3, 2, 2, 1500, DATE '2026-11-03');

COMMIT;
