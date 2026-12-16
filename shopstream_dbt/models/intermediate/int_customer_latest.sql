{% set run_date = var('run_date', '9999-12-31') %}

with versions_so_far as (

    -- only files that would have "arrived" by the run date
    select *
    from {{ ref('stg_customer') }}
    where file_date <= '{{ run_date }}'

),

latest_per_customer as (

    select *
    from versions_so_far
    qualify row_number() over (
        partition by customer_id
        order by updated_at desc, loaded_at desc
    ) = 1

)

select * from latest_per_customer