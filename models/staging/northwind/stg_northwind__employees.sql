with source as (
    select * from {{ source('northwind', 'employees') }}
),

renamed as (
    -- the `photo` column holds a binary blob and is intentionally dropped.
    select
        cast(employeeID as integer)         as employee_id,
        firstName                           as first_name,
        lastName                            as last_name,
        firstName || ' ' || lastName        as full_name,
        title                               as title,
        titleOfCourtesy                     as title_of_courtesy,
        cast(birthDate as timestamp)        as birth_date,
        cast(hireDate as timestamp)         as hire_date,
        city                                as city,
        region                              as region,
        country                             as country,
        cast(reportsTo as integer)          as manager_employee_id
    from source
)

select * from renamed
