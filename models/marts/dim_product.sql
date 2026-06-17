with products as (
    select * from {{ ref('int_products__enriched') }}
)

select
    product_id,
    product_name,
    quantity_per_unit,
    unit_price as list_unit_price,
    units_in_stock,
    is_discontinued,
    category_id,
    category_name,
    category_description,
    supplier_id,
    supplier_name,
    supplier_country
from products
