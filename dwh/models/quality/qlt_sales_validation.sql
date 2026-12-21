with source as (
    select * from {{ source('raw', 'sales') }}
),

typed as (
    select
        cast(transaction_id as integer) as transaction_id,
        cast(store_id as integer) as store_id,
        cast(product_id as integer) as product_id,
        upper(trim(cast(store_location as varchar))) as store_location,
        upper(trim(cast(product_category as varchar))) as product_category,
        upper(trim(cast(product_type as varchar))) as product_type,
        upper(trim(cast(product_detail as varchar))) as product_detail,
        cast(transaction_date as timestamp) as transaction_dt,
        cast(transaction_time as time) as transaction_hr,
        cast(transaction_qty as decimal) as transaction_qty,
        cast(unit_price as decimal) as unit_price,
        _dlt_load_id
    from source
),

quality_check as (
    select
        *,
        case
            when transaction_id is null then 'R01'
            when store_id is null then 'R02'
            when product_id is null then 'R03'
            when transaction_qty is null then 'R04'
            when unit_price is null then 'R05'
            when transaction_qty < 1 then 'R06'
            when unit_price < 0 then 'R07'
        end as _quality_check
    from typed
)

select
    *,
    case when _quality_check is null then 1 else 0 end as _is_valid
from quality_check
