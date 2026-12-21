with source as (
    select * from {{ ref('stg_sales') }}
),

enriched as (
    select
        transaction_id,
        store_id,
        product_id,
        store_location,
        product_category,
        product_type,
        product_detail,

        case
            when
                transaction_hr >= time '06:00:00'
                and transaction_hr < time '12:00:00'
                then 'MORNING'
            when
                transaction_hr >= time '12:00:00'
                and transaction_hr < time '18:00:00'
                then 'AFTERNOON'
            when transaction_hr >= time '18:00:00' then 'NIGHT'
        end as transaction_shift,

        transaction_dt,
        make_time(cast(extract(hour from transaction_hr) as integer), 0, 0)
            as transaction_hr,
        transaction_qty,
        unit_price,
        cast(transaction_qty * unit_price as decimal) as transaction_revenue
    from source
)

select * from enriched
