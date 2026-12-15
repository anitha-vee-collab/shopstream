with source as
(
    select * from {{source('raw','customer')}}
),

renamed as
(
    select 
    trim(customer_id) as customer_id,
    trim(first_name) as first_name,
    trim(last_name) as last_name,
    lower(trim(email)) as email,
    initcap(trim(city)) as city,
    upper(trim(state)) as state,
    initcap(trim(segment)) as segment,
    updated_at,
    _file_name as source_file_name,
    _file_row_number as source_file_row_number,
    _loaded_at as loaded_at,
    to_date(regexp_substr(_file_name,'dt=([0-9]{4}-[0-9]{2}-[0-9]{2})',1,1,'e',1)) as file_date
    from source
)

select * from renamed