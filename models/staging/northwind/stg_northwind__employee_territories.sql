with source as (
    select * from {{ source('northwind', 'employee_territories') }}
),

renamed as (
    select
        cast(employeeID as integer)   as employee_id,
        trim(territoryID)             as territory_id
    from source
)

select * from renamed
