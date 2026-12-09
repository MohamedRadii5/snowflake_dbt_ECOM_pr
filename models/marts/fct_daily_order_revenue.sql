SELECT 
    order_date,
    order_id,
    SUM(total_amount) AS daily_revenue
FROM {{ ref('stg_orders') }}
GROUP BY order_date, order_id