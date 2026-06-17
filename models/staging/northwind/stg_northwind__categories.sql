with source as (
    select * from {{ source('northwind', 'categories') }}
),

renamed as (
    -- the `picture` column holds a binary blob and is intentionally dropped.
    select
        cast(categoryID as integer)   as category_id,
        categoryName                  as category_name,
        description                   as category_description
    from source
)

select * from renamed
