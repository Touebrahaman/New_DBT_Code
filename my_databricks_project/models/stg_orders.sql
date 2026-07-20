-- models/stg_orders.sql

WITH raw_orders AS (
    SELECT 1 AS order_id, 101 AS customer_id, '2026-07-10' AS order_date, 'COMPLETED' AS status, 150.00 AS amount
    UNION ALL SELECT 2, 102, '2026-07-11', 'pending', 45.50
    UNION ALL SELECT 3, 101, '2026-07-12', 'returned', 99.00
    UNION ALL SELECT 4, 103, '2026-07-14', 'COMPLETED', 200.00
)

SELECT
    order_id,
    customer_id,
    CAST(order_date AS DATE) AS order_date,
    -- Cleaning up status formatting to be consistent
    UPPER(status) AS order_status,
    amount
FROM raw_orders