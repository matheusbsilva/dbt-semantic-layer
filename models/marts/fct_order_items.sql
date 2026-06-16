-- Fact table at order-line grain (one row per product per order).
with order_items as (
    select * from {{ ref('int_order_items__joined') }}
)

select
    -- foreign keys
    order_id,
    product_id,
    customer_id,
    employee_id,
    shipper_id,
    order_date as order_date_day,

    -- measures
    quantity,
    unit_price,
    discount_rate,
    gross_amount,
    discount_amount,
    net_amount
from order_items
