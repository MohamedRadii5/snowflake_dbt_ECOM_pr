SELECT 
    product_id ,
    product_name ,
    category ,
    unit_price ,
    unit_cost ,
    is_active ,
    created_at
FROM {{ source('raw_data', 'products') }}