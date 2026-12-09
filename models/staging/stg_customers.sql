-- there is no edits 

SELECT 
    customer_id ,
    first_name ,
    last_name ,
    email ,
    phone ,
    gender , 
    city ,
    governorate ,
    customer_segment ,
    created_at
FROM {{ source('raw_data', 'customers') }}