SELECT 
    order_id ,
    customer_id ,
    order_date ,
    order_status ,
    payment_method ,
    shipping_fee ,
    total_amount 
FROM {{ source('raw_data', 'orders') }}