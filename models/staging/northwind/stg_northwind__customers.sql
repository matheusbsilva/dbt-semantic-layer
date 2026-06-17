with source as (
    select * from {{ source('northwind', 'customers') }}
),

renamed as (
    select
        customerID        as customer_id,
        companyName       as company_name,
        contactName       as contact_name,
        contactTitle      as contact_title,
        city              as city,
        region            as region,
        postalCode        as postal_code,
        country           as country
    from source
)

select * from renamed
