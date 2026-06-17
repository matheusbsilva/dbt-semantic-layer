with source as (
    select * from {{ source('northwind', 'products') }}
),

renamed as (
    select
        cast(productID as integer)        as product_id,
        productName                       as product_name,
        cast(supplierID as integer)       as supplier_id,
        cast(categoryID as integer)       as category_id,
        quantityPerUnit                   as quantity_per_unit,
        cast(unitPrice as double)         as unit_price,
        cast(unitsInStock as integer)     as units_in_stock,
        cast(unitsOnOrder as integer)     as units_on_order,
        cast(reorderLevel as integer)     as reorder_level,
        cast(cast(discontinued as integer) as boolean) as is_discontinued
    from source
)

select * from renamed
