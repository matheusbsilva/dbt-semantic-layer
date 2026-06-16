with source as (
    select * from {{ source('northwind', 'orders') }}
),

renamed as (
    select
        cast(orderID as integer)                     as order_id,
        customerID                                   as customer_id,
        cast(employeeID as integer)                  as employee_id,
        cast(shipVia as integer)                     as shipper_id,
        cast(orderDate as timestamp)                 as ordered_at,
        cast(requiredDate as timestamp)              as required_at,
        cast(shippedDate as timestamp)               as shipped_at,
        cast(freight as double)                      as freight,
        shipName                                     as ship_name,
        shipAddress                                  as ship_address,
        shipCity                                     as ship_city,
        shipRegion                                   as ship_region,
        shipPostalCode                               as ship_postal_code,
        shipCountry                                  as ship_country
    from source
)

select * from renamed
