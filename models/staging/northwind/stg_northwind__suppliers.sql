with source as (
    select * from {{ source('northwind', 'suppliers') }}
),

renamed as (
    select
        cast(supplierID as integer)   as supplier_id,
        companyName                   as supplier_name,
        contactName                   as contact_name,
        contactTitle                  as contact_title,
        city                          as city,
        region                        as region,
        postalCode                    as postal_code,
        country                       as country
    from source
)

select * from renamed
