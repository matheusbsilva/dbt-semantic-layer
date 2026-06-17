with shippers as (
    select * from {{ ref('stg_northwind__shippers') }}
)

select
    shipper_id,
    shipper_name,
    phone
from shippers
