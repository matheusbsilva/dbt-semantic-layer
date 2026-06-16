with source as (
    select * from {{ source('northwind', 'territories') }}
),

renamed as (
    select
        trim(territoryID)            as territory_id,
        trim(territoryDescription)   as territory_name,
        cast(regionID as integer)    as region_id
    from source
)

select * from renamed
