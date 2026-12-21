with source as (
    select * from {{ ref('qlt_sales_validation') }}
),

validated as (
    select
        transaction_id,
        store_id,
        product_id,
        store_location,
        product_category,
        product_type,
        product_detail,
        transaction_dt,
        transaction_hr,
        transaction_qty,
        unit_price
    from source
    where
        _is_valid = 1
)

select * from validated
