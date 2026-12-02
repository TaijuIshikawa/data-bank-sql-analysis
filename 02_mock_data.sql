--insert mock data created by AI into each table

-- 1. regions (5 regions)
INSERT INTO regions (region_id, region_name) VALUES
(1, 'Australia'),
(2, 'America'),
(3, 'Africa'),
(4, 'Asia'),
(5, 'Europe');

-- 2. customer_nodes (10 customers; matches customer_id PRIMARY KEY in your schema)
INSERT INTO customer_nodes (customer_id, region_id, node_id, start_date, end_date) VALUES
(1, 1, 3, '2026-01-02', '2026-01-14'),
(2, 2, 5, '2026-01-05', '2026-01-19'),
(3, 4, 2, '2026-01-08', '2026-01-25'),
(4, 5, 1, '2026-01-10', '2026-02-03'),
(5, 3, 4, '2026-01-12', '2026-01-28'),
(6, 4, 1, '2026-01-15', '2026-02-11'),
(7, 5, 3, '2026-01-18', '2026-02-09'),
(8, 1, 2, '2026-01-20', '9999-12-31'),
(9, 2, 4, '2026-01-22', '2026-02-18'),
(10, 5, 2, '2026-01-25', '9999-12-31');

-- 3. customer_transactions (24 transactions across Jan & Feb 2026)
INSERT INTO customer_transactions (customer_id, txn_date, txn_type, txn_amount) VALUES
(1, '2026-01-03', 'deposit', 500),
(1, '2026-01-10', 'purchase', 120),
(1, '2026-02-04', 'withdrawal', 80),
(2, '2026-01-06', 'deposit', 950),
(2, '2026-01-20', 'withdrawal', 300),
(3, '2026-01-09', 'deposit', 400),
(3, '2026-01-15', 'purchase', 95),
(3, '2026-02-12', 'deposit', 600),
(4, '2026-01-11', 'deposit', 1200),
(4, '2026-01-29', 'purchase', 250),
(4, '2026-02-14', 'withdrawal', 400),
(5, '2026-01-13', 'deposit', 300),
(5, '2026-02-02', 'purchase', 110),
(6, '2026-01-16', 'deposit', 850),
(6, '2026-02-05', 'purchase', 210),
(6, '2026-02-19', 'withdrawal', 150),
(7, '2026-01-19', 'deposit', 700),
(7, '2026-02-08', 'purchase', 180),
(8, '2026-01-21', 'deposit', 620),
(8, '2026-02-15', 'deposit', 380),
(9, '2026-01-23', 'deposit', 1100),
(9, '2026-02-11', 'withdrawal', 500),
(10, '2026-01-26', 'deposit', 900),
(10, '2026-02-17', 'purchase', 320);
