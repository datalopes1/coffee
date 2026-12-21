with source as (
    select * from {{ ref('int_sales_enriched') }}
)

select
    transaction_id,
    store_id,
    product_id,
    transaction_shift,
    transaction_dt,
    cast(transaction_dt as date) as date_key,
    transaction_hr,
    transaction_qty,
    unit_price,
    transaction_revenue
from source
