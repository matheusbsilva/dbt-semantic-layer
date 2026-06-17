-- Resolve each employee's manager name via a self-join on reports-to.
with employees as (
    select * from {{ ref('stg_northwind__employees') }}
)

select
    employees.employee_id,
    employees.first_name,
    employees.last_name,
    employees.full_name,
    employees.title,
    employees.title_of_courtesy,
    employees.birth_date,
    employees.hire_date,
    employees.city,
    employees.region,
    employees.country,
    employees.manager_employee_id,
    managers.full_name as manager_name
from employees
left join employees as managers
    on employees.manager_employee_id = managers.employee_id
