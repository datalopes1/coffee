with source as (
    select * from {{ ref('qlt_sales_validation') }}
)

select * from source
where _is_valid = 0
