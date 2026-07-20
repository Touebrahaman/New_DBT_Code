-- models/fct_customer_orders.sql

WITH orders AS (
    -- This links fct_customer_orders directly to stg_orders dynamically
    SELECT * FROM {{ ref('stg_orders') }}
)

SELECT
    customer_id,
    MIN(order_date) AS first_order_date,
    MAX(order_date) AS most_recent_order_date,
    COUNT(order_id) AS total_orders,
    SUM(CASE WHEN order_status = 'COMPLETED' THEN amount ELSE 0 END) AS total_completed_amount
FROM orders
GROUP BY 1