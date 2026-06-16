with source as (
    select * from {{ source('northwind', 'order_details') }}
),

renamed as (
    select
        cast(orderID as integer)        as order_id,
        cast(productID as integer)      as product_id,
        cast(unitPrice as double)       as unit_price,
        cast(quantity as integer)       as quantity,
        cast(discount as double)        as discount_rate
    from source
)

select * from renamed
