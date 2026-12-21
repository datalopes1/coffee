with sales as (
    select * from {{ ref('fct_sales') }}
),

stores as (
    select * from {{ ref('dim_store') }}
),

products as (
    select * from {{ ref('dim_product') }}
),

dates as (
    select * from {{ ref('dim_date') }}
)

select
    st.store_location,
    pr.product_category,
    pr.product_type,
    pr.product_detail,
    case dt.weekday_number
        when 1 then 'SEGUNDA-FEIRA'
        when 2 then 'TERÇA-FEIRA'
        when 3 then 'QUARTA-FEIRA'
        when 4 then 'QUINTA-FEIRA'
        when 5 then 'SEXTA-FEIRA'
        when 6 then 'SÁBADO'
        when 7 then 'DOMINGO'
    end as weekday_name,
    dt.date_key,
    sa.transaction_hr,
    sum(sa.transaction_qty) as transaction_qty,
    sum(sa.transaction_revenue) as total_revenue
from sales sa
inner join stores st on sa.store_id = st.store_id
inner join products pr on sa.product_id = pr.product_id
inner join dates dt on sa.date_key = dt.date_key
group by
    st.store_location,
    pr.product_category,
    pr.product_type,
    pr.product_detail,
    dt.date_key,
    dt.weekday_number,
    sa.transaction_hr
