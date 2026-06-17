with source as (
    select * from {{ source('northwind', 'shippers') }}
),

renamed as (
    select
        cast(shipperID as integer)   as shipper_id,
        companyName                  as shipper_name,
        phone                        as phone
    from source
)

select * from renamed
