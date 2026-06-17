with employees as (
    select * from {{ ref('int_employees__with_manager') }}
)

select
    employee_id,
    full_name,
    first_name,
    last_name,
    title,
    title_of_courtesy,
    birth_date,
    hire_date,
    city,
    region,
    country,
    manager_employee_id,
    manager_name
from employees
