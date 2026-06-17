with products as (
    select * from {{ ref('stg_northwind__products') }}
),

categories as (
    select * from {{ ref('stg_northwind__categories') }}
),

suppliers as (
    select * from {{ ref('stg_northwind__suppliers') }}
)

select
    products.product_id,
    products.product_name,
    products.quantity_per_unit,
    products.unit_price,
    products.units_in_stock,
    products.is_discontinued,

    products.category_id,
    categories.category_name,
    categories.category_description,

    products.supplier_id,
    suppliers.supplier_name,
    suppliers.country as supplier_country
from products
left join categories on products.category_id = categories.category_id
left join suppliers on products.supplier_id = suppliers.supplier_id
