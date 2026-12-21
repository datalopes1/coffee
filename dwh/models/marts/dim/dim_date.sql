with dates as (
    {{ dbt_utils.date_spine(
        datepart="day",
        start_date="cast('2000-01-01' as date)",
        end_date="cast('2100-01-01' as date)"
    ) }}
)

select
    cast(date_day as date) as date_key,
    cast(extract(year from date_day) as integer) as year_number,
    cast(extract(quarter from date_day) as integer) as quarter_number,
    cast(extract(month from date_day) as integer) as month_number,
    to_char(date_day, 'YYYY-MM') as year_month,
    cast(extract(week from date_day) as integer) as week_number,
    cast(extract(isodow from date_day) as integer) as weekday_number,
    extract(isodow from date_day) in (6, 7) as is_weekend
from dates
