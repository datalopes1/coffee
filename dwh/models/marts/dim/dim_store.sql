with source as (
    select * from {{ ref('stg_sales') }}
),

ranked as (
    select
        store_id,
        store_location,
        row_number()
            over (partition by store_id order by transaction_dt desc nulls last)
            as rn
    from source
)

select
    store_id,
    store_location
from ranked
where rn = 1
