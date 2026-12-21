with source as (
    select * from {{ ref('stg_sales') }}
),

ranked as (
    select
        product_id,
        product_category,
        product_type,
        product_detail,
        row_number()
            over (
                partition by product_id order by transaction_dt desc nulls last
            )
            as rn
    from source
)

select
    product_id,
    product_category,
    product_type,
    product_detail
from ranked
where rn = 1
