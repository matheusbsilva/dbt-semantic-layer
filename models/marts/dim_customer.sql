with customers as (
    select * from {{ ref('stg_northwind__customers') }}
)

select
    customer_id,
    company_name,
    contact_name,
    contact_title,
    city,
    region,
    postal_code,
    country
from customers
